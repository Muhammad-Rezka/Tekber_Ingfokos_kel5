import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';
import '../models/preferensi_matchmaking.dart';

/// CRUD preferensi pengguna pada tabel `preferensi_pengguna` dan
/// `preferensi_fasilitas`. Satu pengguna hanya punya satu baris preferensi,
/// dan RLS membatasi semua operasi pada milik sendiri.
class PreferensiRepository {
  const PreferensiRepository();

  String get _idSaya =>
      supabase.auth.currentUser?.id ?? (throw AuthSessionMissingException());

  /// Read. null jika pengguna belum pernah mengisi preferensi.
  Future<PreferensiMatchmaking?> ambil() async {
    final baris = await supabase
        .from('preferensi_pengguna')
        .select('*,preferensi_fasilitas(fasilitas(nama))')
        .eq('user_id', _idSaya)
        .maybeSingle();
    if (baris == null) return null;
    final fasilitas = {
      for (final p in baris['preferensi_fasilitas'] as List)
        (p as Map)['fasilitas']['nama'] as String,
    };
    return PreferensiMatchmaking.dariBaris(baris, fasilitas);
  }

  /// Create bila belum ada, Update bila sudah ada.
  Future<void> simpan(PreferensiMatchmaking preferensi) async {
    _idSaya;
    // user_id diisi otomatis oleh database (default auth.uid()).
    final baris = await supabase
        .from('preferensi_pengguna')
        .upsert(preferensi.keBaris(), onConflict: 'user_id')
        .select('id')
        .single();
    final idPreferensi = baris['id'] as String;

    await supabase
        .from('preferensi_fasilitas')
        .delete()
        .eq('preferensi_id', idPreferensi);

    final nama = preferensi.namaFasilitas;
    if (nama.isEmpty) return;
    final fasilitas = await supabase
        .from('fasilitas')
        .select('id')
        .inFilter('nama', nama.toList());
    if (fasilitas.isEmpty) return;
    await supabase.from('preferensi_fasilitas').insert([
      for (final f in fasilitas)
        {'preferensi_id': idPreferensi, 'fasilitas_id': f['id']},
    ]);
  }

  /// Delete. Pilihan fasilitas ikut terhapus (on delete cascade).
  Future<void> hapus() =>
      supabase.from('preferensi_pengguna').delete().eq('user_id', _idSaya);
}
