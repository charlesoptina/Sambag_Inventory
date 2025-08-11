import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:food_inventory/main.dart';

void main() {
  testWidgets('App starts and displays InventoryScreen', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.byType(InventoryScreen), findsOneWidget);
  });

  testWidgets('Add Item button is present', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('Add New Item'), findsOneWidget);
  });

  // Additional tests can be added here to test other widgets and functionalities
}