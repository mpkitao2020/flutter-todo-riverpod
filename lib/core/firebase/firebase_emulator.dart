import 'package:flutter/foundation.dart';

/// Emulator Suite のポート。`firebase.json` と揃える。
abstract final class FirebaseEmulator {
  static const authPort = 9099;
  static const firestorePort = 8080;
  static const uiPort = 4000;

  /// SDK に渡すホスト。Android では SDK が localhost を 10.0.2.2 に読み替える。
  static const sdkHost = 'localhost';

  /// アプリ自身の HTTP からエミュレータを叩くホスト。SDK の読み替えは効かない。
  static String httpHost(TargetPlatform platform) {
    if (platform == TargetPlatform.android) {
      return '10.0.2.2';
    }
    return 'localhost';
  }
}
