import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/firebase/firebase_emulator.dart';
import 'package:flutter_todo/features/auth/data/emulator_oob_codes.dart';
import 'package:flutter_todo/main.dart' as app;
import 'package:http/http.dart' as http;
import 'package:integration_test/integration_test.dart';

/// local flavor と、起動済みの Auth / Firestore エミュレータが必要。
///
/// ```bash
/// ./scripts/emulators.sh
/// ./scripts/integration.sh
/// ```
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('メールリンクでサインインし、TODO を追加して完了する', (tester) async {
    await app.main();
    await _until(tester, find.byType(MaterialApp));

    if (find.byKey(const Key('email-field')).evaluate().isNotEmpty) {
      final email = 'flow${DateTime.now().millisecondsSinceEpoch}@example.com';
      await tester.enterText(find.byKey(const Key('email-field')), email);
      await tester.tap(find.byKey(const Key('send-link-button')));
      await _until(tester, find.byKey(const Key('auth-message')));
      final link = await _waitForSignInLink(email);
      await tester.enterText(
        find.byKey(const Key('emulator-link-field')),
        link,
      );
      await tester.tap(find.byKey(const Key('complete-link-button')));
    }

    await _until(tester, find.byKey(const Key('add-todo-button')));
    final title = '統合${DateTime.now().millisecondsSinceEpoch}';
    await tester.tap(find.byKey(const Key('add-todo-button')));
    await _until(tester, find.byKey(const Key('todo-title-field')));
    await tester.enterText(find.byKey(const Key('todo-title-field')), title);
    await tester.tap(find.byKey(const Key('save-todo-button')));
    await _until(tester, find.text(title));

    final tile = find.widgetWithText(ListTile, title);
    await tester.tap(
      find.descendant(of: tile, matching: find.byType(Checkbox)),
    );
    await _until(tester, find.byType(Checkbox));
    expect(
      tester
          .widget<Checkbox>(
            find.descendant(of: tile, matching: find.byType(Checkbox)),
          )
          .value,
      isTrue,
    );

    if (find.byKey(const Key('sign-out-button')).evaluate().isNotEmpty) {
      await tester.tap(find.byKey(const Key('sign-out-button')));
      await _until(tester, find.byKey(const Key('email-field')));
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}

Future<void> _until(WidgetTester tester, Finder finder) async {
  final deadline = DateTime.now().add(const Duration(seconds: 30));
  while (DateTime.now().isBefore(deadline)) {
    await tester.pump(const Duration(milliseconds: 200));
    if (finder.evaluate().isNotEmpty) {
      return;
    }
  }
  fail('$finder が現れませんでした');
}

Future<String> _waitForSignInLink(String email) async {
  final host = FirebaseEmulator.httpHost(defaultTargetPlatform);
  final uri = Uri.parse(
    'http://$host:${FirebaseEmulator.authPort}/emulator/v1/projects/${AppEnv.local.firebaseProjectId}/oobCodes',
  );
  final deadline = DateTime.now().add(const Duration(seconds: 20));
  while (DateTime.now().isBefore(deadline)) {
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final link = emulatorSignInLink(response.body, email);
        if (link != null) {
          return link;
        }
      }
    } on Object {
      // エミュレータの起動直後は接続できないことがある。
    }
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
  fail('エミュレータから $email のメールリンクを取得できませんでした。$uri');
}
