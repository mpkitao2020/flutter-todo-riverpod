import 'package:firebase_core/firebase_core.dart';

/// staging flavor。Firebase プロジェクトは develop と共有する。
class FirebaseOptionsStaging {
  const FirebaseOptionsStaging._();

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyA-Eq3RL8G5UwcTPjS2urEdseh0iwpy1Y4',
    appId: '1:665979942602:android:5fe29c91879aff122aa633',
    messagingSenderId: '665979942602',
    projectId: 'fluttertodo-mpk-dev',
    storageBucket: 'fluttertodo-mpk-dev.firebasestorage.app',
  );

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyBDaCRCrzSSD-AQuukqy-zcQwJtC2LDjAw',
    appId: '1:665979942602:ios:0769fc8491a2729a2aa633',
    messagingSenderId: '665979942602',
    projectId: 'fluttertodo-mpk-dev',
    storageBucket: 'fluttertodo-mpk-dev.firebasestorage.app',
    iosBundleId: 'com.mpkitao.fluttertodo.stg',
  );
}
