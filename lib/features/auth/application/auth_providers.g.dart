// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[appEnvProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          AuthRepositoryProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = appEnvProvider;

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'da13dfcbfa00fc6f6e0d5e5124f486bfbc7ba508';

@ProviderFor(authUser)
final authUserProvider = AuthUserProvider._();

final class AuthUserProvider
    extends
        $FunctionalProvider<AsyncValue<AuthUser?>, AuthUser?, Stream<AuthUser?>>
    with $FutureModifier<AuthUser?>, $StreamProvider<AuthUser?> {
  AuthUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: noProviderRetry,
        name: r'authUserProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[authRepositoryProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          AuthUserProvider.$allTransitiveDependencies0,
          AuthUserProvider.$allTransitiveDependencies1,
        ],
      );

  static final $allTransitiveDependencies0 = authRepositoryProvider;
  static final $allTransitiveDependencies1 =
      AuthRepositoryProvider.$allTransitiveDependencies0;

  @override
  String debugGetCreateSourceHash() => _$authUserHash();

  @$internal
  @override
  $StreamProviderElement<AuthUser?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<AuthUser?> create(Ref ref) {
    return authUser(ref);
  }
}

String _$authUserHash() => r'cc38d35bebd2c8ce68bb9785cc083a66767bbbf9';

@ProviderFor(appLinkSource)
final appLinkSourceProvider = AppLinkSourceProvider._();

final class AppLinkSourceProvider
    extends $FunctionalProvider<AppLinkSource, AppLinkSource, AppLinkSource>
    with $Provider<AppLinkSource> {
  AppLinkSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLinkSourceProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$appLinkSourceHash();

  @$internal
  @override
  $ProviderElement<AppLinkSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppLinkSource create(Ref ref) {
    return appLinkSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLinkSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLinkSource>(value),
    );
  }
}

String _$appLinkSourceHash() => r'62056f9539f478ea3916f8c3138980e739b4ebbb';

/// アプリが開いたリンクでサインインを完了する。

@ProviderFor(EmailLinkHandler)
final emailLinkHandlerProvider = EmailLinkHandlerProvider._();

/// アプリが開いたリンクでサインインを完了する。
final class EmailLinkHandlerProvider
    extends $AsyncNotifierProvider<EmailLinkHandler, void> {
  /// アプリが開いたリンクでサインインを完了する。
  EmailLinkHandlerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'emailLinkHandlerProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[
          authRepositoryProvider,
          appLinkSourceProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>[
          EmailLinkHandlerProvider.$allTransitiveDependencies0,
          EmailLinkHandlerProvider.$allTransitiveDependencies1,
          EmailLinkHandlerProvider.$allTransitiveDependencies2,
        ],
      );

  static final $allTransitiveDependencies0 = authRepositoryProvider;
  static final $allTransitiveDependencies1 =
      AuthRepositoryProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 = appLinkSourceProvider;

  @override
  String debugGetCreateSourceHash() => _$emailLinkHandlerHash();

  @$internal
  @override
  EmailLinkHandler create() => EmailLinkHandler();
}

String _$emailLinkHandlerHash() => r'31ed83ff08ef8a1c6bd49a9244c94ad9625ee1db';

/// アプリが開いたリンクでサインインを完了する。

abstract class _$EmailLinkHandler extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
