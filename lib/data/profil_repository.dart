import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';
import '../models/privasi.dart';
import '../models/profil.dart';
import 'auth_repository.dart';

/// Profil pengguna yang sedang masuk, dari tabel `profil` di Supabase.
class ProfilRepository {
  const ProfilRepository();

  // Sesi yang habis harus menjadi Exception agar layar bisa menampilkannya.
  String get _id =>
      supabase.auth.currentUser?.id ?? (throw AuthSessionMissingException());

  Future<Map<String, dynamic>> _baris() =>
      supabase.from('profil').select().eq('id', _id).single();

  Future<Profil> getProfil() async => Profil.dariBaris(await _baris());

  Future<void> simpanProfil(Profil profil) => _ubah(profil.keBaris());

  Future<Map<Privasi, bool>> getPrivasi() async {
    final baris = await _baris();
    return {
      for (final p in Privasi.values)
        p: p.kolom == null || baris[p.kolom] as bool,
    };
  }

  Future<void> setPrivasi(Privasi privasi, bool tampil) async {
    final kolom = privasi.kolom;
    if (kolom != null) await _ubah({kolom: tampil});
  }

  Future<void> keluar() => const AuthRepository().keluar();

  Future<void> hapusAkun() => const AuthRepository().hapusAkun();

  // `single` membuat galat muncul jika tidak ada baris yang berubah.
  Future<void> _ubah(Map<String, dynamic> nilai) =>
      supabase.from('profil').update(nilai).eq('id', _id).select('id').single();
}
