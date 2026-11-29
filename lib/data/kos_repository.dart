import '../models/filter_kos.dart';
import '../models/kos.dart';
import 'dummy_kos.dart';
import 'dummy_terdekat.dart';

/// Ganti isi kelas ini saat data diambil dari Supabase.
class KosRepository {
  const KosRepository();

  Future<String> getNamaPengguna() async => namaPenggunaDummy;

  Future<List<Kos>> getDeals() async => dummyDeals;

  Future<List<Kos>> getRekomendasi() async => dummyRekomendasi;

  Future<List<Kos>> cari(
    String kataKunci, [
    FilterKos filter = const FilterKos(),
  ]) async {
    final dicari = kataKunci.trim().toLowerCase();
    return [...dummyRekomendasi, ...dummyDeals].where((kos) {
      final teks = [
        kos.nama,
        kos.daerah,
        kos.lokasi,
        ...?dummyTerdekat[kos.id],
      ];
      // Cocokkan dari awal kata, supaya "UI" tidak cocok dengan "Suites".
      final ketemu =
          dicari.isEmpty ||
          teks.any((t) => ' ${t.toLowerCase()}'.contains(' $dicari'));
      return ketemu && filter.cocok(kos);
    }).toList();
  }

  Future<Kos?> getById(String id) async {
    for (final kos in [...dummyDeals, ...dummyRekomendasi]) {
      if (kos.id == id) return kos;
    }
    return null;
  }
}
