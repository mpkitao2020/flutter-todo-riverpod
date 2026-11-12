// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_notification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dueNotificationScheduler)
final dueNotificationSchedulerProvider = DueNotificationSchedulerProvider._();

final class DueNotificationSchedulerProvider
    extends
        $FunctionalProvider<
          DueNotificationScheduler,
          DueNotificationScheduler,
          DueNotificationScheduler
        >
    with $Provider<DueNotificationScheduler> {
  DueNotificationSchedulerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dueNotificationSchedulerProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$dueNotificationSchedulerHash();

  @$internal
  @override
  $ProviderElement<DueNotificationScheduler> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DueNotificationScheduler create(Ref ref) {
    return dueNotificationScheduler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DueNotificationScheduler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DueNotificationScheduler>(value),
    );
  }
}

String _$dueNotificationSchedulerHash() =>
    r'8357b1d6c7860ed5c707be43aec2078491e51b7e';

/// 一覧の変化に合わせて期限の通知を予約し直す。

@ProviderFor(dueNotificationBinder)
final dueNotificationBinderProvider = DueNotificationBinderProvider._();

/// 一覧の変化に合わせて期限の通知を予約し直す。

final class DueNotificationBinderProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// 一覧の変化に合わせて期限の通知を予約し直す。
  DueNotificationBinderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dueNotificationBinderProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[
          todosProvider,
          dueNotificationSchedulerProvider,
          clockProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          DueNotificationBinderProvider.$allTransitiveDependencies0,
          DueNotificationBinderProvider.$allTransitiveDependencies1,
          DueNotificationBinderProvider.$allTransitiveDependencies2,
          DueNotificationBinderProvider.$allTransitiveDependencies3,
          DueNotificationBinderProvider.$allTransitiveDependencies4,
          DueNotificationBinderProvider.$allTransitiveDependencies5,
          DueNotificationBinderProvider.$allTransitiveDependencies6,
        },
      );

  static final $allTransitiveDependencies0 = todosProvider;
  static final $allTransitiveDependencies1 =
      TodosProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 =
      TodosProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies3 =
      TodosProvider.$allTransitiveDependencies2;
  static final $allTransitiveDependencies4 =
      TodosProvider.$allTransitiveDependencies3;
  static final $allTransitiveDependencies5 = dueNotificationSchedulerProvider;
  static final $allTransitiveDependencies6 = clockProvider;

  @override
  String debugGetCreateSourceHash() => _$dueNotificationBinderHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return dueNotificationBinder(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$dueNotificationBinderHash() =>
    r'22dd9353f6fb2cdaa81ce1cc2a20cb6eb503681e';
