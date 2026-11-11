import 'package:firebase_core/firebase_core.dart';

/// production flavor。プロジェクトは fluttertodo-mpk-prod。
class FirebaseOptionsProduction {
  const FirebaseOptionsProduction._();

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyBtee9Gk-g8HLfqxMoMEdrAvsnFtgW4cmo',
    appId: '1:616664188168:android:5287b01cf21169556458bd',
    messagingSenderId: '616664188168',
    projectId: 'fluttertodo-mpk-prod',
    storageBucket: 'fluttertodo-mpk-prod.firebasestorage.app',
  );

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyCsAx709IkXsiGTWcpj_rUL4XE0uFQALkA',
    appId: '1:616664188168:ios:008d032c9644d8126458bd',
    messagingSenderId: '616664188168',
    projectId: 'fluttertodo-mpk-prod',
    storageBucket: 'fluttertodo-mpk-prod.firebasestorage.app',
    iosBundleId: 'com.mpkitao.fluttertodo',
  );
}
