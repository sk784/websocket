import 'package:flutter/material.dart';

import '../../domain/model/ws_message.dart';
import '../../utils/colors.dart';

/// Одна строка лога: направление (↓ входящее / ↑ исходящее), текст и время.
class MessageTile extends StatelessWidget {
  const MessageTile({super.key, required this.message});

  final WsMessage message;

  @override
  Widget build(BuildContext context) {
    final incoming = message.direction == WsDirection.incoming;
    final color = incoming ? kColorIncoming : kColorOutgoing;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kColorSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 3)),
        boxShadow: const [
          BoxShadow(color: Color(0x0F000000), blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            incoming ? Icons.south_west : Icons.north_east,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message.text,
              style: const TextStyle(fontSize: 13, height: 1.35),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _formatTime(message.time),
            style: const TextStyle(fontSize: 11, color: kColorSubtle),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime t) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}:${two(t.second)}';
  }
}
