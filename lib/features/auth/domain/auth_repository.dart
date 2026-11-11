import 'package:flutter_todo/features/auth/domain/auth_user.dart';

/// メールリンク認証の窓口。
abstract class AuthRepository {
  Stream<AuthUser?> watchUser();

  bool isSignInLink(String link);

  Future<void> sendSignInLink(String email);

  Future<void> completeSignIn(String emailLink);

  Future<void> signOut();
}
