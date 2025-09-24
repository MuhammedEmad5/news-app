// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:news_app/main.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/features/news/presentation/controller/wishlist_provider.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    await tester.runAsync(() async {
      await Hive.initFlutter();
      final box = await Hive.openBox(WishlistProvider.boxName);
      addTearDown(() async {
        await box.clear();
        await box.close();
      });

      await tester.pumpWidget(MyApp(wishlistBox: box));
      await tester.pump();
    });

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
