import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_app9/main.dart';

void main() {
  testWidgets('Bottom bar switches between Home, About and Contact',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Starts on Home.
    expect(find.text('Home Page'), findsWidgets);
    expect(find.byType(Image), findsOneWidget);

    // Go to About.
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('About Page'), findsOneWidget);

    // Go to Contact.
    await tester.tap(find.text('Contact').last);
    await tester.pumpAndSettle();
    expect(find.text('Contact Page'), findsOneWidget);

    // Back to Home.
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Home Page'), findsWidgets);
  });
}
