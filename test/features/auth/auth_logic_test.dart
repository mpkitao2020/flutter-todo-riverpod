import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/features/auth/data/action_code_settings_builder.dart';
import 'package:flutter_todo/features/auth/data/pending_email_store.dart';
import 'package:flutter_todo/features/auth/domain/auth_error_message.dart';
import 'package:flutter_todo/features/auth/domain/auth_failure.dart';
import 'package:flutter_todo/features/auth/domain/email_address.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('メールアドレスの粗い判定', () {
    expect(looksLikeEmail('user@example.com'), isTrue);
    expect(looksLikeEmail(' user@example.com '), isTrue);
    expect(looksLikeEmail('not-an-email'), isFalse);
    expect(looksLikeEmail('a@b'), isFalse);
  });

  test('ActionCodeSettings は Hosting のリンクを使い、dynamicLinkDomain を持たない', () {
    final settings = buildActionCodeSettings(AppEnv.develop);
    expect(settings.handleCodeInApp, isTrue);
    expect(
      settings.url,
      'https://fluttertodo-mpk-dev.firebaseapp.com/__/auth/links',
    );
    expect(settings.androidPackageName, 'com.mpkitao.fluttertodo.dev');
    expect(settings.iOSBundleId, 'com.mpkitao.fluttertodo.dev');
    expect(settings.linkDomain, isNull);
  });

  test('認証エラーを日本語にする', () {
    expect(
      authErrorMessage(FirebaseAuthException(code: 'invalid-email')),
      'メールアドレスの形式が正しくありません。',
    );
    expect(
      authErrorMessage(FirebaseAuthException(code: 'expired-action-code')),
      contains('有効期限'),
    );
    expect(authErrorMessage(const AuthFailure('送信先がありません。')), '送信先がありません。');
    expect(authErrorMessage(Exception('x')), 'サインインに失敗しました。');
  });

  test('送信先メールを端末に残して消せる', () async {
    SharedPreferences.setMockInitialValues({});
    final store = SharedPreferencesPendingEmailStore();
    expect(await store.read(), isNull);
    await store.save('user@example.com');
    expect(await store.read(), 'user@example.com');
    await store.clear();
    expect(await store.read(), isNull);
  });

  test('Android のホストと iOS の Associated Domains が環境と一致する', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(manifest, contains('android:pathPrefix="/__/auth/links"'));
    expect(manifest, contains('android:autoVerify="true"'));
    expect(gradle, contains('fluttertodo-mpk-dev.firebaseapp.com'));
    expect(gradle, contains('fluttertodo-mpk-prod.firebaseapp.com'));
    expect(
      File('ios/Runner/Runner-dev.entitlements').readAsStringSync(),
      contains('applinks:fluttertodo-mpk-dev.firebaseapp.com'),
    );
    expect(
      File('ios/Runner/Runner-prod.entitlements').readAsStringSync(),
      contains('applinks:fluttertodo-mpk-prod.firebaseapp.com'),
    );
    final pbx = File('ios/Runner.xcodeproj/project.pbxproj').readAsStringSync();
    expect(
      pbx,
      contains('CODE_SIGN_ENTITLEMENTS = Runner/Runner-dev.entitlements;'),
    );
    expect(
      pbx,
      contains('CODE_SIGN_ENTITLEMENTS = Runner/Runner-prod.entitlements;'),
    );
    final flavors = RegExp(
      r'buildSettings = \{[^}]*FLAVOR_NAME = (\w+);[^}]*\};',
      dotAll: true,
    ).allMatches(pbx).map((match) => match.group(1)).toSet();
    expect(flavors, containsAll(['local', 'develop', 'staging', 'production']));
  });
}
