import 'package:flutter/material.dart';

/// Firebase の初期化に失敗したときに出す画面。
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '起動に失敗しました',
                  key: const Key('startup-error-title'),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                Text(message, key: const Key('startup-error-message')),
                const SizedBox(height: 12),
                const Text(
                  'アプリを閉じて、もう一度開いてください。',
                  key: Key('startup-error-hint'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
