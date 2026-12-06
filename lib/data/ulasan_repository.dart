import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';
import '../models/ulasan.dart';

/// CRUD ulasan penghuni pada tabel `ulasan`.
///
/// Hak akses dijaga RLS di Supabase: semua boleh membaca, hanya penghuni
/// terverifikasi yang boleh menambah, dan hanya pemilik yang boleh mengubah
/// atau menghapus.
class UlasanRepository {
  const UlasanRepository();

  static const _kolom = '*,nama_penulis';

  String get _idSaya =>
      supabase.auth.currentUser?.id ?? (throw AuthSessionMissingException());

  /// Read: ulasan satu kos, terbaru lebih dulu.
  Future<List<Ulasan>> getByKos(String kosId) async {
    final baris = await supabase
        .from('ulasan')
        .select(_kolom)
        .eq('kos_id', kosId)
        .order('created_at', ascending: false);
    return baris.map(Ulasan.dariBaris).toList();
  }

  /// true jika pengguna penghuni aktif terverifikasi di kos ini.
  Future<bool> bolehMenulis(String kosId) async {
    if (supabase.auth.currentUser == null) return false;
    final hasil = await supabase.rpc(
      'penghuni_terverifikasi',
      params: {'id_kos': kosId},
    );
    return hasil == true;
  }

  bool milikSaya(Ulasan ulasan) =>
      ulasan.userId == supabase.auth.currentUser?.id;

  /// Create. Ditolak RLS jika pengguna bukan penghuni terverifikasi.
  Future<Ulasan> tambah({
    required String kosId,
    required int rating,
    required String isi,
  }) async {
    _periksa(rating, isi);
    _idSaya; // galat sesi lebih jelas daripada galat RLS
    final baris = await supabase
        .from('ulasan')
        .insert({'kos_id': kosId, 'rating': rating, 'isi': isi.trim()})
        .select(_kolom)
        .single();
    return Ulasan.dariBaris(baris);
  }

  /// Update ulasan milik sendiri.
  Future<Ulasan> ubah(
    String id, {
    required int rating,
    required String isi,
  }) async {
    _periksa(rating, isi);
    // `single` membuat galat muncul jika ulasan bukan milik pengguna.
    final baris = await supabase
        .from('ulasan')
        .update({'rating': rating, 'isi': isi.trim()})
        .eq('id', id)
        .eq('user_id', _idSaya)
        .select(_kolom)
        .single();
    return Ulasan.dariBaris(baris);
  }

  /// Delete ulasan milik sendiri.
  Future<void> hapus(String id) => supabase
      .from('ulasan')
      .delete()
      .eq('id', id)
      .eq('user_id', _idSaya)
      .select('id')
      .single();

  static void _periksa(int rating, String isi) {
    if (rating < 1 || rating > 5) {
      throw ArgumentError.value(rating, 'rating', 'harus 1 sampai 5');
    }
    if (isi.trim().isEmpty) {
      throw ArgumentError.value(isi, 'isi', 'tidak boleh kosong');
    }
  }
}
