import 'package:firebase_core/firebase_core.dart';

/// local flavor。プロジェクトは develop と共有し、実行時はエミュレータへ向ける。
class FirebaseOptionsLocal {
  const FirebaseOptionsLocal._();

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyA-Eq3RL8G5UwcTPjS2urEdseh0iwpy1Y4',
    appId: '1:665979942602:android:a6855bde0c7778072aa633',
    messagingSenderId: '665979942602',
    projectId: 'fluttertodo-mpk-dev',
    storageBucket: 'fluttertodo-mpk-dev.firebasestorage.app',
  );

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyBDaCRCrzSSD-AQuukqy-zcQwJtC2LDjAw',
    appId: '1:665979942602:ios:a02447246e2f605e2aa633',
    messagingSenderId: '665979942602',
    projectId: 'fluttertodo-mpk-dev',
    storageBucket: 'fluttertodo-mpk-dev.firebasestorage.app',
    iosBundleId: 'com.mpkitao.fluttertodo.local',
  );
}
