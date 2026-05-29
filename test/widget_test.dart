import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';

void main() {
  testWidgets('App sequence test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NzassaApp());

    // Verify that our app starts with the Splash Screen
    expect(find.text('N\'ZASSA 68'), findsWidgets);
  });
}
