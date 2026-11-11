import 'package:flutter_todo/features/todos/domain/todo.dart';

/// 未完了で、期限の日付が今日より前なら期限切れ。
bool isOverdue(Todo todo, DateTime now) {
  final due = todo.dueDate;
  if (todo.completed || due == null) {
    return false;
  }
  final today = DateTime(now.year, now.month, now.day);
  final dueDay = DateTime(due.year, due.month, due.day);
  return dueDay.isBefore(today);
}

/// 画面に出す日付。時刻は捨てる。
String formatDueDate(DateTime date) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return '${local.year}/$month/$day';
}
