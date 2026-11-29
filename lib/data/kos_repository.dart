import '../models/kos.dart';
import 'dummy_kos.dart';

/// Ganti isi kelas ini saat data diambil dari Supabase.
class KosRepository {
  const KosRepository();

  Future<String> getNamaPengguna() async => namaPenggunaDummy;

  Future<List<Kos>> getDeals() async => dummyDeals;

  Future<List<Kos>> getRekomendasi() async => dummyRekomendasi;

  Future<Kos?> getById(String id) async {
    for (final kos in [...dummyDeals, ...dummyRekomendasi]) {
      if (kos.id == id) return kos;
    }
    return null;
  }
}
