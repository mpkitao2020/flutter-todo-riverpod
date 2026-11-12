import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';

void main() {
  test('4 環境の識別子が仕様どおりである', () {
    expect(AppEnv.values.map((env) => env.flavor), [
      'local',
      'develop',
      'staging',
      'production',
    ]);
    expect(AppEnv.local.applicationId, 'com.mpkitao.fluttertodo.local');
    expect(AppEnv.develop.applicationId, 'com.mpkitao.fluttertodo.dev');
    expect(AppEnv.staging.applicationId, 'com.mpkitao.fluttertodo.stg');
    expect(AppEnv.production.applicationId, 'com.mpkitao.fluttertodo');
    expect(AppEnv.local.firebaseProjectId, 'fluttertodo-mpk-dev');
    expect(AppEnv.develop.firebaseProjectId, 'fluttertodo-mpk-dev');
    expect(AppEnv.staging.firebaseProjectId, 'fluttertodo-mpk-dev');
    expect(AppEnv.production.firebaseProjectId, 'fluttertodo-mpk-prod');
    expect(AppEnv.local.useEmulator, isTrue);
    expect(AppEnv.develop.useEmulator, isFalse);
    expect(AppEnv.local.appName, 'TODO Local');
    expect(AppEnv.develop.appName, 'TODO Dev');
    expect(AppEnv.staging.appName, 'TODO Stg');
    expect(AppEnv.production.appName, 'TODO');
    expect(
      AppEnv.production.authLinkUrl,
      'https://fluttertodo-mpk-prod.firebaseapp.com/__/auth/links',
    );
  });

  test('未知の flavor は拒否する', () {
    expect(() => AppEnv.byName('qa'), throwsStateError);
  });

  test('dart-define が local 定義と一致する', () {
    expect(AppEnv.current, AppEnv.local);
  });

  test('config JSON と Android 表示名と iOS バンドル ID が AppEnv と一致する', () {
    final pbxproj = File('ios/Runner.xcodeproj/project.pbxproj')
        .readAsStringSync();
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    for (final env in AppEnv.values) {
      final json = jsonDecode(
        File('config/${env.flavor}.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      expect(json['FLAVOR'], env.flavor);
      expect(json['APP_NAME'], env.appName);
      expect(json['APP_ID'], env.applicationId);
      expect(json['FIREBASE_PROJECT_ID'], env.firebaseProjectId);
      expect(json['USE_EMULATOR'], env.useEmulator);
      expect(json['AUTH_LINK_HOST'], env.authLinkHost);
      final strings = File(
        'android/app/src/${env.flavor}/res/values/strings.xml',
      ).readAsStringSync();
      expect(
        strings,
        contains('<string name="app_name">${env.appName}</string>'),
      );
      expect(gradle, contains('applicationId = "${env.applicationId}"'));
      expect(
        pbxproj,
        contains('PRODUCT_BUNDLE_IDENTIFIER = ${env.applicationId};'),
      );
      expect(pbxproj, contains('APP_DISPLAY_NAME = "${env.appName}";'));
    }
  });

  test('リリース署名は key.properties があるときだけ使う', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    final example = File('android/key.properties.example').readAsStringSync();
    expect(gradle, contains('key.properties'));
    expect(gradle, contains('signingConfigs.getByName("debug")'));
    expect(example, contains('storeFile='));
  });
}
