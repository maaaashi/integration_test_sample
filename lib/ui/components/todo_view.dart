import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test_sample/ui/components/provider.dart';

class TodosView extends ConsumerWidget {
  const TodosView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(fetchTodosProvider);

    return asyncValue.when(
      data: (data) => ListView.separated(
        itemBuilder: (context, index) {
          return TodoView(title: data[index]);
        },
        separatorBuilder: (context, index) => Divider(),
        itemCount: data.length,
      ),
      loading: () => CircularProgressIndicator(),
      error: (e, st) => Text("error: $e, $st"),
    );
  }
}

class TodoView extends StatelessWidget {
  final String title;

  const TodoView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text('Todo: $title'));
  }
}
