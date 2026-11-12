import 'dart:async';

import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_repository.dart';

class FakeTodoRepository implements TodoRepository {
  FakeTodoRepository({this.error, this.mutationError});

  Object? error;
  Object? mutationError;
  final items = <String, List<Todo>>{};
  final _controllers = <String, StreamController<List<Todo>>>{};
  var _nextId = 1;

  @override
  Stream<List<Todo>> watchTodos(String uid) {
    if (error != null) {
      return Stream.error(error!);
    }
    final controller = _controllers.putIfAbsent(
      uid,
      StreamController<List<Todo>>.broadcast,
    );
    return Stream<List<Todo>>.multi((listener) {
      listener.add(List.unmodifiable(items[uid] ?? const []));
      final subscription = controller.stream.listen(
        listener.add,
        onError: listener.addError,
      );
      listener.onCancel = subscription.cancel;
    });
  }

  void _emit(String uid) {
    _controllers[uid]?.add(List.unmodifiable(items[uid] ?? const []));
  }

  void _guard() {
    final failure = mutationError;
    if (failure != null) {
      throw failure;
    }
  }

  @override
  Future<void> addTodo({
    required String uid,
    required String title,
    DateTime? dueDate,
  }) async {
    _guard();
    final now = DateTime.utc(2026, 1, 1);
    final list = items.putIfAbsent(uid, () => []);
    list.insert(
      0,
      Todo(
        id: 'id-${_nextId++}',
        title: title.trim(),
        dueDate: dueDate,
        createdAt: now,
        updatedAt: now,
      ),
    );
    _emit(uid);
  }

  @override
  Future<void> updateDetails({
    required String uid,
    required String id,
    required String title,
    required DateTime? dueDate,
  }) async {
    _guard();
    final list = items[uid];
    if (list == null) {
      return;
    }
    final index = list.indexWhere((todo) => todo.id == id);
    if (index < 0) {
      return;
    }
    list[index] = list[index].copyWith(title: title.trim(), dueDate: dueDate);
    _emit(uid);
  }

  @override
  Future<void> setCompleted({
    required String uid,
    required String id,
    required bool completed,
  }) async {
    _guard();
    final list = items[uid];
    if (list == null) {
      return;
    }
    final index = list.indexWhere((todo) => todo.id == id);
    if (index < 0) {
      return;
    }
    list[index] = list[index].copyWith(completed: completed);
    _emit(uid);
  }

  @override
  Future<void> deleteTodo({required String uid, required String id}) async {
    _guard();
    items[uid]?.removeWhere((todo) => todo.id == id);
    _emit(uid);
  }

  @override
  Future<void> restoreTodo({required String uid, required Todo todo}) async {
    _guard();
    final list = items.putIfAbsent(uid, () => []);
    list.removeWhere((item) => item.id == todo.id);
    list.insert(0, todo);
    _emit(uid);
  }
}

class HangingTodoRepository implements TodoRepository {
  final _pending = StreamController<List<Todo>>();

  @override
  Stream<List<Todo>> watchTodos(String uid) => _pending.stream;

  @override
  Future<void> addTodo({
    required String uid,
    required String title,
    DateTime? dueDate,
  }) async {}

  @override
  Future<void> updateDetails({
    required String uid,
    required String id,
    required String title,
    required DateTime? dueDate,
  }) async {}

  @override
  Future<void> setCompleted({
    required String uid,
    required String id,
    required bool completed,
  }) async {}

  @override
  Future<void> deleteTodo({required String uid, required String id}) async {}

  @override
  Future<void> restoreTodo({required String uid, required Todo todo}) async {}
}
