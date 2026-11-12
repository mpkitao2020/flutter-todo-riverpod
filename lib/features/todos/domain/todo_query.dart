import 'package:flutter_todo/features/todos/domain/todo.dart';

enum TodoFilter { all, incomplete, complete }

enum TodoSort { createdAt, dueDate, title }

/// 並び替えボタンの横に出す、いまの基準。
String todoSortLabel(TodoSort sort) {
  return switch (sort) {
    TodoSort.createdAt => '作成日が新しい順',
    TodoSort.dueDate => '期限が近い順',
    TodoSort.title => 'タイトル順',
  };
}

/// 表示用に絞り込み、並べ替える。元のリストは変えない。
List<Todo> arrangeTodos({
  required List<Todo> todos,
  required TodoFilter filter,
  required TodoSort sort,
  String query = '',
}) {
  final needle = query.trim();
  final filtered = [
    for (final todo in todos)
      if (switch (filter) {
            TodoFilter.all => true,
            TodoFilter.incomplete => !todo.completed,
            TodoFilter.complete => todo.completed,
          } &&
          (needle.isEmpty || todo.title.contains(needle)))
        todo,
  ];
  final sorted = [...filtered];
  switch (sort) {
    case TodoSort.createdAt:
      sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    case TodoSort.dueDate:
      sorted.sort((a, b) {
        final due = _compareDueDate(a.dueDate, b.dueDate);
        if (due != 0) {
          return due;
        }
        return a.title.compareTo(b.title);
      });
    case TodoSort.title:
      sorted.sort((a, b) => a.title.compareTo(b.title));
  }
  return sorted;
}

/// 期限がないものは後ろ。日付だけで比べる。
int _compareDueDate(DateTime? a, DateTime? b) {
  if (a == null && b == null) {
    return 0;
  }
  if (a == null) {
    return 1;
  }
  if (b == null) {
    return -1;
  }
  final aDay = DateTime(a.year, a.month, a.day);
  final bDay = DateTime(b.year, b.month, b.day);
  return aDay.compareTo(bDay);
}
