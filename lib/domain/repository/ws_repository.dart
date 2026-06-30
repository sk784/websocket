import '../model/connection_status.dart';
import '../model/ws_endpoint.dart';
import '../model/ws_message.dart';

/// Транспорт WebSocket в терминах домена.
///
/// Прячет от presentation детали `web_socket_channel`, reconnect и heartbeat —
/// Cubit работает только с этим интерфейсом.
abstract interface class WsRepository {
  /// Поток входящих сообщений от сервера.
  Stream<WsMessage> get messages;

  /// Поток изменений состояния соединения.
  Stream<ConnectionStatus> get status;

  /// Подключиться к [endpoint]. Повторный вызов переключает соединение
  /// на новый endpoint.
  Future<void> connect(WsEndpoint endpoint);

  /// Отправить текст на сервер.
  void send(String text);

  /// Закрыть соединение по инициативе клиента (без авто-reconnect).
  Future<void> disconnect();

  /// Освободить ресурсы (таймеры, подписки, контроллеры).
  void dispose();
}
