import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_todo/features/todos/data/todo_mapper.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_repository.dart';

class FirestoreTodoRepository implements TodoRepository {
  FirestoreTodoRepository(this.firestore);

  final FirebaseFirestore firestore;

  CollectionReference<Map<String, dynamic>> _todos(String uid) {
    return firestore.collection('users').doc(uid).collection('todos');
  }

  @override
  Stream<List<Todo>> watchTodos(String uid) {
    return _todos(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => [
            for (final doc in snapshot.docs)
              todoFromFirestore(doc.id, doc.data()),
          ],
        );
  }

  @override
  Future<void> addTodo({
    required String uid,
    required String title,
    DateTime? dueDate,
  }) {
    final now = FieldValue.serverTimestamp();
    return _todos(uid).add({
      'title': title.trim(),
      'completed': false,
      'dueDate': dueDate == null ? null : Timestamp.fromDate(dueDate),
      'createdAt': now,
      'updatedAt': now,
    });
  }

  @override
  Future<void> updateDetails({
    required String uid,
    required String id,
    required String title,
    required DateTime? dueDate,
  }) {
    return _todos(uid).doc(id).update({
      'title': title.trim(),
      'dueDate': dueDate == null ? null : Timestamp.fromDate(dueDate),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> setCompleted({
    required String uid,
    required String id,
    required bool completed,
  }) {
    return _todos(uid).doc(id).update({
      'completed': completed,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> deleteTodo({required String uid, required String id}) {
    return _todos(uid).doc(id).delete();
  }

  @override
  Future<void> restoreTodo({required String uid, required Todo todo}) {
    return _todos(uid).doc(todo.id).set({
      'title': todo.title,
      'completed': todo.completed,
      'dueDate': todo.dueDate == null
          ? null
          : Timestamp.fromDate(todo.dueDate!),
      'createdAt': Timestamp.fromDate(todo.createdAt),
      'updatedAt': Timestamp.fromDate(todo.updatedAt),
    });
  }
}
