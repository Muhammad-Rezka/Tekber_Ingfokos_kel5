import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tekber_pertama/screens/auth_screen.dart';
import 'package:tekber_pertama/screens/detail_kos_screen.dart';
import 'package:tekber_pertama/screens/detail_profile_screen.dart';
import 'package:tekber_pertama/screens/login_screen.dart';
import 'package:tekber_pertama/screens/main_screen.dart';
import 'package:tekber_pertama/screens/pengaturan_screen.dart';
import 'package:tekber_pertama/screens/role_screen.dart';
import 'package:tekber_pertama/screens/sign_up_screen.dart';
import 'package:tekber_pertama/screens/splash_screen.dart';
import 'package:tekber_pertama/screens/welcome_screen.dart';

import 'support/supabase_palsu.dart';

Future<void> buka(WidgetTester tester, Widget layar) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(home: layar));
  await tester.pumpAndSettle();
}

Future<void> ketuk(WidgetTester tester, Finder sasaran) async {
  await tester.ensureVisible(sasaran);
  await tester.pumpAndSettle();
  await tester.tap(sasaran);
  await tester.pumpAndSettle();
}

Future<void> isiLogin(WidgetTester tester) async {
  await buka(tester, const LoginScreen());
  final kolom = find.byType(TextFormField);
  await tester.enterText(kolom.at(0), 'budi@mail.com');
  await tester.enterText(kolom.at(1), '12345678');
  await ketuk(tester, find.widgetWithText(InkWell, 'Log in'));
}

Future<void> isiSignUp(WidgetTester tester) async {
  await buka(tester, const SignUpScreen());
  final kolom = find.byType(TextFormField);
  await tester.enterText(kolom.at(0), ' Budi Santoso ');
  await tester.enterText(kolom.at(1), 'budi@mail.com');
  await tester.enterText(kolom.at(2), '12345678');
  await ketuk(tester, find.byKey(const Key('terms-checkbox')));
  await ketuk(tester, find.text('Create an account'));
}

void main() {
  testWidgets('Log in ditolak menampilkan pesan dan tetap di Log in', (
    tester,
  ) async {
    server.galatAuth = 'invalid_credentials';
    await isiLogin(tester);
    expect(find.text('Email atau password salah'), findsOneWidget);
    expect(find.byType(MainScreen), findsNothing);
    // Tombol bisa dipakai lagi.
    server.galatAuth = null;
    await ketuk(tester, find.widgetWithText(InkWell, 'Log in'));
    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('Sign Up mengirim nama lalu ke pilih peran', (tester) async {
    await isiSignUp(tester);
    expect(find.byType(RoleScreen), findsOneWidget);
    final kirim = server.permintaan.firstWhere(
      (r) => r.url.path == '/auth/v1/signup',
    );
    expect((jsonDecode(kirim.body) as Map)['data'], {
      'nama_lengkap': 'Budi Santoso',
    });
  });

  testWidgets('Sign Up dengan konfirmasi email kembali ke Log in', (
    tester,
  ) async {
    server.perluKonfirmasi = true;
    await tester.runAsync(Supabase.instance.client.auth.signOut);
    await isiSignUp(tester);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.textContaining('Cek email'), findsOneWidget);
  });

  testWidgets('Sign Up memberi tahu email sudah terdaftar', (tester) async {
    server.emailSudahAda = true;
    await isiSignUp(tester);
    expect(find.text('Email sudah terdaftar'), findsOneWidget);
    expect(find.byType(RoleScreen), findsNothing);
  });

  for (final masuk in [true, false]) {
    testWidgets('Splash membuka layar sesuai sesi (masuk: $masuk)', (
      tester,
    ) async {
      if (!masuk) await tester.runAsync(Supabase.instance.client.auth.signOut);
      await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.byType(MainScreen), masuk ? findsOneWidget : findsNothing);
      expect(find.byType(WelcomeScreen), masuk ? findsNothing : findsOneWidget);
    });
  }

  testWidgets('Beranda gagal memuat bisa dicoba lagi', (tester) async {
    server.rusak = true;
    await buka(tester, const MainScreen());
    expect(find.text('Gagal memuat. Coba lagi'), findsWidgets);
    server.rusak = false;
    await ketuk(tester, find.text('Gagal memuat. Coba lagi').first);
    expect(find.text('Kost Omah Bunda Baitussalam A'), findsOneWidget);
  });

  testWidgets('Log Out tetap bisa saat profil gagal dimuat', (tester) async {
    server.profil = null;
    await buka(tester, const MainScreen());
    await ketuk(tester, find.byKey(const Key('nav-Profil')));
    await ketuk(tester, find.text('Log Out'));
    await ketuk(tester, find.text('Log Out').last);
    expect(find.byType(AuthScreen), findsOneWidget);
    expect(Supabase.instance.client.auth.currentSession, isNull);
  });

  testWidgets('Kos tanpa foto tetap tampil', (tester) async {
    server.kos = [
      {...server.kos.first, 'foto': <String>[]},
    ];
    await buka(tester, const MainScreen());
    expect(find.byIcon(Icons.image_not_supported_outlined), findsOneWidget);
    await ketuk(tester, find.text('Kost Omah Bunda Baitussalam A'));
    expect(find.byType(DetailKosScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Detail Profile menyimpan kolom yang benar', (tester) async {
    server.profil!['nama_kampus'] = null;
    await buka(tester, const DetailProfileScreen());
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();
    await ketuk(tester, find.text('Simpan'));
    final kirim = server.permintaan.singleWhere((r) => r.method == 'PATCH');
    expect(kirim.url.queryParameters['id'], startsWith('eq.'));
    expect(jsonDecode(kirim.body), {
      'nama_lengkap': 'Kelompok 4',
      'jenis_kelamin': 'Perempuan',
      'tanggal_lahir': '2005-08-19',
      'pekerjaan': 'Mahasiswa',
      'nama_kampus': null,
      'status': 'Belum Kawin',
      'kontak_darurat': '082212345678',
    });
  });

  testWidgets('Detail Profile gagal simpan tetap terbuka', (tester) async {
    await buka(tester, const DetailProfileScreen());
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();
    server.rusak = true;
    await ketuk(tester, find.text('Simpan'));
    expect(find.text('Profil gagal disimpan. Coba lagi.'), findsOneWidget);
    expect(find.text('Simpan'), findsOneWidget);
  });

  testWidgets('Simpan setelah sesi habis menampilkan pesan', (tester) async {
    await buka(tester, const DetailProfileScreen());
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();
    await tester.runAsync(Supabase.instance.client.auth.signOut);
    await ketuk(tester, find.text('Simpan'));
    expect(find.text('Profil gagal disimpan. Coba lagi.'), findsOneWidget);
  });

  testWidgets('Saklar privasi kembali jika gagal disimpan', (tester) async {
    server.profil!['tampil_aktivitas'] = false;
    await buka(tester, const PengaturanScreen());
    server.rusak = true;
    await ketuk(tester, find.bySemanticsLabel('Informasi Data Diri').last);
    expect(find.text('Pengaturan gagal disimpan. Coba lagi.'), findsOneWidget);
    expect(server.permintaan.last.method, 'PATCH');
    expect(server.profil!['tampil_data_diri'], isTrue);
  });
}
