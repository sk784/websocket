import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:websocket/domain/model/connection_status.dart';
import 'package:websocket/domain/model/ws_endpoint.dart';
import 'package:websocket/domain/model/ws_message.dart';
import 'package:websocket/domain/repository/ws_repository.dart';
import 'package:websocket/presentation/ws_cubit.dart';

/// Фейковый транспорт: даёт руками толкать сообщения/статусы в Cubit
/// и проверять, что он на них реагирует.
class FakeWsRepository implements WsRepository {
  final _messages = StreamController<WsMessage>.broadcast();
  final _status = StreamController<ConnectionStatus>.broadcast();

  final sent = <String>[];
  WsEndpoint? connectedTo;
  bool disposed = false;

  void emitIncoming(String text) => _messages.add(WsMessage(
        text: text,
        direction: WsDirection.incoming,
        time: DateTime.now(),
      ));

  void emitStatus(ConnectionStatus status) => _status.add(status);

  @override
  Stream<WsMessage> get messages => _messages.stream;

  @override
  Stream<ConnectionStatus> get status => _status.stream;

  @override
  Future<void> connect(WsEndpoint endpoint) async => connectedTo = endpoint;

  @override
  void send(String text) => sent.add(text);

  @override
  Future<void> disconnect() async {}

  @override
  void dispose() => disposed = true;
}

void main() {
  late FakeWsRepository repo;
  late WsCubit cubit;

  setUp(() {
    repo = FakeWsRepository();
    cubit = WsCubit(repo);
  });

  tearDown(() => cubit.close());

  test('подключается при создании', () {
    expect(repo.connectedTo, WsEndpoint.binance);
  });

  test('входящее сообщение попадает в state как incoming', () async {
    repo.emitIncoming('hello');
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.messages, hasLength(1));
    expect(cubit.state.messages.first.text, 'hello');
    expect(cubit.state.messages.first.direction, WsDirection.incoming);
  });

  test('send уходит в репозиторий и добавляется как outgoing', () {
    cubit.send('  ping  ');

    expect(repo.sent, ['ping']); // обрезали пробелы
    expect(cubit.state.messages.first.direction, WsDirection.outgoing);
    expect(cubit.state.messages.first.text, 'ping');
  });

  test('пустое сообщение не отправляется', () {
    cubit.send('   ');
    expect(repo.sent, isEmpty);
    expect(cubit.state.messages, isEmpty);
  });

  test('статус соединения прокидывается в state', () async {
    repo.emitStatus(ConnectionStatus.connected);
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.status, ConnectionStatus.connected);
  });

  test('новые сообщения идут сверху', () async {
    repo.emitIncoming('first');
    repo.emitIncoming('second');
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.messages.first.text, 'second');
    expect(cubit.state.messages.last.text, 'first');
  });

  test('лог ограничен 200 сообщениями', () async {
    for (var i = 0; i < 250; i++) {
      repo.emitIncoming('msg $i');
    }
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.messages.length, 200);
  });

  test('переключение endpoint чистит лог', () async {
    repo.emitIncoming('binance data');
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.messages, isNotEmpty);

    cubit.connect(WsEndpoint.echo);
    expect(cubit.state.endpoint, WsEndpoint.echo);
    expect(cubit.state.messages, isEmpty);
  });

  test('close освобождает ресурсы репозитория', () async {
    await cubit.close();
    expect(repo.disposed, isTrue);
  });
}
