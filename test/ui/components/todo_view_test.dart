// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:integration_test_sample/ui/components/provider.dart';

import 'package:integration_test_sample/ui/components/todo_view.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('TodosView', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fetchTodosProvider.overrideWithValue(
            AsyncValue.data(['todo1', 'todo2', 'todo3']),
          ),
        ],
        child: MaterialApp(home: Scaffold(body: const TodosView())),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Todo: todo1'), findsOneWidget);
    expect(find.text('Todo: todo2'), findsOneWidget);
    expect(find.text('Todo: todo3'), findsOneWidget);
  });
}
