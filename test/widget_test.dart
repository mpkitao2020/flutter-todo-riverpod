import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/app.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/network/network_status_provider.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';
import 'package:flutter_todo/features/todos/application/due_notification_provider.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';
import 'package:flutter_todo/features/todos/data/due_notification_scheduler.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';

import 'features/todos/fake_todo_repository.dart';

class _SilentDueNotifications implements DueNotificationScheduler {
  @override
  Future<void> apply(List<Todo> todos, DateTime now) async {}
}

class _SilentEmailLinkHandler extends EmailLinkHandler {
  @override
  Future<void> build() async {}
}

void main() {
  testWidgets('選択した環境の表示名を出す', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appEnvProvider.overrideWithValue(AppEnv.staging),
          authUserProvider.overrideWith(
            (ref) => Stream.value(const AuthUser(uid: 'u', email: 'a@b.c')),
          ),
          emailLinkHandlerProvider.overrideWith(_SilentEmailLinkHandler.new),
          todoRepositoryProvider.overrideWithValue(FakeTodoRepository()),
          onlineProvider.overrideWith((ref) => Stream.value(true)),
          dueNotificationSchedulerProvider.overrideWithValue(
            _SilentDueNotifications(),
          ),
        ],
        child: const TodoApp(),
      ),
    );
    await tester.pump();

    expect(find.text('TODO Stg'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
