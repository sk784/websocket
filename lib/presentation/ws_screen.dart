import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/model/connection_status.dart';
import '../domain/model/ws_endpoint.dart';
import '../injectable/injectable.dart';
import '../utils/colors.dart';
import 'widget/message_composer.dart';
import 'widget/message_tile.dart';
import 'widget/status_indicator.dart';
import 'ws_cubit.dart';
import 'ws_state.dart';

class WsScreen extends StatelessWidget {
  const WsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<WsCubit>(),
      child: const _WsView(),
    );
  }
}

class _WsView extends StatelessWidget {
  const _WsView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WsCubit>();

    return Scaffold(
      backgroundColor: kColorBackground,
      appBar: AppBar(
        backgroundColor: kColorSurface,
        title: const Text('WebSocket'),
        actions: [
          BlocBuilder<WsCubit, WsState>(
            buildWhen: (a, b) => a.status != b.status,
            builder: (_, state) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: StatusIndicator(status: state.status),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _Toolbar(cubit: cubit),
          const Divider(height: 1),
          Expanded(
            child: BlocBuilder<WsCubit, WsState>(
              buildWhen: (a, b) => a.messages != b.messages,
              builder: (_, state) {
                if (state.messages.isEmpty) {
                  return const _EmptyHint();
                }
                return ListView.builder(
                  // reverse: новые сверху, лист сам прокручен к свежим.
                  reverse: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: state.messages.length,
                  itemBuilder: (_, i) =>
                      MessageTile(message: state.messages[i]),
                );
              },
            ),
          ),
          BlocBuilder<WsCubit, WsState>(
            buildWhen: (a, b) => a.status != b.status,
            builder: (_, state) => MessageComposer(
              enabled: state.status == ConnectionStatus.connected,
              onSend: cubit.send,
            ),
          ),
        ],
      ),
    );
  }
}

/// Панель управления: выбор сервера, connect/disconnect, очистка лога.
class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.cubit});

  final WsCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kColorSurface,
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: BlocBuilder<WsCubit, WsState>(
              buildWhen: (a, b) => a.endpoint != b.endpoint,
              builder: (_, state) => DropdownButtonHideUnderline(
                child: DropdownButton<WsEndpoint>(
                  isExpanded: true,
                  value: state.endpoint,
                  items: [
                    for (final e in WsEndpoint.all)
                      DropdownMenuItem(value: e, child: Text(e.label)),
                  ],
                  onChanged: (e) {
                    if (e != null) cubit.connect(e);
                  },
                ),
              ),
            ),
          ),
          BlocBuilder<WsCubit, WsState>(
            buildWhen: (a, b) => a.status != b.status,
            builder: (_, state) {
              final connected = state.status == ConnectionStatus.connected ||
                  state.status == ConnectionStatus.connecting ||
                  state.status == ConnectionStatus.reconnecting;
              return IconButton(
                tooltip: connected ? 'Отключить' : 'Подключить',
                onPressed: () => connected
                    ? cubit.disconnect()
                    : cubit.connect(state.endpoint),
                icon: Icon(connected ? Icons.link_off : Icons.link),
                color: connected ? kColorDisconnected : kColorConnected,
              );
            },
          ),
          IconButton(
            tooltip: 'Очистить лог',
            onPressed: cubit.clearLog,
            icon: const Icon(Icons.delete_sweep_outlined),
            color: kColorSubtle,
          ),
        ],
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cable, size: 48, color: kColorSubtle),
            SizedBox(height: 12),
            Text(
              'Сообщений пока нет.\nBinance начнёт слать сделки сразу после '
              'подключения, echo — ответит на отправленное.',
              textAlign: TextAlign.center,
              style: TextStyle(color: kColorSubtle),
            ),
          ],
        ),
      ),
    );
  }
}
