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
