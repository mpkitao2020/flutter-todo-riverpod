import 'package:firebase_core/firebase_core.dart';

/// develop flavor。クラウドの fluttertodo-mpk-dev に接続する。
class FirebaseOptionsDevelop {
  const FirebaseOptionsDevelop._();

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyA-Eq3RL8G5UwcTPjS2urEdseh0iwpy1Y4',
    appId: '1:665979942602:android:bcfe7074a5d1bf362aa633',
    messagingSenderId: '665979942602',
    projectId: 'fluttertodo-mpk-dev',
    storageBucket: 'fluttertodo-mpk-dev.firebasestorage.app',
  );

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyBDaCRCrzSSD-AQuukqy-zcQwJtC2LDjAw',
    appId: '1:665979942602:ios:ace989251e0aa03f2aa633',
    messagingSenderId: '665979942602',
    projectId: 'fluttertodo-mpk-dev',
    storageBucket: 'fluttertodo-mpk-dev.firebasestorage.app',
    iosBundleId: 'com.mpkitao.fluttertodo.dev',
  );
}
