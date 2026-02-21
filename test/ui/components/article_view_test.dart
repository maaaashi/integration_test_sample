import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:integration_test_sample/ui/components/article_view.dart';
import 'package:integration_test_sample/ui/components/provider.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('ArticlesView', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fetchArticlesProvider.overrideWith((ref) async {
            sleep(Duration(seconds: 1));
            return;
          }),
          articlesStateProvider.overrideWithValue(
            ArticlesState(
              articles: [
                (id: '1', title: 'article1', content: 'content1'),
                (id: '2', title: 'article2', content: 'content2'),
                (id: '3', title: 'article3', content: 'content3'),
              ],
            ),
          ),
        ],
        child: MaterialApp(home: Scaffold(body: const ArticlePageView())),
      ),
    );

    // loadingが出ているのを確認し、
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    // loadingが消えて、記事が表示されているのを確認する
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('article1'), findsOneWidget);
    expect(find.text('article2'), findsOneWidget);
    expect(find.text('article3'), findsOneWidget);
  });
}
