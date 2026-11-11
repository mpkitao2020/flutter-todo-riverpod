import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';

/// 骨格段階の画面。認証と TODO は後続フィーチャーで置き換える。
class EnvHomePage extends ConsumerWidget {
  const EnvHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(appEnvProvider);
    return Scaffold(
      appBar: AppBar(title: Text(env.appName, key: const Key('env-app-name'))),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('環境: ${env.flavor}', key: const Key('env-flavor')),
          const SizedBox(height: 8),
          Text('アプリ ID: ${env.applicationId}'),
          const SizedBox(height: 8),
          Text('Firebase: ${env.firebaseProjectId}'),
          const SizedBox(height: 8),
          Text(env.useEmulator ? '接続先: Emulator Suite' : '接続先: クラウド'),
        ],
      ),
    );
  }
}
