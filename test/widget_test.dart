import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/app.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';

void main() {
  testWidgets('選択した環境の表示名を出す', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appEnvProvider.overrideWithValue(AppEnv.staging)],
        child: const TodoApp(),
      ),
    );

    expect(find.text('TODO Stg'), findsOneWidget);
    expect(find.text('環境: staging'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
