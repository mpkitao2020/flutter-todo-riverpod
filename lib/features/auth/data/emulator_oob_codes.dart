import 'dart:convert';

/// Auth エミュレータの oobCodes レスポンスから、対象メールのリンクを取る。
String? emulatorSignInLink(String responseBody, String email) {
  final decoded = jsonDecode(responseBody);
  if (decoded is! Map<String, dynamic>) {
    return null;
  }
  final codes = decoded['oobCodes'];
  if (codes is! List) {
    return null;
  }
  for (final code in codes.reversed) {
    if (code is! Map) {
      continue;
    }
    if (code['email'] == email && code['oobLink'] is String) {
      return code['oobLink'] as String;
    }
  }
  return null;
}
