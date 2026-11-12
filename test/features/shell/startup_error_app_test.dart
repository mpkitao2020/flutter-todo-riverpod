import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/features/shell/presentation/startup_error_app.dart';

void main() {
  testWidgets('起動失敗の文言を出す', (tester) async {
    await tester.pumpWidget(
      const StartupErrorApp(message: '接続できませんでした', locale: Locale('ja')),
    );
    expect(find.text('起動に失敗しました'), findsOneWidget);
    expect(find.text('接続できませんでした'), findsOneWidget);
    expect(find.text('アプリを閉じて、もう一度開いてください。'), findsOneWidget);
  });
}
