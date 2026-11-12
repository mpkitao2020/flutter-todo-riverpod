import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/application/auth_providers.dart';
import 'package:flutter_todo/features/auth/domain/auth_error_message.dart';
import 'package:flutter_todo/features/auth/domain/email_address.dart';
import 'package:flutter_todo/l10n/app_localizations.dart';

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
        ? authErrorMessage(linkState.error!, l10n: AppLocalizations.of(context))
        : null;
    final shown = _message ?? linkError;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(env.appName)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(l10n.signInLead, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          if (!env.useEmulator) ...[
            Text(l10n.emailLinkHelp, key: const Key('email-link-help')),
            const SizedBox(height: 16),
          ],
          TextField(
            key: const Key('email-field'),
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(
              labelText: l10n.emailLabel,
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _send(),
          ),
          const SizedBox(height: 12),
          FilledButton(
            key: const Key('send-link-button'),
            onPressed: _busy ? null : _send,
            child: Text(_busy ? l10n.sending : l10n.sendLink),
          ),
          if (env.useEmulator) ...[
            const SizedBox(height: 24),
            Text(l10n.emulatorLinkHelp, key: const Key('emulator-link-help')),
            const SizedBox(height: 8),
            TextField(
              key: const Key('emulator-link-field'),
              controller: _link,
              decoration: InputDecoration(
                labelText: l10n.emailLinkLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              key: const Key('complete-link-button'),
              onPressed: _busy ? null : _completePasted,
              child: Text(l10n.completeLink),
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
      setState(() => _message = AppLocalizations.of(context).invalidEmail);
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
      final l10n = AppLocalizations.of(context);
      setState(() {
        _message = useEmulator ? l10n.linkSentEmulator : l10n.linkSentDevice;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(
        () => _message = authErrorMessage(
          error,
          l10n: AppLocalizations.of(context),
        ),
      );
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
      setState(() => _message = AppLocalizations.of(context).notEmailLink);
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
      setState(
        () => _message = authErrorMessage(
          error,
          l10n: AppLocalizations.of(context),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }
}
