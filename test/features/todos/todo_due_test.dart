import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_due.dart';

Todo _todo({required bool completed, DateTime? dueDate}) {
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
  final today = DateTime(2026, 4, 10, 15);

  test('昨日までが期限で未完了なら期限切れ', () {
    expect(
      isOverdue(_todo(completed: false, dueDate: DateTime(2026, 4, 9)), today),
      isTrue,
    );
  });

  test('今日が期限なら期限切れではない', () {
    expect(
      isOverdue(_todo(completed: false, dueDate: DateTime(2026, 4, 10)), today),
      isFalse,
    );
  });

  test('完了済みと期限なしは期限切れではない', () {
    expect(
      isOverdue(_todo(completed: true, dueDate: DateTime(2026, 4, 1)), today),
      isFalse,
    );
    expect(isOverdue(_todo(completed: false), today), isFalse);
  });

  test('日付を年月日で出す', () {
    expect(formatDueDate(DateTime(2026, 4, 9)), '2026/04/09');
  });
}
