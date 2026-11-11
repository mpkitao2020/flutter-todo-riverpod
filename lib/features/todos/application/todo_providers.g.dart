// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(todoRepository)
final todoRepositoryProvider = TodoRepositoryProvider._();

final class TodoRepositoryProvider
    extends $FunctionalProvider<TodoRepository, TodoRepository, TodoRepository>
    with $Provider<TodoRepository> {
  TodoRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoRepositoryProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$todoRepositoryHash();

  @$internal
  @override
  $ProviderElement<TodoRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TodoRepository create(Ref ref) {
    return todoRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodoRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodoRepository>(value),
    );
  }
}

String _$todoRepositoryHash() => r'3d76afe67209110b653f824c931574ed67943992';

@ProviderFor(todos)
final todosProvider = TodosProvider._();

final class TodosProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Todo>>,
          List<Todo>,
          Stream<List<Todo>>
        >
    with $FutureModifier<List<Todo>>, $StreamProvider<List<Todo>> {
  TodosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todosProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[
          authUserProvider,
          todoRepositoryProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          TodosProvider.$allTransitiveDependencies0,
          TodosProvider.$allTransitiveDependencies1,
          TodosProvider.$allTransitiveDependencies2,
          TodosProvider.$allTransitiveDependencies3,
        },
      );

  static final $allTransitiveDependencies0 = authUserProvider;
  static final $allTransitiveDependencies1 =
      AuthUserProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 =
      AuthUserProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies3 = todoRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$todosHash();

  @$internal
  @override
  $StreamProviderElement<List<Todo>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Todo>> create(Ref ref) {
    return todos(ref);
  }
}

String _$todosHash() => r'db57acd87ac36ef65224295831ddabe070538531';

@ProviderFor(TodoListFilter)
final todoListFilterProvider = TodoListFilterProvider._();

final class TodoListFilterProvider
    extends $NotifierProvider<TodoListFilter, TodoFilter> {
  TodoListFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoListFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoListFilterHash();

  @$internal
  @override
  TodoListFilter create() => TodoListFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodoFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodoFilter>(value),
    );
  }
}

String _$todoListFilterHash() => r'13aa651697d3997d0fd23f9abc71dc4d9795d0da';

abstract class _$TodoListFilter extends $Notifier<TodoFilter> {
  TodoFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TodoFilter, TodoFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TodoFilter, TodoFilter>,
              TodoFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(TodoListSort)
final todoListSortProvider = TodoListSortProvider._();

final class TodoListSortProvider
    extends $NotifierProvider<TodoListSort, TodoSort> {
  TodoListSortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoListSortProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoListSortHash();

  @$internal
  @override
  TodoListSort create() => TodoListSort();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodoSort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodoSort>(value),
    );
  }
}

String _$todoListSortHash() => r'f525430c42ce5265d0e6e835ef6ae978e194baf7';

abstract class _$TodoListSort extends $Notifier<TodoSort> {
  TodoSort build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TodoSort, TodoSort>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TodoSort, TodoSort>,
              TodoSort,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
