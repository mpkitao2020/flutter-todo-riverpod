import 'package:flutter_todo/features/todos/domain/todo.dart';

/// 未完了で、期限日の朝 9 時がこれから先なら、その時刻を返す。
DateTime? dueNotificationTime(Todo todo, DateTime now) {
  final due = todo.dueDate;
  if (todo.completed || due == null) {
    return null;
  }
  final at = DateTime(due.year, due.month, due.day, 9);
  if (!at.isAfter(now)) {
    return null;
  }
  return at;
}
