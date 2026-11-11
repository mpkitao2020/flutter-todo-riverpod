import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';
import 'package:flutter_todo/features/auth/presentation/auth_gate.dart';
import 'package:flutter_todo/features/auth/presentation/sign_in_page.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';

import '../todos/fake_todo_repository.dart';
import 'fake_auth_repository.dart';

class _SilentEmailLinkHandler extends EmailLinkHandler {
  @override
  Future<void> build() async {}
}

void main() {
  testWidgets('リンクを送信し、local では貼り付け欄が出る', (tester) async {
    final repository = FakeAuthRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.local),
          authRepositoryProvider.overrideWithValue(repository),
        ],
        child: const MaterialApp(home: SignInPage()),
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
        ],
        child: const MaterialApp(home: SignInPage()),
      ),
    );
    expect(find.byKey(const Key('emulator-link-field')), findsNothing);
  });

  testWidgets('未入力に近いメールは送らない', (tester) async {
    final repository = FakeAuthRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.develop),
          authRepositoryProvider.overrideWithValue(repository),
        ],
        child: const MaterialApp(home: SignInPage()),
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
        ],
        child: const MaterialApp(home: AuthGate()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('TODO Stg'), findsOneWidget);
    expect(find.byKey(const Key('empty-todos')), findsOneWidget);
    expect(find.byKey(const Key('sign-out-button')), findsOneWidget);
  });
}
