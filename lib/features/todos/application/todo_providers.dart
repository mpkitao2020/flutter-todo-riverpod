import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/todos/data/firestore_todo_repository.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_query.dart';
import 'package:flutter_todo/features/todos/domain/todo_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_providers.g.dart';

@Riverpod(keepAlive: true, dependencies: [])
TodoRepository todoRepository(Ref ref) {
  return FirestoreTodoRepository(FirebaseFirestore.instance);
}

@Riverpod(dependencies: [authUser, todoRepository])
Stream<List<Todo>> todos(Ref ref) {
  final user = ref.watch(authUserProvider).asData?.value;
  if (user == null) {
    return const Stream.empty();
  }
  return ref.watch(todoRepositoryProvider).watchTodos(user.uid);
}

@riverpod
class TodoListFilter extends _$TodoListFilter {
  @override
  TodoFilter build() => TodoFilter.all;

  void select(TodoFilter value) => state = value;
}

@riverpod
class TodoListSort extends _$TodoListSort {
  @override
  TodoSort build() => TodoSort.createdAt;

  void select(TodoSort value) => state = value;
}
