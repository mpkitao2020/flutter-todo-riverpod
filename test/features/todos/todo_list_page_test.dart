import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';
import 'package:flutter_todo/features/todos/domain/todo_repository.dart';
import 'package:flutter_todo/features/todos/presentation/todo_list_page.dart';

import 'fake_todo_repository.dart';

class _SilentEmailLinkHandler extends EmailLinkHandler {
  @override
  Future<void> build() async {}
}

Future<void> _pump(WidgetTester tester, {required TodoRepository repository}) {
  return tester.pumpWidget(
    ProviderScope(
      overrides: [
        appEnvProvider.overrideWithValue(AppEnv.local),
        authUserProvider.overrideWith(
          (ref) => Stream.value(const AuthUser(uid: 'user-1', email: 'a@b.c')),
        ),
        emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
        todoRepositoryProvider.overrideWithValue(repository),
      ],
      child: const MaterialApp(home: TodoListPage()),
    ),
  );
}

void main() {
  testWidgets('空のときは案内を出す', (tester) async {
    await _pump(tester, repository: FakeTodoRepository());
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('empty-todos')), findsOneWidget);
  });

  testWidgets('追加、完了、編集、削除ができる', (tester) async {
    final repository = FakeTodoRepository();
    await _pump(tester, repository: repository);
    await tester.pump();

    await tester.tap(find.byKey(const Key('add-todo-button')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('todo-title-field')), '牛乳を買う');
    await tester.tap(find.byKey(const Key('save-todo-button')));
    await tester.pumpAndSettle();
    expect(find.text('牛乳を買う'), findsOneWidget);

    await tester.tap(find.byKey(const Key('todo-complete-id-1')));
    await tester.pump();
    final checkbox = tester.widget<Checkbox>(
      find.byKey(const Key('todo-complete-id-1')),
    );
    expect(checkbox.value, isTrue);

    await tester.tap(find.byKey(const Key('todo-tile-id-1')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('todo-title-field')), 'パンを買う');
    await tester.tap(find.byKey(const Key('save-todo-button')));
    await tester.pumpAndSettle();
    expect(find.text('パンを買う'), findsOneWidget);

    await tester.tap(find.byKey(const Key('todo-delete-id-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-delete-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('empty-todos')), findsOneWidget);
  });

  testWidgets('空のタイトルは保存できない', (tester) async {
    await _pump(tester, repository: FakeTodoRepository());
    await tester.pump();
    await tester.tap(find.byKey(const Key('add-todo-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-todo-button')));
    await tester.pump();
    expect(find.text('タイトルを入力してください。'), findsOneWidget);
  });

  testWidgets('読み込み失敗と再試行を出す', (tester) async {
    final repository = FakeTodoRepository(error: Exception('offline'));
    await _pump(tester, repository: repository);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('todos-error')), findsOneWidget);
    expect(find.byKey(const Key('retry-todos')), findsOneWidget);
  });

  testWidgets('最初のイベントまでは読み込み中', (tester) async {
    await _pump(tester, repository: HangingTodoRepository());
    await tester.pump();
    expect(find.byKey(const Key('todos-loading')), findsOneWidget);
  });
}
