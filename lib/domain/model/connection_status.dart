/// Состояние WebSocket-соединения.
///
/// Жизненный цикл:
///   disconnected → connecting → connected
///                        ↑           ↓ (обрыв)
///                        └──── reconnecting
enum ConnectionStatus {
  /// Соединения нет (стартовое состояние или ручное отключение).
  disconnected,

  /// Первичное подключение в процессе.
  connecting,

  /// Канал открыт, сообщения ходят.
  connected,

  /// Связь оборвалась — идёт автоматическое переподключение с backoff.
  reconnecting,
}
