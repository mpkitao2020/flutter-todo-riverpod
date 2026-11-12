import 'package:flutter_todo/features/todos/domain/todo.dart';

/// `users/{uid}/todos/{todoId}` の読み書き。
abstract class TodoRepository {
  Stream<List<Todo>> watchTodos(String uid);

  Future<void> addTodo({
    required String uid,
    required String title,
    DateTime? dueDate,
  });

  Future<void> updateDetails({
    required String uid,
    required String id,
    required String title,
    required DateTime? dueDate,
  });

  Future<void> setCompleted({
    required String uid,
    required String id,
    required bool completed,
  });

  Future<void> deleteTodo({required String uid, required String id});

  /// 削除した TODO を同じ ID で戻す。
  Future<void> restoreTodo({required String uid, required Todo todo});
}
