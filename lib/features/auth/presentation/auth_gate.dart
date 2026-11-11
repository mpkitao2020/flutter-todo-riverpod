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
          child: CircularProgressIndicator(key: Key('auth-loading')),
        ),
      ),
      error: (error, stackTrace) =>
          const Scaffold(body: Center(child: Text('認証状態を確認できませんでした'))),
      data: (user) => user == null ? const SignInPage() : const TodoListPage(),
    );
  }
}
