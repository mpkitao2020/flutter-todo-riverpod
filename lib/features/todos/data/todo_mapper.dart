import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';

/// Firestore のマップを TODO にする。欠損は安全な初期値に倒す。
Todo todoFromFirestore(String id, Map<String, dynamic> data) {
  return Todo(
    id: id,
    title: data['title'] as String? ?? '',
    completed: data['completed'] as bool? ?? false,
    dueDate: _date(data['dueDate']),
    createdAt:
        _date(data['createdAt']) ?? DateTime.fromMillisecondsSinceEpoch(0),
    updatedAt:
        _date(data['updatedAt']) ?? DateTime.fromMillisecondsSinceEpoch(0),
  );
}

DateTime? _date(Object? value) {
  if (value is Timestamp) {
    return value.toDate();
  }
  if (value is DateTime) {
    return value;
  }
  return null;
}
