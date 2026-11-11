// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_env_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 起動中の環境。
///
/// テストと `main` から override できるよう、スコープ対象として宣言する。

@ProviderFor(appEnv)
final appEnvProvider = AppEnvProvider._();

/// 起動中の環境。
///
/// テストと `main` から override できるよう、スコープ対象として宣言する。

final class AppEnvProvider extends $FunctionalProvider<AppEnv, AppEnv, AppEnv>
    with $Provider<AppEnv> {
  /// 起動中の環境。
  ///
  /// テストと `main` から override できるよう、スコープ対象として宣言する。
  AppEnvProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appEnvProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$appEnvHash();

  @$internal
  @override
  $ProviderElement<AppEnv> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppEnv create(Ref ref) {
    return appEnv(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppEnv value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppEnv>(value),
    );
  }
}

String _$appEnvHash() => r'6d8b04a5dbcdb535805fd1436023e982b5967b8c';
