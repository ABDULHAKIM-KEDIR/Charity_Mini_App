import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:charityminiapp/app.dart'; 

void main() {
  testWidgets('App loads and renders MaterialApp', (WidgetTester tester) async {
  
    await tester.pumpWidget(const CharityMiniApp());

  
    expect(find.byType(MaterialApp), findsOneWidget);

  });
}