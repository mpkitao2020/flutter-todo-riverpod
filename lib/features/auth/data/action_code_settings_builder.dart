import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_todo/core/env/app_env.dart';

/// Hosting のメールリンク。dynamicLinkDomain は使わない。
ActionCodeSettings buildActionCodeSettings(AppEnv env) {
  return ActionCodeSettings(
    url: env.authLinkUrl,
    handleCodeInApp: true,
    androidPackageName: env.applicationId,
    androidInstallApp: true,
    androidMinimumVersion: '24',
    iOSBundleId: env.applicationId,
  );
}
