import 'dart:async';

import 'package:flutter_todo/features/auth/domain/auth_failure.dart';
import 'package:flutter_todo/features/auth/domain/auth_repository.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.user});

  AuthUser? user;
  final sentEmails = <String>[];
  final completedLinks = <String>[];
  var failSend = false;
  final _users = StreamController<AuthUser?>.broadcast();

  @override
  Stream<AuthUser?> watchUser() async* {
    yield user;
    yield* _users.stream;
  }

  @override
  bool isSignInLink(String link) => link.contains('oobCode=');

  @override
  Future<void> sendSignInLink(String email) async {
    if (failSend) {
      throw const AuthFailure('送信できませんでした。');
    }
    sentEmails.add(email);
  }

  @override
  Future<void> completeSignIn(String emailLink) async {
    completedLinks.add(emailLink);
    user = const AuthUser(uid: 'uid-1', email: 'user@example.com');
    _users.add(user);
  }

  @override
  Future<void> signOut() async {
    user = null;
    _users.add(null);
  }
}
