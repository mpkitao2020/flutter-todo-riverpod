import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_todo/l10n/app_localizations.dart';

/// Firebase の初期化に失敗したときに出す画面。
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({required this.message, this.locale, super.key});

  final String message;

  /// テストが言語を固定するときに使う。通常は端末の言語に従う。
  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.startupFailed,
                      key: const Key('startup-error-title'),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text(message, key: const Key('startup-error-message')),
                    const SizedBox(height: 12),
                    Text(
                      l10n.startupHint,
                      key: const Key('startup-error-hint'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
