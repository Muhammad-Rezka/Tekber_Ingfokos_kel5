import 'package:flutter/foundation.dart';

import '../models/privasi.dart';
import '../models/profil.dart';

final _profilAwal = Profil(
  namaLengkap: 'Kelompok 4',
  email: 'kelompok4@gmail.com',
  jenisKelamin: 'Perempuan',
  tanggalLahir: DateTime(2005, 8, 19),
  pekerjaan: 'Mahasiswa',
  namaKampus: 'Universitas Airlangga',
  status: 'Belum Kawin',
  kontakDarurat: '082212345678',
);

/// Pintu akses data profil. Saat ini masih data contoh di memori.
/// Ganti isi kelas ini saat data diambil dari tabel `profil` di Supabase.
class ProfilRepository {
  const ProfilRepository();

  static Profil _profil = _profilAwal;
  static final Map<Privasi, bool> _privasi = {
    for (final p in Privasi.values) p: true,
  };

  @visibleForTesting
  static void reset() {
    _profil = _profilAwal;
    for (final p in Privasi.values) {
      _privasi[p] = true;
    }
  }

  Future<Profil> getProfil() async => _profil;

  Future<void> simpanProfil(Profil profil) async => _profil = profil;

  Future<Map<Privasi, bool>> getPrivasi() async => Map.of(_privasi);

  Future<void> setPrivasi(Privasi privasi, bool tampil) async {
    if (!privasi.wajib) _privasi[privasi] = tampil;
  }

  /// TODO: panggil supabase.auth.signOut() setelah Log in tersambung.
  Future<void> keluar() async {}
}
