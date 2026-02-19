import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@riverpod
Future<List<String>> fetchTodos(Ref ref) async {
  return Future.delayed(
    Duration(seconds: 1),
    () => ['todo1', 'todo2', 'todo3'],
  );
}
