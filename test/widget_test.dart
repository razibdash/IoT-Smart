import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:iotsmartrouter/app.dart';
import 'package:iotsmartrouter/widgets/app_logo.dart';

void main() {
  testWidgets(
    'App starts on splash, shows the interstitial ad, then reaches login',
    (WidgetTester tester) async {
      await tester.pumpWidget(const SmartRouterApp());

      expect(find.text('Smart Router Control'), findsOneWidget);

      // Splash delay elapses -> navigates to the interstitial ad screen.
      await tester.pump(const Duration(milliseconds: 900));
      await tester.pump();

      expect(find.text('Advertisement'), findsOneWidget);
      expect(find.byIcon(Icons.close), findsNothing);

      // Ad countdown finishes -> close button becomes available.
      await tester.pump(const Duration(seconds: 5));
      expect(find.byIcon(Icons.close), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(find.byType(AppLogo), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    },
  );
}
