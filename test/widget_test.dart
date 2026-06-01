import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hardware_shop/main.dart';

void main() {
  testWidgets('Hardware Shop app loads and displays home screen',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HardwareShopApp());

    // Verify that the app title is displayed
    expect(find.text('Hardware Shop'), findsWidgets);

    // Verify that the FloatingActionButton exists
    expect(find.byIcon(Icons.add), findsWidgets);

    // Verify that tabs are displayed
    expect(find.text('All Products'), findsOneWidget);
    expect(find.text('Red Zone'), findsOneWidget);
  });

  testWidgets('Can add a new product', (WidgetTester tester) async {
    await tester.pumpWidget(const HardwareShopApp());

    // Wait for initial load
    await tester.pumpAndSettle();

    // Tap the add button
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Verify the form is shown
    expect(find.text('Add Product'), findsWidgets);
  });
}
