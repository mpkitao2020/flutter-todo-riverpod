import 'package:flutter_todo/features/todos/domain/todo.dart';

/// `users/{uid}/todos/{todoId}` の読み書き。
abstract class TodoRepository {
  Stream<List<Todo>> watchTodos(String uid);

  Future<void> addTodo({required String uid, required String title});

  Future<void> updateTitle({
    required String uid,
    required String id,
    required String title,
  });

  Future<void> setCompleted({
    required String uid,
    required String id,
    required bool completed,
  });

  Future<void> deleteTodo({required String uid, required String id});
}
