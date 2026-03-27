import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:login_page/main.dart';

void main() {
  // Helper to set screen size for each test
  void setScreenSize(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('LoginPage renders key elements on mobile',
      (WidgetTester tester) async {
    setScreenSize(tester, const Size(375, 812));

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pump();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Log in to your account to continue'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
  });

  testWidgets('LoginPage renders on tablet (centred card)',
      (WidgetTester tester) async {
    setScreenSize(tester, const Size(768, 1024));

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pump();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('LoginPage renders desktop two-panel layout',
      (WidgetTester tester) async {
    setScreenSize(tester, const Size(1440, 900));

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pump();

    // Desktop shows "Welcome Back" in both the branding panel and the form
    expect(find.text('Welcome Back'), findsAtLeast(1));
    expect(find.text('Login'), findsOneWidget);
    // Branding text is only present on desktop
    expect(
      find.text(
          'Sign in to access your account and continue where you left off.'),
      findsOneWidget,
    );
  });

  testWidgets('Form validation shows errors on empty submit',
      (WidgetTester tester) async {
    setScreenSize(tester, const Size(375, 812));

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pump();

    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
  });

  testWidgets('Password visibility toggle works', (WidgetTester tester) async {
    setScreenSize(tester, const Size(375, 812));

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pump();

    // Password is obscured by default — visibility_off icon is shown
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    // Tap the toggle to show the password
    await tester.tap(find.byIcon(Icons.visibility_off));
    await tester.pump();

    expect(find.byIcon(Icons.visibility), findsOneWidget);
  });
}
