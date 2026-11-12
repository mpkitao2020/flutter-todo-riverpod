import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/features/auth/data/action_code_settings_builder.dart';
import 'package:flutter_todo/features/auth/data/pending_email_store.dart';
import 'package:flutter_todo/features/auth/domain/auth_failure.dart';
import 'package:flutter_todo/features/auth/domain/auth_repository.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    required this.auth,
    required this.env,
    required this.pendingEmail,
  });

  final FirebaseAuth auth;
  final AppEnv env;
  final PendingEmailStore pendingEmail;

  @override
  Stream<AuthUser?> watchUser() {
    return auth.authStateChanges().map(_toUser);
  }

  @override
  bool isSignInLink(String link) => auth.isSignInWithEmailLink(link);

  @override
  Future<void> sendSignInLink(String email) async {
    await auth.sendSignInLinkToEmail(
      email: email,
      actionCodeSettings: buildActionCodeSettings(env),
    );
    await pendingEmail.save(email);
  }

  @override
  Future<void> completeSignIn(String emailLink) async {
    if (!isSignInLink(emailLink)) {
      throw const AuthFailure(
        'メールリンクではありません。',
        kind: AuthFailureKind.notEmailLink,
      );
    }
    final email = await pendingEmail.read();
    if (email == null || email.isEmpty) {
      throw const AuthFailure(
        '送信先のメールアドレスがこの端末にありません。同じ端末でもう一度送信してください。',
        kind: AuthFailureKind.pendingEmailMissing,
      );
    }
    await auth.signInWithEmailLink(email: email, emailLink: emailLink);
    await pendingEmail.clear();
  }

  @override
  Future<void> signOut() async {
    await auth.signOut();
    await pendingEmail.clear();
  }

  AuthUser? _toUser(User? user) {
    if (user == null) {
      return null;
    }
    return AuthUser(uid: user.uid, email: user.email);
  }
}
