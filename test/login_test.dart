import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/screens/auth_screen.dart';
import 'package:tekber_pertama/screens/login_screen.dart';
import 'package:tekber_pertama/screens/main_screen.dart';
import 'package:tekber_pertama/screens/sign_up_screen.dart';

void main() {
  testWidgets('Log in muat di HP kecil', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Log in memvalidasi isian dan menghubungkan layar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: AuthScreen()));
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back\nto Ingfokos!'), findsOneWidget);

    final submit = find.widgetWithText(InkWell, 'Log in');
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password minimal 8 karakter'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'kelompok4@gmail.com');
    await tester.enterText(fields.at(1), '12345678');
    await tester.tap(find.byTooltip('Tampilkan password'));
    await tester.tap(find.byKey(const Key('remember-me')));
    await tester.pump();
    expect(find.byTooltip('Sembunyikan password'), findsOneWidget);

    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.byType(MainScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });

  testWidgets('Tautan di bawah Log in membuka Sign Up', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    final create = find.text('Create an account');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();
    expect(find.byType(SignUpScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });
}
