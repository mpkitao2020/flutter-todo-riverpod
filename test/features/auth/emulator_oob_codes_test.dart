import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/features/auth/data/emulator_oob_codes.dart';

void main() {
  test('同じメールの最新リンクを返す', () {
    const body = '''
{
  "oobCodes": [
    {"email": "a@example.com", "oobLink": "http://127.0.0.1/old"},
    {"email": "b@example.com", "oobLink": "http://127.0.0.1/other"},
    {"email": "a@example.com", "oobLink": "http://127.0.0.1/new"}
  ]
}
''';
    expect(emulatorSignInLink(body, 'a@example.com'), 'http://127.0.0.1/new');
    expect(emulatorSignInLink(body, 'missing@example.com'), isNull);
    expect(emulatorSignInLink('{}', 'a@example.com'), isNull);
  });
}
