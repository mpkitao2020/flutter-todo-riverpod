import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/core/theme/app_theme.dart';
import 'package:flutter_todo/features/shell/presentation/env_home_page.dart';

/// アプリのルート。エントリポイントは `lib/main.dart` のみ。
class TodoApp extends ConsumerWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvProvider);
    return MaterialApp(
      title: env.appName,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const EnvHomePage(),
    );
  }
}
