import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/features/todos/domain/due_notification_time.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';

Todo _todo({bool completed = false, DateTime? dueDate}) {
  final created = DateTime(2026, 4, 1);
  return Todo(
    id: '1',
    title: '宿題',
    completed: completed,
    dueDate: dueDate,
    createdAt: created,
    updatedAt: created,
  );
}

void main() {
  test('期限日の朝9時がこれからのときだけ通知する', () {
    final when = dueNotificationTime(
      _todo(dueDate: DateTime(2026, 4, 10)),
      DateTime(2026, 4, 10, 8),
    );
    expect(when, DateTime(2026, 4, 10, 9));
  });

  test('朝9時を過ぎた期限と、完了済みと、期限なしは通知しない', () {
    expect(
      dueNotificationTime(
        _todo(dueDate: DateTime(2026, 4, 10)),
        DateTime(2026, 4, 10, 9),
      ),
      isNull,
    );
    expect(
      dueNotificationTime(
        _todo(completed: true, dueDate: DateTime(2026, 4, 11)),
        DateTime(2026, 4, 10, 8),
      ),
      isNull,
    );
    expect(dueNotificationTime(_todo(), DateTime(2026, 4, 10, 8)), isNull);
  });
}
