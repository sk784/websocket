import 'package:injectable/injectable.dart';

import '../../domain/model/connection_status.dart';
import '../../domain/model/ws_endpoint.dart';
import '../../domain/model/ws_message.dart';
import '../../domain/repository/ws_repository.dart';
import '../remote/ws_client.dart';

/// Адаптер транспорта к домену: превращает «сырой» текст из сокета в [WsMessage]
/// и проксирует управление соединением на [WsClient].
@LazySingleton(as: WsRepository)
class WsRepositoryImpl implements WsRepository {
  WsRepositoryImpl(this._client);

  final WsClient _client;

  @override
  Stream<WsMessage> get messages => _client.messages.map(
        (text) => WsMessage(
          text: text,
          direction: WsDirection.incoming,
          time: DateTime.now(),
        ),
      );

  @override
  Stream<ConnectionStatus> get status => _client.status;

  @override
  Future<void> connect(WsEndpoint endpoint) =>
      _client.connect(endpoint.uri, heartbeat: endpoint.heartbeat);

  @override
  void send(String text) => _client.send(text);

  @override
  Future<void> disconnect() => _client.disconnect();

  @override
  void dispose() => _client.dispose();
}
