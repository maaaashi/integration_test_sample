import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test_sample/ui/components/provider.dart';

class ArticlePageView extends ConsumerWidget {
  const ArticlePageView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(fetchArticlesProvider);

    return asyncValue.when(
      data: (data) => _ArticlesView(),
      loading: () => CircularProgressIndicator(),
      error: (e, st) => Text("error: $e, $st"),
    );
  }
}

class _ArticlesView extends ConsumerWidget {
  const _ArticlesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(articlesStateProvider);

    return ListView.separated(
      itemBuilder: (context, index) =>
          ListTile(title: Text(state.articles[index].title)),
      separatorBuilder: (context, index) => Divider(),
      itemCount: state.articles.length,
    );
  }
}
