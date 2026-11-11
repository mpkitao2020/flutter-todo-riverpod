/// 編集ダイアログが返すタイトルと期限。
class TodoDraft {
  const TodoDraft({required this.title, this.dueDate});

  final String title;
  final DateTime? dueDate;
}
