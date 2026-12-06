import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/screens/detail_kos_screen.dart';
import 'package:tekber_pertama/screens/matchmaking_screen.dart';
import 'package:tekber_pertama/screens/riwayat_kos_screen.dart';
import 'package:tekber_pertama/screens/riwayat_pengajuan_screen.dart';
import 'package:tekber_pertama/widgets/matchmaking/chip_pilihan.dart';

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

Map<String, dynamic> pengajuan(String id, String status) => {
  'id': id,
  'kos_id': 'omah-bunda',
  'user_id': '00000000-0000-0000-0000-00000000000a',
  'tanggal_mulai': '2026-12-20',
  'durasi_bulan': 6,
  'status': status,
  'created_at': '2026-12-01T00:00:00Z',
};

void main() {
  group('Detail Kos: kabar dan ulasan', () {
    testWidgets('menampilkan kabar milik kos ini, terbaru dulu', (
      tester,
    ) async {
      await buka(tester, const DetailKosScreen(kosId: 'omah-bunda'));
      await tester.scrollUntilVisible(
        find.text('Renovasi dapur selesai'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Wi-Fi sedang diperbaiki'), findsOneWidget);
      expect(find.text('Bukan kabar omah-bunda'), findsNothing);
      expect(
        tester.getTopLeft(find.text('Renovasi dapur selesai')).dy,
        lessThan(tester.getTopLeft(find.text('Wi-Fi sedang diperbaiki')).dy),
      );
    });

    testWidgets('bukan penghuni tidak melihat tombol tulis ulasan', (
      tester,
    ) async {
      await buka(tester, const DetailKosScreen(kosId: 'omah-bunda'));
      await tester.scrollUntilVisible(
        find.text('Belum ada ulasan'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Tulis ulasan'), findsNothing);
    });

    testWidgets('penghuni menulis, mengubah, lalu menghapus ulasan', (
      tester,
    ) async {
      server.penghuni = true;
      await buka(tester, const DetailKosScreen(kosId: 'omah-bunda'));
      await tester.scrollUntilVisible(
        find.text('Tulis ulasan'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await ketuk(tester, find.text('Tulis ulasan'));
      await ketuk(tester, find.byKey(const Key('bintang-4')));
      await tester.enterText(find.byType(TextField), 'Bersih dan tenang');
      await ketuk(tester, find.widgetWithText(FilledButton, 'Simpan'));
      expect(find.text('Bersih dan tenang'), findsOneWidget);
      expect(server.tabel['ulasan']!.single['rating'], 4);
      // Sudah menulis: tombol tulis hilang, Ubah dan Hapus muncul.
      expect(find.text('Tulis ulasan'), findsNothing);

      await ketuk(tester, find.text('Ubah'));
      await ketuk(tester, find.byKey(const Key('bintang-2')));
      await ketuk(tester, find.widgetWithText(FilledButton, 'Simpan'));
      expect(server.tabel['ulasan']!.single['rating'], 2);

      await ketuk(tester, find.text('Hapus'));
      await ketuk(tester, find.widgetWithText(FilledButton, 'Hapus'));
      expect(server.tabel['ulasan'], isEmpty);
      expect(find.text('Belum ada ulasan'), findsOneWidget);
    });

    testWidgets('ulasan gagal disimpan menampilkan pesan', (tester) async {
      server.penghuni = true;
      await buka(tester, const DetailKosScreen(kosId: 'omah-bunda'));
      await tester.scrollUntilVisible(
        find.text('Tulis ulasan'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await ketuk(tester, find.text('Tulis ulasan'));
      await ketuk(tester, find.byKey(const Key('bintang-5')));
      await tester.enterText(find.byType(TextField), 'Mantap');
      await tester.pumpAndSettle();
      server.rusak = true;
      await ketuk(tester, find.widgetWithText(FilledButton, 'Simpan'));
      expect(find.text('Ulasan gagal disimpan. Coba lagi.'), findsOneWidget);
    });
  });

  group('Riwayat dari pengajuan_sewa', () {
    testWidgets('kosong: tampil keadaan kosong', (tester) async {
      await buka(tester, const RiwayatPengajuanScreen());
      expect(find.text('Cari Kos'), findsOneWidget);
    });

    testWidgets('Riwayat Pengajuan menampilkan semua status', (tester) async {
      server.tabel['pengajuan_sewa']!.addAll([
        pengajuan('p1', 'menunggu'),
        pengajuan('p2', 'ditolak'),
      ]);
      await buka(tester, const RiwayatPengajuanScreen());
      expect(find.text('Menunggu'), findsOneWidget);
      expect(find.text('Ditolak'), findsOneWidget);
      expect(find.text('Kost Omah Bunda Baitussalam A'), findsNWidgets(2));
      expect(find.text('Cari Kos'), findsNothing);
    });

    testWidgets('Riwayat Kos hanya yang disetujui atau selesai', (
      tester,
    ) async {
      server.tabel['pengajuan_sewa']!.addAll([
        pengajuan('p1', 'menunggu'),
        pengajuan('p2', 'disetujui'),
      ]);
      await buka(tester, const RiwayatKosScreen());
      expect(find.text('Disetujui'), findsOneWidget);
      expect(find.text('Menunggu'), findsNothing);
    });

    testWidgets('gagal memuat bisa dicoba lagi', (tester) async {
      server.rusak = true;
      await buka(tester, const RiwayatPengajuanScreen());
      expect(find.text('Gagal memuat. Coba lagi'), findsOneWidget);
      server.rusak = false;
      await ketuk(tester, find.text('Gagal memuat. Coba lagi'));
      expect(find.text('Cari Kos'), findsOneWidget);
    });
  });

  group('Matchmaking menyimpan preferensi', () {
    testWidgets('jawaban disimpan lalu diisi ulang di tes berikutnya', (
      tester,
    ) async {
      await buka(tester, const MatchmakingScreen());
      await ketuk(tester, find.text('Putri'));
      await ketuk(tester, find.text('AC'));
      await ketuk(tester, find.text('Private Room'));
      await ketuk(tester, find.text('Lanjut'));
      await ketuk(tester, find.text('Introvert'));
      await ketuk(tester, find.text('Lanjut'));

      final baris = server.tabel['preferensi_pengguna']!.single;
      expect(baris['jenis_kos_pilihan'], 'putri');
      expect(baris['tipe_kamar'], 'private');
      expect(baris['gaya_sosial'], 'introvert');
      expect(server.tabel['preferensi_fasilitas'], hasLength(1));

      // Tes baru (aplikasi dibangun ulang): pilihan tersimpan sudah terpilih.
      await tester.pumpWidget(const SizedBox());
      await buka(tester, const MatchmakingScreen());
      bool terpilih(String label) => tester
          .widget<ChipPilihan>(find.widgetWithText(ChipPilihan, label))
          .dipilih;
      expect(terpilih('Putri'), isTrue);
      expect(terpilih('AC'), isTrue);
      expect(terpilih('Putra'), isFalse);
      await ketuk(tester, find.text('Lanjut'));
      await ketuk(tester, find.text('Lanjut'));
      expect(server.tabel['preferensi_pengguna'], hasLength(1));
    });

    testWidgets('gagal menyimpan tidak menghalangi hasil', (tester) async {
      await buka(tester, const MatchmakingScreen());
      await ketuk(tester, find.text('Lanjut'));
      server.rusak = true;
      await ketuk(tester, find.text('Lanjut'));
      expect(find.text('Preferensi belum tersimpan.'), findsOneWidget);
    });
  });
}
