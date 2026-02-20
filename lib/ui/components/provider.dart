import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@riverpod
Future<List<String>> fetchTodos(Ref ref) async {
  return Future.delayed(
    Duration(seconds: 1),
    () => ['todo1', 'todo2', 'todo3'],
  );
}

@riverpod
Future<void> fetchArticles(Ref ref) async {
  throw UnimplementedError();
}

typedef Article = ({String id, String title, String content});

class ArticlesState {
  final List<Article> articles;

  const ArticlesState({required this.articles});

  factory ArticlesState.empty() => ArticlesState(articles: []);
}

@riverpod
class ArticlesStateNotifier extends _$ArticlesStateNotifier {
  @override
  ArticlesState build() => ArticlesState.empty();

  void set(ArticlesState newState) => state = newState;
}
