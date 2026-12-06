import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/core/format.dart';
import 'package:tekber_pertama/data/kos_repository.dart';
import 'package:tekber_pertama/screens/detail_kos_screen.dart';
import 'package:tekber_pertama/screens/main_screen.dart';

import 'support/supabase_palsu.dart';

void ukuran(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  test('format dan repository', () async {
    expect(formatRupiah(975000), 'Rp975.000');
    expect(formatRupiah(4000000), 'Rp4.000.000');
    expect(formatTanggal(DateTime(2025, 7, 3)), '03/07/2025');
    const repo = KosRepository();
    expect((await repo.getById('cozy-raden-saleh'))?.hargaBulanan, 4000000);
    expect(await repo.getById('tidak-ada'), isNull);
  });

  testWidgets('Home dan Detail muat di HP kecil', (tester) async {
    ukuran(tester, const Size(320, 568));
    for (final screen in const [
      MainScreen(),
      DetailKosScreen(kosId: 'cozy-raden-saleh'),
    ]) {
      await tester.pumpWidget(MaterialApp(home: screen));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // Gulir sampai bawah supaya seluruh isi ikut disusun.
      await tester.drag(find.byType(ListView).first, const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('Navigasi bawah membuka Search dan Profil', (tester) async {
    ukuran(tester, const Size(412, 915));
    await tester.pumpWidget(const MaterialApp(home: MainScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Pencarian popular'), findsOneWidget);
    await tester.tap(find.byKey(const Key('nav-Profil')));
    await tester.pumpAndSettle();
    expect(find.text('Detail Profile'), findsOneWidget);
  });

  testWidgets('Kartu membuka detail; Sewa Kamar aktif jika lengkap', (
    tester,
  ) async {
    ukuran(tester, const Size(412, 915));
    await tester.pumpWidget(const MaterialApp(home: MainScreen()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Kost Omah Bunda Baitussalam A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kost Omah Bunda Baitussalam A'));
    await tester.pumpAndSettle();
    expect(find.byType(DetailKosScreen), findsOneWidget);

    final sewa = find.widgetWithText(FilledButton, 'Sewa Kamar');
    bool aktif() => tester.widget<FilledButton>(sewa).onPressed != null;
    await tester.ensureVisible(sewa);
    await tester.pumpAndSettle();
    expect(aktif(), isFalse);

    await tester.tap(find.byKey(const Key('kolom-tanggal')));
    await tester.pumpAndSettle();
    final hariIni = DateTime.now();
    await tester.tap(find.byKey(Key('tanggal-${hariIni.day}')));
    await tester.pump();
    await tester.tap(find.text('Konfirmasi'));
    await tester.pumpAndSettle();
    expect(find.text(formatTanggal(hariIni)), findsOneWidget);
    expect(aktif(), isFalse);

    await tester.tap(find.byKey(const Key('kolom-durasi')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('3 Bulan'));
    await tester.pumpAndSettle();
    expect(find.text('3 Bulan'), findsOneWidget);
    expect(aktif(), isTrue);

    await tester.tap(sewa);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.textContaining('Pengajuan terkirim'), findsOneWidget);
    final pengajuan = server.tabel['pengajuan_sewa']!.single;
    expect(pengajuan['kos_id'], 'omah-bunda');
    expect(pengajuan['durasi_bulan'], 3);
    expect(aktif(), isFalse);
    // Tunggu SnackBar hilang supaya tidak menutupi navigasi bawah.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('nav-Profil')));
    await tester.pumpAndSettle();
    expect(find.text('Detail Profile'), findsOneWidget);
  });
}
