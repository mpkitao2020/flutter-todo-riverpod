import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_todo/features/auth/domain/auth_failure.dart';
import 'package:flutter_todo/l10n/app_localizations.dart';

/// 認証の失敗を画面の言語で一文にする。
///
/// [l10n] を省略したときは日本語。単体テストが日本語の文言を見るため。
String authErrorMessage(Object error, {AppLocalizations? l10n}) {
  final messages = l10n ?? lookupAppLocalizations(const Locale('ja'));
  if (error is AuthFailure) {
    return switch (error.kind) {
      AuthFailureKind.notEmailLink => messages.notEmailLink,
      AuthFailureKind.pendingEmailMissing => messages.pendingEmailMissing,
      null => error.message,
    };
  }
  if (error is FirebaseAuthException) {
    return switch (error.code) {
      'invalid-email' => messages.invalidEmail,
      'expired-action-code' => messages.linkExpired,
      'invalid-action-code' => messages.linkInvalid,
      'user-disabled' => messages.userDisabled,
      _ => messages.signInFailed,
    };
  }
  return messages.signInFailed;
}
