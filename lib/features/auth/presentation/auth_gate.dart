import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/presentation/sign_in_page.dart';
import 'package:flutter_todo/l10n/app_localizations.dart';
import 'package:flutter_todo/features/todos/presentation/todo_list_page.dart';

/// 認証の状態で画面を切り替える。
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(emailLinkHandlerProvider);
    final auth = ref.watch(authUserProvider);
    final l10n = AppLocalizations.of(context);
    return auth.when(
      loading: () => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(key: Key('auth-loading')),
              const SizedBox(height: 12),
              Text(l10n.checkingAuth),
            ],
          ),
        ),
      ),
      error: (error, stackTrace) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.authStateFailed, key: const Key('auth-error')),
              const SizedBox(height: 12),
              FilledButton(
                key: const Key('retry-auth'),
                onPressed: () => ref.invalidate(authUserProvider),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      ),
      data: (user) => user == null ? const SignInPage() : const TodoListPage(),
    );
  }
}
