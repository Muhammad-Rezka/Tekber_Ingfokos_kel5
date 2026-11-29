import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/core/format.dart';
import 'package:tekber_pertama/core/validators.dart';
import 'package:tekber_pertama/data/profil_repository.dart';
import 'package:tekber_pertama/models/privasi.dart';
import 'package:tekber_pertama/screens/auth_screen.dart';
import 'package:tekber_pertama/screens/detail_profile_screen.dart';
import 'package:tekber_pertama/screens/main_screen.dart';
import 'package:tekber_pertama/screens/pengaturan_screen.dart';
import 'package:tekber_pertama/screens/riwayat_kos_screen.dart';
import 'package:tekber_pertama/screens/riwayat_pengajuan_screen.dart';

void ukuran(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> bukaProfil(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: MainScreen()));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('nav-Profil')));
  await tester.pumpAndSettle();
}

void main() {
  setUp(ProfilRepository.reset);

  test('format dan validasi profil', () {
    expect(formatTanggalPanjang(DateTime(2005, 8, 19)), '19 Agustus 2005');
    expect(validatePhone(''), isNull);
    expect(validatePhone('0822 1234 5678'), isNull);
    expect(validatePhone('+6282212345678'), isNull);
    expect(validatePhone('12ab'), 'Nomor kontak tidak valid');
  });

  testWidgets('Semua halaman Profil muat di HP kecil', (tester) async {
    ukuran(tester, const Size(320, 568));
    for (final screen in const [
      DetailProfileScreen(),
      RiwayatKosScreen(),
      RiwayatPengajuanScreen(),
      PengaturanScreen(),
    ]) {
      await tester.pumpWidget(MaterialApp(home: screen));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.drag(find.byType(ListView).first, const Offset(0, -3000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
    await bukaProfil(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Profil menampilkan nama dan membuka tiap menu', (tester) async {
    ukuran(tester, const Size(412, 915));
    await bukaProfil(tester);
    expect(find.text('Kelompok 4'), findsOneWidget);
    expect(find.text('kelompok4@gmail.com'), findsOneWidget);

    for (final (menu, halaman) in [
      ('Detail Profile', DetailProfileScreen),
      ('Riwayat Kos', RiwayatKosScreen),
      ('Riwayat Pengajuan', RiwayatPengajuanScreen),
      ('Pengaturan', PengaturanScreen),
    ]) {
      await tester.tap(find.text(menu));
      await tester.pumpAndSettle();
      expect(find.byType(halaman), findsOneWidget);
      await tester.tap(find.byTooltip('Kembali'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Simpan Detail Profile mengubah nama di Profil', (tester) async {
    ukuran(tester, const Size(412, 915));
    await bukaProfil(tester);
    await tester.tap(find.text('Detail Profile'));
    await tester.pumpAndSettle();

    final nama = find.bySemanticsLabel('Nama Lengkap');
    await tester.enterText(
      find.descendant(of: nama, matching: find.byType(EditableText)),
      '',
    );
    await tester.pump();
    expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);

    await tester.enterText(
      find.descendant(of: nama, matching: find.byType(EditableText)),
      'Rezka',
    );
    await tester.tap(find.text('Mahasiswa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Karyawan'));
    await tester.pumpAndSettle();
    expect(find.text('Karyawan'), findsOneWidget);

    // Gulir sampai bawah supaya tombol tidak tertutup navigasi.
    await tester.drag(find.byType(ListView).last, const Offset(0, -2000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.byType(DetailProfileScreen), findsNothing);
    expect(find.text('Rezka'), findsOneWidget);
    expect((await const ProfilRepository().getProfil()).pekerjaan, 'Karyawan');
  });

  testWidgets('Saklar privasi: data wajib terkunci, lainnya bisa diubah', (
    tester,
  ) async {
    ukuran(tester, const Size(412, 915));
    await tester.pumpWidget(const MaterialApp(home: PengaturanScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel(Privasi.informasiUmum.judul).last);
    await tester.tap(find.bySemanticsLabel(Privasi.dataDiri.judul).last);
    await tester.pumpAndSettle();
    final privasi = await const ProfilRepository().getPrivasi();
    expect(privasi[Privasi.informasiUmum], isTrue);
    expect(privasi[Privasi.dataDiri], isFalse);
  });

  testWidgets('Cari Kos di Riwayat Pengajuan membuka tab Search', (
    tester,
  ) async {
    ukuran(tester, const Size(412, 915));
    await bukaProfil(tester);
    await tester.tap(find.text('Riwayat Pengajuan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cari Kos'));
    await tester.pumpAndSettle();
    expect(find.text('Pencarian popular'), findsOneWidget);
  });

  testWidgets('Log Out: Batal tetap di Profil, Log Out ke halaman awal', (
    tester,
  ) async {
    ukuran(tester, const Size(412, 915));
    await bukaProfil(tester);
    await tester.ensureVisible(find.text('Log Out   >'));
    await tester.tap(find.text('Log Out   >'));
    await tester.pumpAndSettle();
    expect(find.text('Keluar dari akun?'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.text('Keluar dari akun?'), findsNothing);

    await tester.tap(find.text('Log Out   >'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log Out'));
    await tester.pumpAndSettle();
    expect(find.byType(AuthScreen), findsOneWidget);
    expect(find.byType(MainScreen), findsNothing);
  });
}
