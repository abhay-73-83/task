import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:task/Screen/Home/home_main.dart';
import 'package:task/main.dart';

void main() {
  testWidgets('Login screen and master tabs render', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.binding.setSurfaceSize(const Size(412, 917));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome To,'), findsOneWidget);
    expect(find.text('METABILL'), findsOneWidget);

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Organization Code'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    await tester.pumpWidget(const MyAppHomeTest());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Item'), findsOneWidget);
    expect(find.text('Party'), findsOneWidget);

    await tester.tap(find.text('Category'));
    await tester.pumpAndSettle();
    expect(find.text('Category Master'), findsOneWidget);

    await tester.tap(find.text('Item'));
    await tester.pumpAndSettle();
    expect(find.text('OPPO A17 PRO'), findsWidgets);

    await tester.tap(find.text('Party'));
    await tester.pumpAndSettle();
    expect(find.text('MULTIPLE SHIPPING PARTY'), findsWidgets);
  });
}

class MyAppHomeTest extends StatelessWidget {
  const MyAppHomeTest({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeMain(),
    );
  }
}
