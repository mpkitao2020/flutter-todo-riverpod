import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/presentation/sign_in_page.dart';
import 'package:flutter_todo/features/todos/presentation/todo_list_page.dart';

/// 認証の状態で画面を切り替える。
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(emailLinkHandlerProvider);
    final auth = ref.watch(authUserProvider);
    return auth.when(
      loading: () => const Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(key: Key('auth-loading')),
              SizedBox(height: 12),
              Text('確認しています'),
            ],
          ),
        ),
      ),
      error: (error, stackTrace) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('認証状態を確認できませんでした', key: Key('auth-error')),
              const SizedBox(height: 12),
              FilledButton(
                key: const Key('retry-auth'),
                onPressed: () => ref.invalidate(authUserProvider),
                child: const Text('再試行'),
              ),
            ],
          ),
        ),
      ),
      data: (user) => user == null ? const SignInPage() : const TodoListPage(),
    );
  }
}
