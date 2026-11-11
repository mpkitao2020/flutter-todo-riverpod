import 'package:flutter/services.dart';

/// 起動時に選ぶ 4 環境。
///
/// ネイティブのアプリ ID と表示名は Flutter flavor が決める。
/// Dart 側の値は [values] が正で、`config/<flavor>.json` は
/// `--dart-define-from-file` から同じ値を渡すための契約である。
class AppEnv {
  const AppEnv({
    required this.flavor,
    required this.appName,
    required this.applicationId,
    required this.firebaseProjectId,
    required this.useEmulator,
    required this.authLinkHost,
  });

  /// Firebase Emulator Suite に接続する開発用。
  static const local = AppEnv(
    flavor: 'local',
    appName: 'TODO Local',
    applicationId: 'com.mpkitao.fluttertodo.local',
    firebaseProjectId: 'fluttertodo-mpk-dev',
    useEmulator: true,
    authLinkHost: 'fluttertodo-mpk-dev.firebaseapp.com',
  );

  /// 開発用クラウドプロジェクト。
  static const develop = AppEnv(
    flavor: 'develop',
    appName: 'TODO Dev',
    applicationId: 'com.mpkitao.fluttertodo.dev',
    firebaseProjectId: 'fluttertodo-mpk-dev',
    useEmulator: false,
    authLinkHost: 'fluttertodo-mpk-dev.firebaseapp.com',
  );

  /// develop と同じ Firebase プロジェクトを使う検証用。
  static const staging = AppEnv(
    flavor: 'staging',
    appName: 'TODO Stg',
    applicationId: 'com.mpkitao.fluttertodo.stg',
    firebaseProjectId: 'fluttertodo-mpk-dev',
    useEmulator: false,
    authLinkHost: 'fluttertodo-mpk-dev.firebaseapp.com',
  );

  /// 本番。
  static const production = AppEnv(
    flavor: 'production',
    appName: 'TODO',
    applicationId: 'com.mpkitao.fluttertodo',
    firebaseProjectId: 'fluttertodo-mpk-prod',
    useEmulator: false,
    authLinkHost: 'fluttertodo-mpk-prod.firebaseapp.com',
  );

  static const values = <AppEnv>[local, develop, staging, production];

  final String flavor;
  final String appName;
  final String applicationId;
  final String firebaseProjectId;
  final bool useEmulator;
  final String authLinkHost;

  /// メールリンクの入口。Dynamic Links は使わない。
  String get authLinkUrl => 'https://$authLinkHost/__/auth/links';

  /// コンパイル時定数とネイティブ flavor から環境を決める。
  static AppEnv get current {
    const flavor = String.fromEnvironment('FLAVOR');
    if (flavor.isEmpty) {
      throw StateError(
        'FLAVOR が未指定です。'
        'fvm flutter run --flavor <local|develop|staging|production> '
        '--dart-define-from-file=config/<flavor>.json を使ってください。',
      );
    }
    final env = byName(flavor);
    _expectDefine(
      'APP_NAME',
      const String.fromEnvironment('APP_NAME'),
      env.appName,
    );
    _expectDefine(
      'APP_ID',
      const String.fromEnvironment('APP_ID'),
      env.applicationId,
    );
    _expectDefine(
      'FIREBASE_PROJECT_ID',
      const String.fromEnvironment('FIREBASE_PROJECT_ID'),
      env.firebaseProjectId,
    );
    _expectDefine(
      'AUTH_LINK_HOST',
      const String.fromEnvironment('AUTH_LINK_HOST'),
      env.authLinkHost,
    );
    const useEmulator = bool.fromEnvironment('USE_EMULATOR');
    if (useEmulator != env.useEmulator) {
      throw StateError(
        'USE_EMULATOR=$useEmulator は ${env.flavor} の定義 (${env.useEmulator}) と一致しません。',
      );
    }
    final native = appFlavor;
    if (native != null && native != env.flavor) {
      throw StateError(
        'ネイティブ flavor ($native) と FLAVOR (${env.flavor}) が一致しません。',
      );
    }
    return env;
  }

  static AppEnv byName(String name) {
    for (final env in values) {
      if (env.flavor == name) {
        return env;
      }
    }
    throw StateError('未知の flavor です: $name');
  }

  static void _expectDefine(String key, String actual, String expected) {
    if (actual != expected) {
      throw StateError('$key=$actual は期待値 $expected と一致しません。');
    }
  }

  @override
  bool operator ==(Object other) {
    return other is AppEnv &&
        other.flavor == flavor &&
        other.appName == appName &&
        other.applicationId == applicationId &&
        other.firebaseProjectId == firebaseProjectId &&
        other.useEmulator == useEmulator &&
        other.authLinkHost == authLinkHost;
  }

  @override
  int get hashCode => Object.hash(
    flavor,
    appName,
    applicationId,
    firebaseProjectId,
    useEmulator,
    authLinkHost,
  );
}
