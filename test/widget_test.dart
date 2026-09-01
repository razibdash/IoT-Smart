import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:iotsmartrouter/app.dart';
import 'package:iotsmartrouter/widgets/app_logo.dart';

void main() {
  testWidgets('App starts on splash screen and navigates to login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SmartRouterApp());

    expect(find.text('Smart Router Control'), findsOneWidget);

    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.byType(AppLogo), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
  });
}
