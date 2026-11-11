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
  Future<void> addTodo({required String uid, required String title}) {
    final now = FieldValue.serverTimestamp();
    return _todos(uid).add({
      'title': title.trim(),
      'completed': false,
      'dueDate': null,
      'createdAt': now,
      'updatedAt': now,
    });
  }

  @override
  Future<void> updateTitle({
    required String uid,
    required String id,
    required String title,
  }) {
    return _todos(uid).doc(id).update({
      'title': title.trim(),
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
}
