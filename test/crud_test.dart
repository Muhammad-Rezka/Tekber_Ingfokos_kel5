import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tekber_pertama/data/kabar_kos_repository.dart';
import 'package:tekber_pertama/data/preferensi_repository.dart';
import 'package:tekber_pertama/data/ulasan_repository.dart';
import 'package:tekber_pertama/models/kos.dart';
import 'package:tekber_pertama/models/preferensi_matchmaking.dart';

import 'support/supabase_palsu.dart';

void main() {
  group('Ulasan (CRUD)', () {
    const repo = UlasanRepository();

    test('bukan penghuni terverifikasi tidak bisa menambah ulasan', () async {
      expect(await repo.bolehMenulis('omah-bunda'), isFalse);
      await expectLater(
        repo.tambah(kosId: 'omah-bunda', rating: 5, isi: 'Nyaman'),
        throwsA(isA<PostgrestException>()),
      );
      expect(server.tabel['ulasan'], isEmpty);
    });

    test('penghuni menambah, membaca, mengubah, lalu menghapus', () async {
      server.penghuni = true;
      expect(await repo.bolehMenulis('omah-bunda'), isTrue);

      final baru = await repo.tambah(
        kosId: 'omah-bunda',
        rating: 4,
        isi: '  Bersih dan dekat kampus  ',
      );
      expect(baru.isi, 'Bersih dan dekat kampus');
      expect(baru.namaPenulis, 'Kelompok 4');
      expect(repo.milikSaya(baru), isTrue);
      // user_id tidak dikirim aplikasi; diisi database dari sesi.
      final kirim = server.permintaan.lastWhere((r) => r.method == 'POST');
      expect(jsonDecode(kirim.body), isNot(contains('user_id')));

      final daftar = await repo.getByKos('omah-bunda');
      expect(daftar.single.id, baru.id);
      expect(await repo.getByKos('kos-lain'), isEmpty);

      final ubah = await repo.ubah(baru.id, rating: 2, isi: 'AC rusak');
      expect((ubah.rating, ubah.isi), (2, 'AC rusak'));
      final patch = server.permintaan.lastWhere((r) => r.method == 'PATCH');
      expect(patch.url.queryParameters['user_id'], startsWith('eq.'));

      await repo.hapus(baru.id);
      expect(await repo.getByKos('omah-bunda'), isEmpty);
    });

    test('mengubah ulasan yang tidak ada menghasilkan galat', () async {
      await expectLater(
        repo.ubah('tidak-ada', rating: 3, isi: 'x'),
        throwsA(isA<PostgrestException>()),
      );
      await expectLater(
        repo.hapus('tidak-ada'),
        throwsA(isA<PostgrestException>()),
      );
    });

    test('rating di luar 1-5 dan isi kosong ditolak sebelum dikirim', () {
      expect(
        () => repo.tambah(kosId: 'omah-bunda', rating: 6, isi: 'x'),
        throwsArgumentError,
      );
      expect(
        () => repo.tambah(kosId: 'omah-bunda', rating: 3, isi: '   '),
        throwsArgumentError,
      );
      expect(server.permintaan, isEmpty);
    });
  });

  test('Kabar kos dibaca per kos, terbaru lebih dulu', () async {
    final kabar = await const KabarKosRepository().getByKos('omah-bunda');
    expect(kabar.map((k) => k.isi), [
      'Renovasi dapur selesai',
      'Wi-Fi sedang diperbaiki',
    ]);
  });

  group('Preferensi pengguna (CRUD)', () {
    const repo = PreferensiRepository();
    const awal = PreferensiMatchmaking(
      gender: JenisKos.putri,
      lokasi: {'Masjid'},
      fasilitasPribadi: {'AC', 'Meja & Kursi'},
      fasilitasBersama: {'Dapur'},
      tipeKamar: TipeKamar.sharing,
      jamTidur: JamTidur.malam,
      kepribadian: Kepribadian.introvert,
      intensitas: IntensitasKegiatan.sedang,
      kegiatan: {'Belajar'},
    );

    test('belum pernah diisi menghasilkan null', () async {
      expect(await repo.ambil(), isNull);
    });

    test('simpan, baca, ubah, lalu hapus', () async {
      await repo.simpan(awal);
      final baris = server.tabel['preferensi_pengguna']!.single;
      expect(baris['jenis_kos_pilihan'], 'putri');
      expect(baris['tipe_kamar'], 'sharing');
      expect(server.tabel['preferensi_fasilitas'], hasLength(4));

      final dibaca = (await repo.ambil())!;
      expect(dibaca.gender, JenisKos.putri);
      expect(dibaca.fasilitasPribadi, {'AC', 'Meja & Kursi'});
      expect(dibaca.fasilitasBersama, {'Dapur'});
      expect(dibaca.jamTidur, JamTidur.malam);
      expect(dibaca.kepribadian, Kepribadian.introvert);
      expect(dibaca.intensitas, IntensitasKegiatan.sedang);
      expect(dibaca.kegiatan, {'Belajar'});
      // Lokasi tidak punya kolom di database.
      expect(dibaca.lokasi, isEmpty);

      // Simpan kedua mengubah baris yang sama, bukan menambah baris baru.
      await repo.simpan(
        const PreferensiMatchmaking(
          gender: JenisKos.campur,
          fasilitasPribadi: {'Kamar Mandi Dalam'},
        ),
      );
      expect(server.tabel['preferensi_pengguna'], hasLength(1));
      final diubah = (await repo.ambil())!;
      expect(diubah.gender, JenisKos.campur);
      expect(diubah.fasilitasPribadi, {'Kamar Mandi Dalam'});
      expect(diubah.fasilitasBersama, isEmpty);
      expect(diubah.jamTidur, isNull);

      await repo.hapus();
      expect(await repo.ambil(), isNull);
      expect(server.tabel['preferensi_fasilitas'], isEmpty);
    });
  });
}
