import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/strategy_tab.dart';
import 'providers/strategy_provider.dart';
import 'providers/auth_provider.dart';
import 'l10n/web_language.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  WebLanguage.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StrategyProvider()..loadStrategies()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const WebScreenerApp(),
    ),
  );
}

class WebScreenerApp extends StatelessWidget {
  const WebScreenerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BitLogic Web Screener',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const _Home(),
    );
  }
}

/// Built again from scratch when the language changes, so every text on screen follows.
class _Home extends StatelessWidget {
  const _Home();

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
        valueListenable: WebLanguage.current,
        builder: (context, code, _) => Scaffold(key: ValueKey(code), body: StrategyTab(key: ValueKey('tab_$code'))),
      );
}
