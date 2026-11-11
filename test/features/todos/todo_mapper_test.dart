import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/features/todos/data/todo_mapper.dart';

void main() {
  test('Firestore のマップを TODO にする', () {
    final created = DateTime.utc(2026, 4, 1, 9);
    final due = DateTime.utc(2026, 4, 2);
    final todo = todoFromFirestore('todo-1', {
      'title': '牛乳',
      'completed': true,
      'dueDate': Timestamp.fromDate(due),
      'createdAt': Timestamp.fromDate(created),
      'updatedAt': Timestamp.fromDate(created),
    });
    expect(todo.id, 'todo-1');
    expect(todo.title, '牛乳');
    expect(todo.completed, isTrue);
    expect(todo.dueDate?.millisecondsSinceEpoch, due.millisecondsSinceEpoch);
    expect(
      todo.createdAt.millisecondsSinceEpoch,
      created.millisecondsSinceEpoch,
    );
  });

  test('欠けている項目は空のタイトルと未完了になる', () {
    final todo = todoFromFirestore('todo-2', {});
    expect(todo.title, isEmpty);
    expect(todo.completed, isFalse);
    expect(todo.dueDate, isNull);
    expect(todo.createdAt, DateTime.fromMillisecondsSinceEpoch(0));
  });
}
