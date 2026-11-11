import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/firebase/firebase_options_develop.dart';
import 'package:flutter_todo/core/firebase/firebase_options_local.dart';
import 'package:flutter_todo/core/firebase/firebase_options_production.dart';
import 'package:flutter_todo/core/firebase/firebase_options_staging.dart';

/// flavor とプラットフォームから FirebaseOptions を選ぶ。
FirebaseOptions firebaseOptionsFor(AppEnv env, TargetPlatform platform) {
  final (FirebaseOptions android, FirebaseOptions ios) = switch (env.flavor) {
    'local' => (FirebaseOptionsLocal.android, FirebaseOptionsLocal.ios),
    'develop' => (FirebaseOptionsDevelop.android, FirebaseOptionsDevelop.ios),
    'staging' => (FirebaseOptionsStaging.android, FirebaseOptionsStaging.ios),
    'production' => (
      FirebaseOptionsProduction.android,
      FirebaseOptionsProduction.ios,
    ),
    _ => throw StateError('未知の flavor です: ${env.flavor}'),
  };
  return switch (platform) {
    TargetPlatform.android => android,
    TargetPlatform.iOS => ios,
    _ => throw UnsupportedError('このアプリは Android と iOS だけを対象にします。'),
  };
}
