import 'package:flutter/material.dart';
import 'package:flutter_todo/features/todos/domain/todo_draft.dart';
import 'package:flutter_todo/features/todos/domain/todo_due.dart';

typedef DatePicker = Future<DateTime?> Function(
  BuildContext context,
  DateTime initialDate,
);

/// タイトルと期限を編集する。空のタイトルでは閉じない。
Future<TodoDraft?> showTodoEditor(
  BuildContext context, {
  String initialTitle = '',
  DateTime? initialDueDate,
  DatePicker? pickDate,
}) {
  return showDialog<TodoDraft>(
    context: context,
    builder: (context) => _TodoEditorDialog(
      initialTitle: initialTitle,
      initialDueDate: initialDueDate,
      pickDate: pickDate ?? _pickDate,
    ),
  );
}

Future<DateTime?> _pickDate(BuildContext context, DateTime initialDate) {
  final now = DateTime.now();
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: DateTime(now.year - 5),
    lastDate: DateTime(now.year + 5),
  );
}

class _TodoEditorDialog extends StatefulWidget {
  const _TodoEditorDialog({
    required this.initialTitle,
    required this.initialDueDate,
    required this.pickDate,
  });

  final String initialTitle;
  final DateTime? initialDueDate;
  final DatePicker pickDate;

  @override
  State<_TodoEditorDialog> createState() => _TodoEditorDialogState();
}

class _TodoEditorDialogState extends State<_TodoEditorDialog> {
  late final TextEditingController _title = TextEditingController(
    text: widget.initialTitle,
  );
  DateTime? _dueDate;
  String? _error;

  @override
  void initState() {
    super.initState();
    final due = widget.initialDueDate;
    _dueDate = due == null ? null : DateTime(due.year, due.month, due.day);
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final due = _dueDate;
    return AlertDialog(
      title: Text(widget.initialTitle.isEmpty ? 'TODO を追加' : 'TODO を編集'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            key: const Key('todo-title-field'),
            controller: _title,
            autofocus: true,
            decoration: InputDecoration(labelText: 'タイトル', errorText: _error),
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  due == null ? '期限なし' : '期限 ${formatDueDate(due)}',
                  key: const Key('todo-due-label'),
                ),
              ),
              TextButton(
                key: const Key('pick-due-date-button'),
                onPressed: _pick,
                child: const Text('日付'),
              ),
              if (due != null)
                TextButton(
                  key: const Key('clear-due-date-button'),
                  onPressed: () => setState(() => _dueDate = null),
                  child: const Text('クリア'),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('キャンセル'),
        ),
        FilledButton(
          key: const Key('save-todo-button'),
          onPressed: _save,
          child: const Text('保存'),
        ),
      ],
    );
  }

  Future<void> _pick() async {
    final initial = _dueDate ?? DateTime.now();
    final picked = await widget.pickDate(
      context,
      DateTime(initial.year, initial.month, initial.day),
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() {
      _dueDate = DateTime(picked.year, picked.month, picked.day);
    });
  }

  void _save() {
    final title = _title.text.trim();
    if (title.isEmpty) {
      setState(() => _error = 'タイトルを入力してください。');
      return;
    }
    Navigator.pop(context, TodoDraft(title: title, dueDate: _dueDate));
  }
}
