import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/app.dart';
import 'package:flutter_todo/bootstrap.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/shell/presentation/startup_error_app.dart';

/// 4 環境ともこのファイルから起動する。
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final env = AppEnv.current;
    await bootstrap(env);
    runApp(
      ProviderScope(
        overrides: [appEnvProvider.overrideWithValue(env)],
        child: const TodoApp(),
      ),
    );
  } catch (error) {
    runApp(StartupErrorApp(message: '$error'));
  }
}
