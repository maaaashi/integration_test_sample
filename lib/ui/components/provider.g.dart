// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(fetchTodos)
final fetchTodosProvider = FetchTodosProvider._();

final class FetchTodosProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  FetchTodosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchTodosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchTodosHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return fetchTodos(ref);
  }
}

String _$fetchTodosHash() => r'6d06ac1de2979e2b121eac3e34f337a16e30dfff';

@ProviderFor(fetchArticles)
final fetchArticlesProvider = FetchArticlesProvider._();

final class FetchArticlesProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  FetchArticlesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchArticlesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchArticlesHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return fetchArticles(ref);
  }
}

String _$fetchArticlesHash() => r'2a52301c2a07c91cea118e077f38a5d10f1d8508';

@ProviderFor(ArticlesStateNotifier)
final articlesStateProvider = ArticlesStateNotifierProvider._();

final class ArticlesStateNotifierProvider
    extends $NotifierProvider<ArticlesStateNotifier, ArticlesState> {
  ArticlesStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'articlesStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$articlesStateNotifierHash();

  @$internal
  @override
  ArticlesStateNotifier create() => ArticlesStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ArticlesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ArticlesState>(value),
    );
  }
}

String _$articlesStateNotifierHash() =>
    r'3cf9825f14624c271547b60a0648f58fd8de19e3';

abstract class _$ArticlesStateNotifier extends $Notifier<ArticlesState> {
  ArticlesState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ArticlesState, ArticlesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ArticlesState, ArticlesState>,
              ArticlesState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
