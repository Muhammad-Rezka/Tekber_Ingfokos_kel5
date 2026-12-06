import '../main.dart';
import '../models/filter_kos.dart';
import '../models/kos.dart';

/// Data kos dari tabel `kos` di Supabase.
class KosRepository {
  const KosRepository();

  /// Kata pertama nama di profil, untuk sapaan Beranda.
  Future<String> getNamaPengguna() async {
    const cadangan = 'Pengguna';
    final id = supabase.auth.currentUser?.id;
    if (id == null) return cadangan;
    try {
      final baris = await supabase
          .from('profil')
          .select('nama_lengkap')
          .eq('id', id)
          .maybeSingle();
      final nama = (baris?['nama_lengkap'] as String?)?.trim() ?? '';
      return nama.isEmpty ? cadangan : nama.split(RegExp(r'\s+')).first;
    } on Exception {
      // Sapaan tidak boleh menggagalkan Beranda.
      return cadangan;
    }
  }

  Future<List<Kos>> getDeals() async =>
      (await _semua()).where((kos) => kos.hargaPromo != null).toList();

  Future<List<Kos>> getRekomendasi() async =>
      (await _semua()).where((kos) => kos.hargaPromo == null).toList();

  Future<List<Kos>> cari(
    String kataKunci, [
    FilterKos filter = const FilterKos(),
  ]) async {
    final dicari = kataKunci.trim().toLowerCase();
    return (await _semua()).where((kos) {
      final teks = [kos.nama, kos.daerah, kos.lokasi, ...kos.terdekat];
      // Cocokkan dari awal kata, supaya "UI" tidak cocok dengan "Suites".
      final ketemu =
          dicari.isEmpty ||
          teks.any((t) => ' ${t.toLowerCase()}'.contains(' $dicari'));
      return ketemu && filter.cocok(kos);
    }).toList();
  }

  Future<Kos?> getById(String id) async {
    final baris = await supabase
        .from('kos')
        .select(Kos.kolom)
        .eq('id', id)
        .maybeSingle();
    return baris == null ? null : Kos.dariBaris(baris);
  }

  // shortcut: semua baris diambil lalu disaring di aplikasi; pindahkan saringan
  // ke query jika kos sudah ratusan.
  Future<List<Kos>> _semua() async {
    final baris = await supabase
        .from('kos')
        .select(Kos.kolom)
        .order('created_at', ascending: true)
        .order('id', ascending: true);
    return baris.map(Kos.dariBaris).toList();
  }
}
