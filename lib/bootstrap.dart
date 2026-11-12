import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/firebase/crash_reporting.dart';
import 'package:flutter_todo/core/firebase/firebase_initializer.dart';

/// 画面を出す前の初期化。
Future<void> bootstrap(AppEnv env) async {
  await initializeFirebase(env);
  await installCrashReporting(env);
}
