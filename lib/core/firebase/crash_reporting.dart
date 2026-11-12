import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_todo/core/env/app_env.dart';

/// local ではエミュレータの失敗をクラウドへ送らない。
bool crashReportsEnabled(AppEnv env) => !env.useEmulator;

/// Flutter の未処理エラーを Crashlytics に送る。
Future<void> installCrashReporting(AppEnv env) async {
  final crashlytics = FirebaseCrashlytics.instance;
  await crashlytics.setCrashlyticsCollectionEnabled(crashReportsEnabled(env));
  final previous = FlutterError.onError;
  FlutterError.onError = (details) {
    previous?.call(details);
    crashlytics.recordFlutterFatalError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    crashlytics.recordError(error, stack, fatal: true);
    return true;
  };
}
