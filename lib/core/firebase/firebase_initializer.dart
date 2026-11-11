import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/firebase/firebase_emulator.dart';
import 'package:flutter_todo/core/firebase/firebase_options.dart';

/// Firebase を初期化する。local だけ Auth と Firestore をエミュレータへ向ける。
Future<void> initializeFirebase(AppEnv env) async {
  await Firebase.initializeApp(
    options: firebaseOptionsFor(env, defaultTargetPlatform),
  );
  if (!env.useEmulator) {
    return;
  }
  await _pointAuthAtEmulator();
  _pointFirestoreAtEmulator();
}

Future<void> _pointAuthAtEmulator() async {
  try {
    await FirebaseAuth.instance.useAuthEmulator(
      FirebaseEmulator.sdkHost,
      FirebaseEmulator.authPort,
    );
  } catch (error) {
    // ホットリスタートで二重に設定すると失敗する。それ以外は起動失敗として上げる。
    if (!error.toString().contains('already')) {
      rethrow;
    }
  }
}

void _pointFirestoreAtEmulator() {
  try {
    FirebaseFirestore.instance.useFirestoreEmulator(
      FirebaseEmulator.sdkHost,
      FirebaseEmulator.firestorePort,
    );
  } catch (error) {
    if (!error.toString().contains('already') &&
        !error.toString().contains('failed-precondition')) {
      rethrow;
    }
  }
}
