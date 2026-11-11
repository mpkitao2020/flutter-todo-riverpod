import 'package:shared_preferences/shared_preferences.dart';

/// メールリンクを開くまで、送信先のアドレスを端末に残す。
abstract class PendingEmailStore {
  Future<void> save(String email);

  Future<String?> read();

  Future<void> clear();
}

class SharedPreferencesPendingEmailStore implements PendingEmailStore {
  static const storageKey = 'pending_sign_in_email';

  @override
  Future<void> save(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(storageKey, email);
  }

  @override
  Future<String?> read() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(storageKey);
  }

  @override
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(storageKey);
  }
}
