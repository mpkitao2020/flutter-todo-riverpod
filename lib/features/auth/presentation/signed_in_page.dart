import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';

/// TODO 一覧ができるまでの仮画面。
class SignedInPage extends ConsumerWidget {
  const SignedInPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvProvider);
    final email = ref.watch(authUserProvider).value?.email;
    return Scaffold(
      appBar: AppBar(
        title: Text(env.appName),
        actions: [
          IconButton(
            key: const Key('sign-out-button'),
            tooltip: 'サインアウト',
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Text(
          '${email ?? 'ユーザー'} でサインインしています',
          key: const Key('signed-in-label'),
        ),
      ),
    );
  }
}
