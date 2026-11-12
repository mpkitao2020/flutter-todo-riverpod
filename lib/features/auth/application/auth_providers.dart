import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_todo/core/env/app_env_provider.dart';
import 'package:flutter_todo/features/auth/data/app_link_source.dart';
import 'package:flutter_todo/features/auth/data/firebase_auth_repository.dart';
import 'package:flutter_todo/features/auth/data/pending_email_store.dart';
import 'package:flutter_todo/features/auth/domain/auth_repository.dart';
import 'package:flutter_todo/features/auth/domain/auth_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true, dependencies: [appEnv])
AuthRepository authRepository(Ref ref) {
  return FirebaseAuthRepository(
    auth: FirebaseAuth.instance,
    env: ref.watch(appEnvProvider),
    pendingEmail: SharedPreferencesPendingEmailStore(),
  );
}

/// 失敗した認証状態を、自動再試行で読み込み中のままにしない。
Duration? noProviderRetry(int retryCount, Object error) => null;

@Riverpod(
  keepAlive: true,
  dependencies: [authRepository],
  retry: noProviderRetry,
)
Stream<AuthUser?> authUser(Ref ref) {
  return ref.watch(authRepositoryProvider).watchUser();
}

@Riverpod(keepAlive: true, dependencies: [])
AppLinkSource appLinkSource(Ref ref) => AppLinksAppLinkSource();

/// アプリが開いたリンクでサインインを完了する。
@Riverpod(keepAlive: true, dependencies: [authRepository, appLinkSource])
class EmailLinkHandler extends _$EmailLinkHandler {
  @override
  Future<void> build() async {
    final source = ref.watch(appLinkSourceProvider);
    final subscription = source.uris.listen((uri) {
      complete(uri.toString());
    });
    ref.onDispose(subscription.cancel);
    final initial = await source.initialUri();
    if (initial != null) {
      await complete(initial.toString());
    }
  }

  Future<void> complete(String link) async {
    final repository = ref.read(authRepositoryProvider);
    if (!repository.isSignInLink(link)) {
      return;
    }
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => repository.completeSignIn(link));
  }
}
