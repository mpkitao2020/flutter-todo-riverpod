import 'package:flutter_todo/core/time/clock_provider.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';
import 'package:flutter_todo/features/todos/data/due_notification_scheduler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'due_notification_provider.g.dart';

@Riverpod(keepAlive: true, dependencies: [])
DueNotificationScheduler dueNotificationScheduler(Ref ref) {
  return LocalDueNotificationScheduler();
}

/// 一覧の変化に合わせて期限の通知を予約し直す。
@Riverpod(
  keepAlive: true,
  dependencies: [todos, dueNotificationScheduler, clock],
)
void dueNotificationBinder(Ref ref) {
  ref.listen(todosProvider, (previous, next) {
    final items = next.asData?.value;
    if (items == null) {
      return;
    }
    final now = ref.read(clockProvider).now();
    ref.read(dueNotificationSchedulerProvider).apply(items, now);
  });
}
