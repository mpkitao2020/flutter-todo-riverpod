import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo.freezed.dart';

/// ユーザーの TODO。期限の表示は別フィーチャーで足す。
@freezed
abstract class Todo with _$Todo {
  const factory Todo({
    required String id,
    required String title,
    @Default(false) bool completed,
    DateTime? dueDate,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Todo;
}
