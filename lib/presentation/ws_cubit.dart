import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../domain/model/connection_status.dart';
import '../domain/model/ws_endpoint.dart';
import '../domain/model/ws_message.dart';
import '../domain/repository/ws_repository.dart';
import 'ws_state.dart';

@injectable
class WsCubit extends Cubit<WsState> {
  WsCubit(this._repository) : super(WsState.initial(WsEndpoint.binance)) {
    _messagesSub = _repository.messages.listen(_addMessage);
    _statusSub = _repository.status.listen(_onStatus);
    connect(state.endpoint);
  }

  final WsRepository _repository;
  late final StreamSubscription<WsMessage> _messagesSub;
  late final StreamSubscription<ConnectionStatus> _statusSub;

  /// Потолок лога: Binance флудит сделками, без ограничения список
  /// растёт бесконечно и съедает память.
  static const _maxMessages = 200;

  /// Подключиться к [endpoint]. Если он отличается от текущего — лог чистим,
  /// иначе это просто переподключение к тому же серверу.
  void connect(WsEndpoint endpoint) {
    final switching = endpoint != state.endpoint;
    emit(state.copyWith(
      endpoint: endpoint,
      messages: switching ? const [] : state.messages,
    ));
    _repository.connect(endpoint);
  }

  void disconnect() => _repository.disconnect();

  void send(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _repository.send(trimmed);
    _addMessage(WsMessage(
      text: trimmed,
      direction: WsDirection.outgoing,
      time: DateTime.now(),
    ));
  }

  void clearLog() => emit(state.copyWith(messages: const []));

  void _onStatus(ConnectionStatus status) =>
      emit(state.copyWith(status: status));

  void _addMessage(WsMessage message) {
    // Новые сверху; обрезаем хвост, чтобы держать не больше _maxMessages.
    final updated = [message, ...state.messages];
    emit(state.copyWith(
      messages: updated.length > _maxMessages
          ? updated.sublist(0, _maxMessages)
          : updated,
    ));
  }

  @override
  Future<void> close() {
    _messagesSub.cancel();
    _statusSub.cancel();
    _repository.dispose();
    return super.close();
  }
}
