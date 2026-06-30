import 'package:flutter/material.dart';

import 'injectable/injectable.dart';
import 'presentation/ws_screen.dart';
import 'utils/colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const WebSocketApp());
}

class WebSocketApp extends StatelessWidget {
  const WebSocketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WebSocket',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kColorPrimary),
      ),
      home: const WsScreen(),
    );
  }
}
