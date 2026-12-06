import '../main.dart';
import '../models/kabar_kos.dart';

/// Read kabar terbaru kos dari tabel `kabar_kos` (diisi tim lewat Dashboard).
class KabarKosRepository {
  const KabarKosRepository();

  Future<List<KabarKos>> getByKos(String kosId) async {
    final baris = await supabase
        .from('kabar_kos')
        .select()
        .eq('kos_id', kosId)
        .order('created_at', ascending: false);
    return baris.map(KabarKos.dariBaris).toList();
  }
}
