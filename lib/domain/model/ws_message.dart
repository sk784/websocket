import 'package:freezed_annotation/freezed_annotation.dart';

part 'ws_message.freezed.dart';

/// Направление сообщения относительно клиента.
enum WsDirection {
  /// Пришло от сервера.
  incoming,

  /// Отправлено пользователем.
  outgoing,
}

/// Одно сообщение в логе обмена.
@freezed
sealed class WsMessage with _$WsMessage {
  const factory WsMessage({
    required String text,
    required WsDirection direction,
    required DateTime time,
  }) = _WsMessage;
}
