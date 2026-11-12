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
import 'package:flutter_todo/l10n/app_localizations.dart';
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
            tooltip: AppLocalizations.of(context).signOut,
            onPressed: () => _signOut(context, ref),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('add-todo-button'),
        tooltip: AppLocalizations.of(context).add,
        onPressed: uid == null ? null : () => _add(context, ref, uid),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (!isOnline)
            Material(
              color: const Color(0xFFB71C1C),
              child: SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    AppLocalizations.of(context).offlineBanner,
                    key: const Key('offline-banner'),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              key: const Key('search-todos'),
              controller: _search,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).searchTitle,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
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
                        Text(
                          AppLocalizations.of(context).loadFailed,
                          key: const Key('todos-error'),
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          key: const Key('retry-todos'),
                          onPressed: () => ref.invalidate(todosProvider),
                          child: Text(AppLocalizations.of(context).retry),
                        ),
                      ],
                    ),
                  ),
                ),
                data: (items) {
                  if (items.isEmpty) {
                    final l10n = AppLocalizations.of(context);
                    return _scrollableFill(
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.emptyTodos,
                              key: const Key('empty-todos'),
                            ),
                            const SizedBox(height: 8),
                            Text(l10n.emptyHint),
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
                      Center(
                        child: Text(
                          AppLocalizations.of(context).filteredEmpty,
                          key: const Key('filtered-empty'),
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
                          semanticLabel: AppLocalizations.of(context)
                              .completeSemantic(todo.title),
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
                              tooltip: AppLocalizations.of(context).edit,
                              onPressed: uid == null
                                  ? null
                                  : () => _edit(context, ref, uid, todo),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              key: Key('todo-delete-${todo.id}'),
                              tooltip: AppLocalizations.of(context).delete,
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
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l10n.signOutTitle),
          content: Text(l10n.signOutBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              key: const Key('confirm-sign-out-button'),
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.signOut),
            ),
          ],
        );
      },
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
          SnackBar(
            content: Text(
              AppLocalizations.of(context).saveFailed,
              key: const Key('todo-save-error'),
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
    final l10n = AppLocalizations.of(context);
    final date = formatDueDate(due);
    return Text(
      overdue ? l10n.dueOverdue(date) : l10n.dueOn(date),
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
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l10n.deleteTitle),
          content: Text(l10n.deleteBody(todo.title)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              key: const Key('confirm-delete-button'),
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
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
        content: Text(AppLocalizations.of(context).deletedBody(todo.title)),
        action: SnackBarAction(
          key: const Key('undo-delete-button'),
          label: AppLocalizations.of(context).undo,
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

String _sortLabel(AppLocalizations l10n, TodoSort sort) {
  return switch (sort) {
    TodoSort.createdAt => l10n.sortCreatedLabel,
    TodoSort.dueDate => l10n.sortDueLabel,
    TodoSort.title => l10n.sortTitleLabel,
  };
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
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_sortLabel(l10n, sort), key: const Key('todo-sort-label')),
          if (sort == TodoSort.dueDate)
            Text(l10n.dueSortNote, key: const Key('todo-sort-due-note')),
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SegmentedButton<TodoFilter>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: TodoFilter.all,
                        label: Text(l10n.filterAll),
                      ),
                      ButtonSegment(
                        value: TodoFilter.incomplete,
                        label: Text(l10n.filterIncomplete),
                      ),
                      ButtonSegment(
                        value: TodoFilter.complete,
                        label: Text(l10n.filterComplete),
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
                tooltip: l10n.sortMenu,
                onSelected: (value) {
                  ref.read(todoListSortProvider.notifier).select(value);
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    key: const Key('sort-created'),
                    value: TodoSort.createdAt,
                    child: Text(l10n.sortCreated),
                  ),
                  PopupMenuItem(
                    key: const Key('sort-due'),
                    value: TodoSort.dueDate,
                    child: Text(l10n.sortDue),
                  ),
                  PopupMenuItem(
                    key: const Key('sort-title'),
                    value: TodoSort.title,
                    child: Text(l10n.sortTitle),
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
