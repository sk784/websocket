import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/model/connection_status.dart';
import '../domain/model/ws_endpoint.dart';
import '../domain/model/ws_message.dart';

part 'ws_state.freezed.dart';

@freezed
sealed class WsState with _$WsState {
  const factory WsState({
    required WsEndpoint endpoint,
    required ConnectionStatus status,
    required List<WsMessage> messages,
  }) = _WsState;

  factory WsState.initial(WsEndpoint endpoint) => WsState(
        endpoint: endpoint,
        status: ConnectionStatus.disconnected,
        messages: const [],
      );
}
