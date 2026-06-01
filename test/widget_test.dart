import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(CricketScoringApp());

    // Verify that the app title is present
    expect(find.text('Cricket Scoring App'), findsOneWidget);
    
    // Verify that New Match button exists
    expect(find.text('New Match'), findsOneWidget);
  });
}