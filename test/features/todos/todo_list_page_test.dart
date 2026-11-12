import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/network/network_status_provider.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';
import 'package:flutter_todo/features/todos/application/due_notification_provider.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';
import 'package:flutter_todo/features/todos/data/due_notification_scheduler.dart';
import 'package:flutter_todo/core/time/clock.dart';
import 'package:flutter_todo/core/time/clock_provider.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_repository.dart';
import 'package:flutter_todo/features/todos/presentation/todo_list_page.dart';

import 'fake_todo_repository.dart';
import '../../localized_app.dart';

class _SilentDueNotifications implements DueNotificationScheduler {
  @override
  Future<void> apply(List<Todo> todos, DateTime now) async {}
}

class _SilentEmailLinkHandler extends EmailLinkHandler {
  @override
  Future<void> build() async {}
}

class _FixedClock implements Clock {
  _FixedClock(this.current);

  final DateTime current;

  @override
  DateTime now() => current;
}

Future<void> _pump(
  WidgetTester tester, {
  required TodoRepository repository,
  Clock? clock,
  Locale locale = const Locale('ja'),
}) {
  return tester.pumpWidget(
    ProviderScope(
      overrides: [
        appEnvProvider.overrideWithValue(AppEnv.local),
        authUserProvider.overrideWith(
          (ref) => Stream.value(const AuthUser(uid: 'user-1', email: 'a@b.c')),
        ),
        emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
        todoRepositoryProvider.overrideWithValue(repository),
        onlineProvider.overrideWith((ref) => Stream.value(true)),
        dueNotificationSchedulerProvider.overrideWithValue(
          _SilentDueNotifications(),
        ),
        if (clock != null) clockProvider.overrideWithValue(clock),
      ],
      child: localizedApp(home: const TodoListPage(), locale: locale),
    ),
  );
}

void main() {
  testWidgets('タップ領域と読み上げ名を満たす', (tester) async {
    final repository = FakeTodoRepository();
    await repository.addTodo(uid: 'user-1', title: '牛乳');
    await _pump(tester, repository: repository);
    await tester.pumpAndSettle();
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('空のときは案内を出す', (tester) async {
    await _pump(tester, repository: FakeTodoRepository());
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('empty-todos')), findsOneWidget);
    expect(find.text('右下のボタンで追加します。'), findsOneWidget);
    expect(find.text('作成日が新しい順'), findsOneWidget);
    expect(find.byKey(const Key('refresh-todos')), findsOneWidget);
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

  testWidgets('過ぎた期限は期限切れと表示する', (tester) async {
    final repository = FakeTodoRepository();
    await repository.addTodo(
      uid: 'user-1',
      title: '宿題',
      dueDate: DateTime(2026, 4, 1),
    );
    await repository.addTodo(
      uid: 'user-1',
      title: '明日の用事',
      dueDate: DateTime(2026, 4, 11),
    );
    await _pump(
      tester,
      repository: repository,
      clock: _FixedClock(DateTime(2026, 4, 10)),
    );
    await tester.pumpAndSettle();
    expect(find.text('期限 2026/04/01・期限切れ'), findsOneWidget);
    expect(find.text('期限 2026/04/11'), findsOneWidget);
  });

  testWidgets('未完了だけに絞り、タイトル順に並べる', (tester) async {
    final repository = FakeTodoRepository();
    final updated = DateTime(2026, 1, 1);
    repository.items['user-1'] = [
      Todo(
        id: 'milk',
        title: '牛乳',
        createdAt: DateTime(2026, 1, 3),
        updatedAt: updated,
      ),
      Todo(
        id: 'candy',
        title: 'あめ',
        completed: true,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: updated,
      ),
    ];
    await _pump(tester, repository: repository);
    await tester.pumpAndSettle();

    await tester.tap(find.text('未完了'));
    await tester.pumpAndSettle();
    expect(find.text('牛乳'), findsOneWidget);
    expect(find.text('あめ'), findsNothing);
    expect(find.byKey(const Key('filtered-empty')), findsNothing);

    await tester.tap(find.text('完了'));
    await tester.pumpAndSettle();
    expect(find.text('あめ'), findsOneWidget);
    expect(find.text('牛乳'), findsNothing);

    await tester.tap(find.text('すべて'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('todo-sort')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sort-title')));
    await tester.pumpAndSettle();
    final titles = tester
        .widgetList<ListTile>(find.byType(ListTile))
        .map((tile) => (tile.title! as Text).data)
        .toList();
    expect(titles, ['あめ', '牛乳']);
    expect(find.text('タイトル順'), findsOneWidget);
  });

  testWidgets('削除は元に戻せる', (tester) async {
    final repository = FakeTodoRepository();
    await repository.addTodo(uid: 'user-1', title: '牛乳');
    await _pump(tester, repository: repository);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('todo-delete-id-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-delete-button')));
    await tester.pumpAndSettle();
    expect(find.text('牛乳'), findsNothing);
    await tester.tap(find.byKey(const Key('undo-delete-button')));
    await tester.pumpAndSettle();
    expect(find.text('牛乳'), findsOneWidget);
  });

  testWidgets('オフラインのときは案内を出す', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.local),
          authUserProvider.overrideWith(
            (ref) =>
                Stream.value(const AuthUser(uid: 'user-1', email: 'a@b.c')),
          ),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
          todoRepositoryProvider.overrideWithValue(FakeTodoRepository()),
          onlineProvider.overrideWith((ref) => Stream.value(false)),
          dueNotificationSchedulerProvider.overrideWithValue(
            _SilentDueNotifications(),
          ),
        ],
        child: localizedApp(home: const TodoListPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('offline-banner')), findsOneWidget);
  });

  testWidgets('タイトルで検索できる', (tester) async {
    final repository = FakeTodoRepository();
    await repository.addTodo(uid: 'user-1', title: '牛乳');
    await repository.addTodo(uid: 'user-1', title: 'パン');
    await _pump(tester, repository: repository);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('search-todos')), '牛');
    await tester.pumpAndSettle();
    expect(find.text('牛乳'), findsOneWidget);
    expect(find.text('パン'), findsNothing);
  });

  testWidgets('保存に失敗したら知らせる', (tester) async {
    final repository = FakeTodoRepository(mutationError: Exception('offline'));
    await _pump(tester, repository: repository);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-todo-button')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('todo-title-field')), '牛乳');
    await tester.tap(find.byKey(const Key('save-todo-button')));
    await tester.pumpAndSettle();
    expect(find.text('保存できませんでした。通信を確認して、もう一度試してください。'), findsOneWidget);
  });

  testWidgets('期限順では末尾になることを書く', (tester) async {
    await _pump(tester, repository: FakeTodoRepository());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('todo-sort')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sort-due')));
    await tester.pumpAndSettle();
    expect(find.text('期限が近い順'), findsOneWidget);
    expect(find.text('期限がない項目は末尾です。'), findsOneWidget);
  });

  testWidgets('英語では検索欄のラベルが変わる', (tester) async {
    await _pump(
      tester,
      repository: FakeTodoRepository(),
      locale: const Locale('en'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Search by title'), findsOneWidget);
    expect(find.text('No TODOs yet'), findsOneWidget);
  });
}
