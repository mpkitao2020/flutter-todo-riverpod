import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_error_message.dart';
import 'package:flutter_todo/features/auth/domain/email_address.dart';

class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  final _email = TextEditingController();
  final _link = TextEditingController();
  var _busy = false;
  String? _message;

  @override
  void dispose() {
    _email.dispose();
    _link.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final env = ref.watch(appEnvProvider);
    final linkState = ref.watch(emailLinkHandlerProvider);
    final linkError = linkState.hasError && linkState.error != null
        ? authErrorMessage(linkState.error!)
        : null;
    final shown = _message ?? linkError;
    return Scaffold(
      appBar: AppBar(title: Text(env.appName)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'パスワードのないメールリンクでサインインします。',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          if (!env.useEmulator) ...[
            const Text(
              '送信後、受信箱を開き、届いたメールのリンクをこの端末でタップしてください。',
              key: Key('email-link-help'),
            ),
            const SizedBox(height: 16),
          ],
          TextField(
            key: const Key('email-field'),
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: const InputDecoration(
              labelText: 'メールアドレス',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _send(),
          ),
          const SizedBox(height: 12),
          FilledButton(
            key: const Key('send-link-button'),
            onPressed: _busy ? null : _send,
            child: Text(_busy ? '送信しています' : 'リンクを送信'),
          ),
          if (env.useEmulator) ...[
            const SizedBox(height: 24),
            Text(
              'local では、エミュレータの画面に出たリンクを貼り付けます。',
              key: const Key('emulator-link-help'),
            ),
            const SizedBox(height: 8),
            TextField(
              key: const Key('emulator-link-field'),
              controller: _link,
              decoration: const InputDecoration(
                labelText: 'メールリンク',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              key: const Key('complete-link-button'),
              onPressed: _busy ? null : _completePasted,
              child: const Text('リンクでサインイン'),
            ),
          ],
          if (shown != null) ...[
            const SizedBox(height: 16),
            Text(shown, key: const Key('auth-message')),
          ],
        ],
      ),
    );
  }

  Future<void> _send() async {
    final email = _email.text.trim();
    if (!looksLikeEmail(email)) {
      setState(() => _message = 'メールアドレスの形式が正しくありません。');
      return;
    }
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await ref.read(authRepositoryProvider).sendSignInLink(email);
      if (!mounted) {
        return;
      }
      final useEmulator = ref.read(appEnvProvider).useEmulator;
      setState(() {
        _message = useEmulator
            ? 'サインイン用のリンクを送信しました。同じ端末で開いてください。'
            : 'サインイン用のリンクを送信しました。受信箱を開き、届いたメールのリンクをこの端末でタップしてください。';
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _message = authErrorMessage(error));
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _completePasted() async {
    final link = _link.text.trim();
    final repository = ref.read(authRepositoryProvider);
    if (!repository.isSignInLink(link)) {
      setState(() => _message = 'メールリンクではありません。');
      return;
    }
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await repository.completeSignIn(link);
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _message = authErrorMessage(error));
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }
}
