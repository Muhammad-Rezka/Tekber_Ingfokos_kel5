import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/data/kos_repository.dart';
import 'package:tekber_pertama/data/matchmaking_repository.dart';
import 'package:tekber_pertama/models/kos.dart';
import 'package:tekber_pertama/models/preferensi_matchmaking.dart';
import 'package:tekber_pertama/screens/detail_kos_screen.dart';
import 'package:tekber_pertama/screens/hasil_matchmaking_screen.dart';
import 'package:tekber_pertama/screens/main_screen.dart';
import 'package:tekber_pertama/screens/matchmaking_screen.dart';

import 'support/supabase_palsu.dart';

void main() {
  const repo = MatchmakingRepository();
  const preferensi = PreferensiMatchmaking(
    gender: JenisKos.putri,
    lokasi: {'Akses Transportasi Umum'},
    fasilitasPribadi: {'Kamar Mandi Dalam', 'TV'},
    // Belum ikut skor karena belum ada datanya.
    fasilitasBersama: {'Dapur'},
    tipeKamar: TipeKamar.private,
    kepribadian: Kepribadian.introvert,
  );

  test('skor menghitung gender, lokasi, dan fasilitas pribadi', () async {
    final kos = {for (final k in await const KosRepository().cari('')) k.id: k};
    // Campur cocok untuk semua; halte termasuk transportasi umum.
    expect(preferensi.rincian(kos['paus-residence']!), {
      'Kos Putri': true,
      'Akses Transportasi Umum': true,
      'Kamar Mandi Dalam': true,
      'TV': false,
    });
    expect(preferensi.skor(kos['lukman-syariah']!), 0);
    expect(preferensi.skor(kos['cozy-raden-saleh']!), 3);
    // Meja & Kursi harus ada keduanya.
    const meja = PreferensiMatchmaking(fasilitasPribadi: {'Meja & Kursi'});
    expect(meja.skor(kos['cozy-raden-saleh']!), 1);
    expect(meja.skor(kos['omah-bunda']!), 0);
    expect(const PreferensiMatchmaking().skor(kos['omah-bunda']!), 0);
  });

  test('rekomendasi urut dari skor tertinggi, skor 0 paling akhir', () async {
    final hasil = await repo.rekomendasi(preferensi);
    expect(hasil.map((k) => k.id), [
      'paus-residence',
      'cozy-raden-saleh',
      'omah-bunda',
      'east-37',
      'parami-suites',
      'abel-kalideres',
      'rumah-adel',
      'lukman-syariah',
    ]);
  });

  for (final ukuran in const [Size(320, 568), Size(440, 956)]) {
    testWidgets('alur Matchmaking di layar ${ukuran.width.toInt()}', (
      tester,
    ) async {
      tester.view.physicalSize = ukuran;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MaterialApp(home: MainScreen()));
      await tester.pumpAndSettle();

      Future<void> ketuk(Finder f) async {
        await tester.ensureVisible(f);
        await tester.pumpAndSettle();
        await tester.tap(f);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      // Home -> banner -> langkah 1.
      await ketuk(find.byKey(const Key('banner-matchmaking')));
      expect(find.byType(MatchmakingScreen), findsOneWidget);
      expect(find.text('Preferensi Gender'), findsOneWidget);
      await ketuk(find.text('Putri'));
      await ketuk(find.text('Akses Transportasi Umum'));
      await ketuk(find.text('Kamar Mandi Dalam'));
      await ketuk(find.text('TV'));
      await ketuk(find.text('Private Room'));
      await tester.drag(find.byType(ListView).last, const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Langkah 2.
      await ketuk(find.text('Lanjut'));
      expect(find.text('Jam tidur'), findsOneWidget);
      await ketuk(find.text('21.00 - 00.00'));
      await ketuk(find.text('Introvert'));
      await ketuk(find.text('Belajar'));

      // Hasil: kos paling cocok tampil lebih dulu.
      await ketuk(find.text('Lanjut'));
      expect(find.byType(HasilMatchmakingScreen), findsOneWidget);
      expect(find.text('Kost Paus Residence Tipe A'), findsOneWidget);
      expect(find.text('Plus'), findsOneWidget);
      expect(find.text('Minus'), findsOneWidget);

      await ketuk(find.byTooltip('Suka'));
      expect(
        find.text('Kost Cozy Coliving Raden Saleh Deluxe Window'),
        findsOneWidget,
      );
      await ketuk(find.byTooltip('Simpan'));
      expect(find.text('Simpan kos belum tersedia'), findsOneWidget);
      expect(find.text('Kost Omah Bunda Baitussalam A'), findsOneWidget);
      // Tunggu SnackBar hilang supaya tidak menutupi tombol di HP kecil.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      for (var i = 0; i < 6; i++) {
        await ketuk(find.byTooltip('Tidak suka'));
      }
      expect(find.text('Semua rekomendasi sudah kamu lihat.'), findsOneWidget);

      // Kembali ke Home menutup seluruh alur Matchmaking.
      await ketuk(find.text('Kembali ke Home'));
      expect(find.byType(MatchmakingScreen), findsNothing);
      expect(find.byKey(const Key('banner-matchmaking')), findsOneWidget);
    });
  }

  testWidgets('kartu membuka detail; gagal muat bisa dicoba lagi', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    server.rusak = true;
    await tester.pumpWidget(
      const MaterialApp(home: HasilMatchmakingScreen(preferensi: preferensi)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Gagal memuat. Coba lagi'), findsOneWidget);

    server.rusak = false;
    await tester.tap(find.text('Gagal memuat. Coba lagi'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('kartu-matchmaking')));
    await tester.pumpAndSettle();
    expect(find.byType(DetailKosScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
