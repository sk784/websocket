/// Описание точки подключения WebSocket.
///
/// [heartbeat] — полезная нагрузка для application-level ping. Шлётся
/// периодически, чтобы соединение не «уснуло» (прокси/балансировщики рвут
/// неактивные сокеты) и чтобы быстрее задетектить молча умерший канал.
/// Для каждого сервера ping свой: echo принимает любой текст, а Binance
/// закроет соединение на мусор — ему шлём валидный служебный запрос.
class WsEndpoint {
  WsEndpoint({
    required this.label,
    required this.uri,
    this.heartbeat,
  });

  final String label;
  final Uri uri;
  final String? heartbeat;

  /// Живой поток сделок BTC/USDT. Без ключей, шлёт сообщения сам —
  /// удобно показать, что входящие данные ложатся на Stream.
  static final binance = WsEndpoint(
    label: 'Binance BTC/USDT',
    uri: Uri.parse('wss://stream.binance.com:9443/ws/btcusdt@trade'),
    // LIST_SUBSCRIPTIONS — безопасный keepalive: сервер ответит, но ничего
    // не сломает. Просто слать "ping" сюда нельзя — Binance закроет канал.
    heartbeat: '{"method":"LIST_SUBSCRIPTIONS","id":1}',
  );

  /// Echo-сервер: возвращает то, что ты отправил. Удобно проверить кнопку
  /// «Отправить» и round-trip.
  static final echo = WsEndpoint(
    label: 'Echo (эхо-сервер)',
    uri: Uri.parse('wss://echo.websocket.org'),
    heartbeat: 'ping',
  );

  static final all = [binance, echo];
}
