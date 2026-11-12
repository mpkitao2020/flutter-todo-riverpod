import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_query.dart';

Todo _todo({
  required String id,
  required String title,
  bool completed = false,
  DateTime? dueDate,
  required DateTime createdAt,
}) {
  return Todo(
    id: id,
    title: title,
    completed: completed,
    dueDate: dueDate,
    createdAt: createdAt,
    updatedAt: createdAt,
  );
}

void main() {
  final banana = _todo(
    id: 'b',
    title: 'バナナ',
    createdAt: DateTime(2026, 1, 2),
    dueDate: DateTime(2026, 2, 2),
  );
  final candy = _todo(
    id: 'a',
    title: 'あめ',
    completed: true,
    createdAt: DateTime(2026, 1, 1),
  );
  final milk = _todo(
    id: 'm',
    title: '牛乳',
    createdAt: DateTime(2026, 1, 3),
    dueDate: DateTime(2026, 1, 20),
  );
  final todos = [banana, candy, milk];

  test('タイトルの一部で検索する', () {
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.all,
        sort: TodoSort.createdAt,
        query: '牛',
      ).map((todo) => todo.id),
      ['m'],
    );
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.all,
        sort: TodoSort.createdAt,
        query: '  ',
      ).map((todo) => todo.id),
      ['m', 'b', 'a'],
    );
  });

  test('未完了と完了で絞る', () {
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.incomplete,
        sort: TodoSort.createdAt,
      ).map((todo) => todo.id),
      ['m', 'b'],
    );
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.complete,
        sort: TodoSort.createdAt,
      ).map((todo) => todo.id),
      ['a'],
    );
  });

  test('作成日の新しい順、期限の近い順、タイトル順', () {
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.all,
        sort: TodoSort.createdAt,
      ).map((todo) => todo.id),
      ['m', 'b', 'a'],
    );
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.all,
        sort: TodoSort.dueDate,
      ).map((todo) => todo.id),
      ['m', 'b', 'a'],
    );
    expect(
      arrangeTodos(
        todos: todos,
        filter: TodoFilter.all,
        sort: TodoSort.title,
      ).map((todo) => todo.title),
      ['あめ', 'バナナ', '牛乳'],
    );
  });
}
