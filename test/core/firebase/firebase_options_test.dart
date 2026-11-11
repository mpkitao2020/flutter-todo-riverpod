import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/firebase/firebase_emulator.dart';
import 'package:flutter_todo/core/firebase/firebase_options.dart';

void main() {
  test('FirebaseOptions が google-services.json と plist と一致する', () {
    for (final env in AppEnv.values) {
      final services = jsonDecode(
        File('android/app/src/${env.flavor}/google-services.json')
            .readAsStringSync(),
      ) as Map<String, dynamic>;
      final project = services['project_info'] as Map<String, dynamic>;
      final clients = services['client'] as List<dynamic>;
      final client = clients.cast<Map<String, dynamic>>().firstWhere((item) {
        final info = item['client_info'] as Map<String, dynamic>;
        final android = info['android_client_info'] as Map<String, dynamic>;
        return android['package_name'] == env.applicationId;
      });
      final info = client['client_info'] as Map<String, dynamic>;
      final apiKey =
          ((client['api_key'] as List<dynamic>).first
                  as Map<String, dynamic>)['current_key']
              as String;
      final android = firebaseOptionsFor(env, TargetPlatform.android);
      expect(android.apiKey, apiKey);
      expect(android.appId, info['mobilesdk_app_id']);
      expect(android.messagingSenderId, project['project_number']);
      expect(android.projectId, project['project_id']);
      expect(android.projectId, env.firebaseProjectId);
      expect(android.storageBucket, project['storage_bucket']);

      final plist = File('ios/config/${env.flavor}/GoogleService-Info.plist')
          .readAsStringSync();
      final ios = firebaseOptionsFor(env, TargetPlatform.iOS);
      expect(ios.apiKey, _plist(plist, 'API_KEY'));
      expect(ios.appId, _plist(plist, 'GOOGLE_APP_ID'));
      expect(ios.messagingSenderId, _plist(plist, 'GCM_SENDER_ID'));
      expect(ios.projectId, _plist(plist, 'PROJECT_ID'));
      expect(ios.storageBucket, _plist(plist, 'STORAGE_BUCKET'));
      expect(ios.iosBundleId, _plist(plist, 'BUNDLE_ID'));
      expect(ios.iosBundleId, env.applicationId);
    }
  });

  test('デスクトップ向けの FirebaseOptions は拒否する', () {
    expect(
      () => firebaseOptionsFor(AppEnv.local, TargetPlatform.linux),
      throwsUnsupportedError,
    );
  });

  test('HTTP で叩くエミュレータのホストは Android だけ 10.0.2.2', () {
    expect(FirebaseEmulator.httpHost(TargetPlatform.android), '10.0.2.2');
    expect(FirebaseEmulator.httpHost(TargetPlatform.iOS), 'localhost');
    expect(FirebaseEmulator.authPort, 9099);
    expect(FirebaseEmulator.firestorePort, 8080);
  });

  test('セキュリティルールは本人の uid だけを許す', () {
    final rules = File('firestore.rules').readAsStringSync();
    expect(rules, contains('match /users/{uid}/todos/{todoId}'));
    expect(rules, contains('request.auth != null && request.auth.uid == uid'));
  });
}

String _plist(String xml, String key) {
  final match = RegExp('<key>$key</key>\\s*<string>([^<]*)</string>')
      .firstMatch(xml);
  expect(match, isNotNull, reason: '$key が plist にありません');
  return match!.group(1)!;
}
