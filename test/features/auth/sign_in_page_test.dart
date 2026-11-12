import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/network/network_status_provider.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_failure.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';
import 'package:flutter_todo/features/auth/presentation/auth_gate.dart';
import 'package:flutter_todo/features/auth/presentation/sign_in_page.dart';
import 'package:flutter_todo/features/todos/application/due_notification_provider.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';
import 'package:flutter_todo/features/todos/data/due_notification_scheduler.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';

import '../todos/fake_todo_repository.dart';
import 'fake_auth_repository.dart';
import '../../localized_app.dart';

class _SilentDueNotifications implements DueNotificationScheduler {
  @override
  Future<void> apply(List<Todo> todos, DateTime now) async {}
}

class _SilentEmailLinkHandler extends EmailLinkHandler {
  @override
  Future<void> build() async {}
}

class _FailedEmailLinkHandler extends EmailLinkHandler {
  @override
  Future<void> build() async {
    throw const AuthFailure('リンクの有効期限が切れています。もう一度送信してください。');
  }
}

void main() {
  testWidgets('リンクを送信し、local では貼り付け欄が出る', (tester) async {
    final repository = FakeAuthRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.local),
          authRepositoryProvider.overrideWithValue(repository),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
        ],
        child: localizedApp(home: const SignInPage()),
      ),
    );

    expect(find.byKey(const Key('emulator-link-field')), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('email-field')),
      'user@example.com',
    );
    await tester.tap(find.byKey(const Key('send-link-button')));
    await tester.pump();

    expect(repository.sentEmails, ['user@example.com']);
    expect(find.text('サインイン用のリンクを送信しました。同じ端末で開いてください。'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('emulator-link-field')),
      'http://127.0.0.1:9099/emulator/action?mode=signIn&oobCode=abc',
    );
    await tester.tap(find.byKey(const Key('complete-link-button')));
    await tester.pump();
    expect(repository.completedLinks, hasLength(1));
  });

  testWidgets('develop ではエミュレータ用の貼り付け欄を出さない', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.develop),
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
        ],
        child: localizedApp(home: const SignInPage()),
      ),
    );
    expect(find.byKey(const Key('emulator-link-field')), findsNothing);
    expect(find.byKey(const Key('email-link-help')), findsOneWidget);
  });

  testWidgets('未入力に近いメールは送らない', (tester) async {
    final repository = FakeAuthRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.develop),
          authRepositoryProvider.overrideWithValue(repository),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
        ],
        child: localizedApp(home: const SignInPage()),
      ),
    );
    await tester.enterText(find.byKey(const Key('email-field')), 'bad');
    await tester.tap(find.byKey(const Key('send-link-button')));
    await tester.pump();
    expect(repository.sentEmails, isEmpty);
    expect(find.text('メールアドレスの形式が正しくありません。'), findsOneWidget);
  });

  testWidgets('サインイン済みなら仮のホームを出す', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.staging),
          authUserProvider.overrideWith(
            (ref) => Stream.value(
              const AuthUser(uid: 'u', email: 'user@example.com'),
            ),
          ),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
          todoRepositoryProvider.overrideWithValue(FakeTodoRepository()),
          onlineProvider.overrideWith((ref) => Stream.value(true)),
          dueNotificationSchedulerProvider.overrideWithValue(
            _SilentDueNotifications(),
          ),
        ],
        child: localizedApp(home: const AuthGate()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('TODO Stg'), findsOneWidget);
    expect(find.byKey(const Key('empty-todos')), findsOneWidget);
    expect(find.byKey(const Key('sign-out-button')), findsOneWidget);
    expect(find.text('作成日が新しい順'), findsOneWidget);
  });

  testWidgets('メールリンクの失敗をログイン画面に出す', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.develop),
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
          emailLinkHandlerProvider.overrideWith(_FailedEmailLinkHandler.new),
        ],
        child: localizedApp(home: const SignInPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('リンクの有効期限が切れています。もう一度送信してください。'), findsOneWidget);
  });

  testWidgets('認証状態の失敗では再試行を出す', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.local),
          authUserProvider.overrideWith(
            (ref) => Stream<AuthUser?>.error(Exception('offline')),
          ),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
        ],
        child: localizedApp(home: const AuthGate()),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('retry-auth')), findsOneWidget);
    expect(find.text('認証状態を確認できませんでした'), findsOneWidget);
  });
}
