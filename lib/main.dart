import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/app.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';

/// 4 環境ともこのファイルから起動する。
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final env = AppEnv.current;
  runApp(
    ProviderScope(
      overrides: [appEnvProvider.overrideWithValue(env)],
      child: const TodoApp(),
    ),
  );
}
