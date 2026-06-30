import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:web_socket_channel/status.dart' as ws_status;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../domain/model/connection_status.dart';

/// Низкоуровневая обёртка над [WebSocketChannel].
///
/// Отвечает за «грязную» работу транспорта, о которой и спрашивают на собесе:
///   • переподключение с экспоненциальной задержкой (backoff);
///   • heartbeat (application-level ping), чтобы детектить молча умерший канал;
///   • аккуратная чистка ресурсов (таймеры, подписка, контроллеры).
///
/// Наружу отдаёт два broadcast-стрима: сообщения и состояние соединения.
@lazySingleton
class WsClient {
  // broadcast — чтобы на стримы могли подписаться несколько слушателей.
  final _messages = StreamController<String>.broadcast();
  final _status = StreamController<ConnectionStatus>.broadcast();

  /// Как часто слать ping и проверять «живость» канала.
  static const _pingInterval = Duration(seconds: 5);

  /// Нет входящих дольше этого времени — считаем соединение мёртвым.
  /// Должен быть заметно больше [_pingInterval], чтобы успел вернуться ответ.
  static const _livenessTimeout = Duration(seconds: 12);

  /// Сколько ждём установки соединения, прежде чем считать попытку неудачной.
  /// Без таймаута channel.ready может висеть бесконечно при «мёртвой» сети.
  static const _connectTimeout = Duration(seconds: 10);

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  Timer? _pingTimer;
  Timer? _reconnectTimer;

  /// Номер попытки переподключения — задаёт длину паузы backoff.
  int _retry = 0;

  /// Идёт ли уже запланированный reconnect (защита от двойного onError+onDone).
  bool _reconnecting = false;

  /// Закрыли по инициативе клиента — авто-reconnect не нужен.
  bool _manualClose = false;

  bool _disposed = false;

  Uri? _uri;
  String? _heartbeat;

  /// Время последнего входящего сообщения — основа детекта обрыва.
  /// ОС не всегда уведомляет о пропаже сети (TCP замечает обрыв не сразу),
  /// поэтому «живость» определяем по факту прихода данных, а не по onDone.
  DateTime _lastMessageAt = DateTime.now();

  Stream<String> get messages => _messages.stream;
  Stream<ConnectionStatus> get status => _status.stream;

  /// Подключиться к [uri]. [heartbeat] — payload периодического ping
  /// (null — heartbeat не слать).
  Future<void> connect(Uri uri, {String? heartbeat}) async {
    _uri = uri;
    _heartbeat = heartbeat;
    _manualClose = false;
    _retry = 0; // новый endpoint — начинаем backoff с нуля
    await _open();
  }

  void send(String text) => _channel?.sink.add(text);

  /// Закрыть соединение и НЕ переподключаться.
  Future<void> disconnect() async {
    _manualClose = true;
    _reconnecting = false;
    _retry = 0;
    _pingTimer?.cancel();
    _reconnectTimer?.cancel();
    await _teardownSocket();
    _emit(ConnectionStatus.disconnected);
  }

  /// Погасить всё. Утечки на WebSocket (живой таймер/подписка) — частый баг.
  void dispose() {
    _disposed = true;
    _manualClose = true;
    _pingTimer?.cancel();
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _channel?.sink.close(ws_status.normalClosure).catchError((_) {});
    _messages.close();
    _status.close();
  }

  // ── внутреннее ───────────────────────────────────────────────────────────

  Future<void> _open() async {
    if (_disposed || _uri == null) return;
    _reconnecting = false;
    await _teardownSocket();

    _emit(_retry == 0
        ? ConnectionStatus.connecting
        : ConnectionStatus.reconnecting);

    try {
      final channel = WebSocketChannel.connect(_uri!);
      _channel = channel;

      // channel.ready завершится при успешном соединении и бросит исключение,
      // если подключиться не удалось (нет сети, сервер недоступен).
      // timeout — чтобы попытка не висела вечно при «мёртвой» сети.
      await channel.ready.timeout(_connectTimeout);
      if (_disposed || _manualClose) return;

      _retry = 0; // успешно подключились — сбрасываем backoff
      _lastMessageAt = DateTime.now();
      _emit(ConnectionStatus.connected);

      _subscription = channel.stream.listen(
        (data) {
          _lastMessageAt = DateTime.now(); // канал жив — любое сообщение это подтверждает
          _messages.add('$data');
        },
        onError: (_) => _scheduleReconnect(),
        onDone: () => _scheduleReconnect(), // сервер закрыл — переподключаемся
        cancelOnError: true,
      );

      _startHeartbeat();
    } catch (_) {
      _scheduleReconnect();
    }
  }

  void _startHeartbeat() {
    _pingTimer?.cancel();
    final payload = _heartbeat;
    if (payload == null) return;
    _lastMessageAt = DateTime.now();
    _pingTimer = Timer.periodic(_pingInterval, (_) {
      // Канал молчит дольше таймаута — onDone не пришёл, но связи нет.
      // Принудительно роняем сокет и переподключаемся.
      if (DateTime.now().difference(_lastMessageAt) > _livenessTimeout) {
        _scheduleReconnect();
        return;
      }
      _channel?.sink.add(payload); // сервер ответит — _lastMessageAt обновится
    });
  }

  void _scheduleReconnect() {
    if (_disposed || _manualClose || _reconnecting) return;
    _reconnecting = true;
    _pingTimer?.cancel();
    _emit(ConnectionStatus.reconnecting);

    // 1 << _retry даёт 1, 2, 4, 8… секунд; clamp ограничивает потолок 32с.
    // Так мы не долбим сервер каждую миллисекунду при долгом обрыве.
    final seconds = (1 << _retry).clamp(1, 32);
    _retry++;

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: seconds), _open);
  }

  Future<void> _teardownSocket() async {
    await _subscription?.cancel();
    _subscription = null;
    final channel = _channel;
    _channel = null;
    // НЕ ждём close(): на оборванном соединении Future может не завершиться
    // никогда и навечно заблокировать переподключение внутри _open().
    unawaited(channel?.sink.close(ws_status.normalClosure).catchError((_) {}));
  }

  void _emit(ConnectionStatus status) {
    if (!_status.isClosed) _status.add(status);
  }
}
