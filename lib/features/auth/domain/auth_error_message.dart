import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_todo/features/auth/domain/auth_failure.dart';

/// 認証の失敗を日本語の一文にする。
String authErrorMessage(Object error) {
  if (error is AuthFailure) {
    return error.message;
  }
  if (error is FirebaseAuthException) {
    return switch (error.code) {
      'invalid-email' => 'メールアドレスの形式が正しくありません。',
      'expired-action-code' => 'リンクの有効期限が切れています。もう一度送信してください。',
      'invalid-action-code' => 'リンクが無効です。もう一度送信してください。',
      'user-disabled' => 'このユーザーは無効になっています。',
      _ => 'サインインに失敗しました。',
    };
  }
  return 'サインインに失敗しました。';
}
