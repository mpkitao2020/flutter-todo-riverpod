import 'package:flutter/material.dart';

/// タイトルを編集する。空のままでは閉じない。キャンセルは null。
Future<String?> showTodoEditor(
  BuildContext context, {
  String initialTitle = '',
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _TodoEditorDialog(initialTitle: initialTitle),
  );
}

class _TodoEditorDialog extends StatefulWidget {
  const _TodoEditorDialog({required this.initialTitle});

  final String initialTitle;

  @override
  State<_TodoEditorDialog> createState() => _TodoEditorDialogState();
}

class _TodoEditorDialogState extends State<_TodoEditorDialog> {
  late final TextEditingController _title = TextEditingController(
    text: widget.initialTitle,
  );
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialTitle.isEmpty ? 'TODO を追加' : 'TODO を編集'),
      content: TextField(
        key: const Key('todo-title-field'),
        controller: _title,
        autofocus: true,
        decoration: InputDecoration(labelText: 'タイトル', errorText: _error),
        onSubmitted: (_) => _save(),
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

  void _save() {
    final title = _title.text.trim();
    if (title.isEmpty) {
      setState(() => _error = 'タイトルを入力してください。');
      return;
    }
    Navigator.pop(context, title);
  }
}
