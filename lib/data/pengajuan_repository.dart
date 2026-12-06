import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';
import '../models/durasi_sewa.dart';
import '../models/pengajuan.dart';

/// Pengajuan sewa milik pengguna pada tabel `pengajuan_sewa`.
/// RLS membatasi baca dan tambah pada milik sendiri; status diubah lewat
/// Dashboard.
class PengajuanRepository {
  const PengajuanRepository();

  /// Create. `user_id` dan `status` diisi database.
  Future<void> tambah({
    required String kosId,
    required DateTime tanggalMulai,
    required DurasiSewa durasi,
  }) async {
    if (supabase.auth.currentUser == null) throw AuthSessionMissingException();
    await supabase.from('pengajuan_sewa').insert({
      'kos_id': kosId,
      'tanggal_mulai': tanggalMulai.toIso8601String().substring(0, 10),
      'durasi_bulan': durasi.bulan,
    });
  }

  /// Read: pengajuan milik sendiri, terbaru lebih dulu.
  Future<List<Pengajuan>> saya() async {
    final baris = await supabase
        .from('pengajuan_sewa')
        .select('*,kos(nama,daerah,kos_foto(url,urutan))')
        .order('created_at', ascending: false);
    return baris.map(Pengajuan.dariBaris).toList();
  }
}
