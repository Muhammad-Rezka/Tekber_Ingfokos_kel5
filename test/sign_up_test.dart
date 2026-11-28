import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/core/validators.dart';
import 'package:tekber_pertama/screens/auth_screen.dart';
import 'package:tekber_pertama/screens/role_screen.dart';
import 'package:tekber_pertama/screens/sign_up_screen.dart';

void main() {
  test('validator menolak isian yang salah', () {
    expect(validateName('  '), isNotNull);
    expect(validateName('Budi'), isNull);
    expect(validateEmail('budi@'), isNotNull);
    expect(validateEmail(' budi@mail.com '), isNull);
    expect(validatePassword('1234567'), isNotNull);
    expect(validatePassword('12345678'), isNull);
    expect(validateAgreement(false), isNotNull);
    expect(validateAgreement(true), isNull);
  });

  testWidgets('Sign Up dan pilih peran muat di HP kecil', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final screen in const [SignUpScreen(), RoleScreen()]) {
      await tester.pumpWidget(MaterialApp(home: screen));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('Sign Up hanya lanjut jika semua isian benar', (tester) async {
    tester.view.physicalSize = const Size(440, 956);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: AuthScreen()));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    final submit = find.text('Create an account');
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);
    expect(find.byType(RoleScreen), findsNothing);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Budi');
    await tester.enterText(fields.at(1), 'budi@mail.com');
    await tester.enterText(fields.at(2), '12345678');
    await tester.tap(find.byTooltip('Tampilkan password'));
    await tester.pump();
    expect(find.byTooltip('Sembunyikan password'), findsOneWidget);

    // Belum menyetujui Terms of Service.
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.byType(RoleScreen), findsNothing);

    await tester.tap(find.byKey(const Key('terms-checkbox')));
    await tester.pump();
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.byType(RoleScreen), findsOneWidget);
  });
}
