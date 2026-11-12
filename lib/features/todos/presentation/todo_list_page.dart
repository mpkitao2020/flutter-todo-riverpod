import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/core/network/network_status_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/core/time/clock_provider.dart';
import 'package:flutter_todo/features/todos/application/due_notification_provider.dart';
import 'package:flutter_todo/features/todos/application/todo_providers.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/features/todos/domain/todo_due.dart';
import 'package:flutter_todo/features/todos/domain/todo_query.dart';
import 'package:flutter_todo/features/todos/presentation/todo_editor_dialog.dart';

class TodoListPage extends ConsumerStatefulWidget {
  const TodoListPage({super.key});

  @override
  ConsumerState<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends ConsumerState<TodoListPage> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final env = ref.watch(appEnvProvider);
    final isOnline = ref.watch(onlineProvider).value ?? true;
    ref.watch(dueNotificationBinderProvider);
    final todos = ref.watch(todosProvider);
    final uid = ref.watch(authUserProvider).asData?.value?.uid;
    final now = ref.watch(clockProvider).now();
    final filter = ref.watch(todoListFilterProvider);
    final sort = ref.watch(todoListSortProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(env.appName),
        actions: [
          IconButton(
            key: const Key('sign-out-button'),
            tooltip: 'サインアウト',
            onPressed: () => _signOut(context, ref),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('add-todo-button'),
        tooltip: '追加',
        onPressed: uid == null ? null : () => _add(context, ref, uid),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (!isOnline)
            const Material(
              color: Color(0xFFB71C1C),
              child: SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text(
                    'オフラインです。保存は接続後に送られます。',
                    key: Key('offline-banner'),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              key: const Key('search-todos'),
              controller: _search,
              decoration: const InputDecoration(
                labelText: 'タイトルで検索',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          const _TodoQueryBar(),
          Expanded(
            child: RefreshIndicator(
              key: const Key('refresh-todos'),
              onRefresh: () => _refresh(ref),
              child: todos.when(
                loading: () => _scrollableFill(
                  const Center(
                    child: CircularProgressIndicator(key: Key('todos-loading')),
                  ),
                ),
                error: (error, stackTrace) => _scrollableFill(
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('読み込みに失敗しました', key: Key('todos-error')),
                        const SizedBox(height: 12),
                        FilledButton(
                          key: const Key('retry-todos'),
                          onPressed: () => ref.invalidate(todosProvider),
                          child: const Text('再試行'),
                        ),
                      ],
                    ),
                  ),
                ),
                data: (items) {
                  if (items.isEmpty) {
                    return _scrollableFill(
                      const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('まだ TODO がありません', key: Key('empty-todos')),
                            SizedBox(height: 8),
                            Text('右下のボタンで追加します。'),
                          ],
                        ),
                      ),
                    );
                  }
                  final visible = arrangeTodos(
                    todos: items,
                    filter: filter,
                    sort: sort,
                    query: _search.text,
                  );
                  if (visible.isEmpty) {
                    return _scrollableFill(
                      const Center(
                        child: Text(
                          '該当する TODO がありません',
                          key: Key('filtered-empty'),
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: visible.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final todo = visible[index];
                      return ListTile(
                        key: Key('todo-tile-${todo.id}'),
                        leading: Checkbox(
                          key: Key('todo-complete-${todo.id}'),
                          semanticLabel: '${todo.title}を完了にする',
                          value: todo.completed,
                          onChanged: uid == null
                              ? null
                              : (value) {
                                  _setCompleted(
                                    context,
                                    ref,
                                    uid: uid,
                                    id: todo.id,
                                    completed: value ?? false,
                                  );
                                },
                        ),
                        title: Text(
                          todo.title,
                          style: todo.completed
                              ? const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                )
                              : null,
                        ),
                        subtitle: _dueSubtitle(context, todo, now),
                        onTap: uid == null
                            ? null
                            : () => _edit(context, ref, uid, todo),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              key: Key('todo-edit-${todo.id}'),
                              tooltip: '編集',
                              onPressed: uid == null
                                  ? null
                                  : () => _edit(context, ref, uid, todo),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              key: Key('todo-delete-${todo.id}'),
                              tooltip: '削除',
                              onPressed: uid == null
                                  ? null
                                  : () => _delete(context, ref, uid, todo),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(todosProvider);
    try {
      await ref.read(todosProvider.future);
    } on Object {
      // 失敗は一覧のエラー表示に任せる。
    }
  }

  Future<void> _add(BuildContext context, WidgetRef ref, String uid) async {
    final draft = await showTodoEditor(context);
    if (draft == null || !context.mounted) {
      return;
    }
    await _save(
      context,
      () => ref
          .read(todoRepositoryProvider)
          .addTodo(uid: uid, title: draft.title, dueDate: draft.dueDate),
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    String uid,
    Todo todo,
  ) async {
    final draft = await showTodoEditor(
      context,
      initialTitle: todo.title,
      initialDueDate: todo.dueDate,
    );
    if (draft == null || !context.mounted) {
      return;
    }
    await _save(
      context,
      () => ref
          .read(todoRepositoryProvider)
          .updateDetails(
            uid: uid,
            id: todo.id,
            title: draft.title,
            dueDate: draft.dueDate,
          ),
    );
  }

  Future<void> _setCompleted(
    BuildContext context,
    WidgetRef ref, {
    required String uid,
    required String id,
    required bool completed,
  }) {
    return _save(
      context,
      () => ref
          .read(todoRepositoryProvider)
          .setCompleted(uid: uid, id: id, completed: completed),
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('サインアウトしますか'),
        content: const Text('この端末のサインインを終了します。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            key: const Key('confirm-sign-out-button'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('サインアウト'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    await ref.read(authRepositoryProvider).signOut();
  }

  Future<bool> _save(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      return true;
    } on Object {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '保存できませんでした。通信を確認して、もう一度試してください。',
              key: Key('todo-save-error'),
            ),
          ),
        );
      }
      return false;
    }
  }

  Widget? _dueSubtitle(BuildContext context, Todo todo, DateTime now) {
    final due = todo.dueDate;
    if (due == null) {
      return null;
    }
    final overdue = isOverdue(todo, now);
    return Text(
      overdue ? '期限 ${formatDueDate(due)}・期限切れ' : '期限 ${formatDueDate(due)}',
      key: Key('todo-due-${todo.id}'),
      style: overdue
          ? TextStyle(color: Theme.of(context).colorScheme.error)
          : null,
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    String uid,
    Todo todo,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('削除しますか'),
        content: Text('「${todo.title}」を削除します。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            key: const Key('confirm-delete-button'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('削除'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    final deleted = await _save(
      context,
      () => ref.read(todoRepositoryProvider).deleteTodo(uid: uid, id: todo.id),
    );
    if (!deleted || !context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('「${todo.title}」を削除しました'),
        action: SnackBarAction(
          key: const Key('undo-delete-button'),
          label: '元に戻す',
          onPressed: () {
            _save(
              context,
              () => ref
                  .read(todoRepositoryProvider)
                  .restoreTodo(uid: uid, todo: todo),
            );
          },
        ),
      ),
    );
  }
}

Widget _scrollableFill(Widget child) {
  return LayoutBuilder(
    builder: (context, constraints) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: child,
          ),
        ],
      );
    },
  );
}

class _TodoQueryBar extends ConsumerWidget {
  const _TodoQueryBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(todoListFilterProvider);
    final sort = ref.watch(todoListSortProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(todoSortLabel(sort), key: const Key('todo-sort-label')),
          if (sort == TodoSort.dueDate)
            const Text('期限がない項目は末尾です。', key: Key('todo-sort-due-note')),
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SegmentedButton<TodoFilter>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: TodoFilter.all, label: Text('すべて')),
                      ButtonSegment(
                        value: TodoFilter.incomplete,
                        label: Text('未完了'),
                      ),
                      ButtonSegment(
                        value: TodoFilter.complete,
                        label: Text('完了'),
                      ),
                    ],
                    selected: {filter},
                    onSelectionChanged: (value) {
                      ref
                          .read(todoListFilterProvider.notifier)
                          .select(value.first);
                    },
                  ),
                ),
              ),
              PopupMenuButton<TodoSort>(
                key: const Key('todo-sort'),
                tooltip: '並び替え',
                onSelected: (value) {
                  ref.read(todoListSortProvider.notifier).select(value);
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    key: Key('sort-created'),
                    value: TodoSort.createdAt,
                    child: Text('作成日'),
                  ),
                  PopupMenuItem(
                    key: Key('sort-due'),
                    value: TodoSort.dueDate,
                    child: Text('期限'),
                  ),
                  PopupMenuItem(
                    key: Key('sort-title'),
                    value: TodoSort.title,
                    child: Text('タイトル'),
                  ),
                ],
                icon: const Icon(Icons.sort),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
