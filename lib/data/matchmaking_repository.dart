import '../models/kos.dart';
import '../models/preferensi_matchmaking.dart';
import 'kos_repository.dart';

/// Rekomendasi kos dari data kos yang sudah ada, tanpa tabel baru.
class MatchmakingRepository {
  const MatchmakingRepository({this.kos = const KosRepository()});

  final KosRepository kos;

  /// Semua kos, urut dari skor tertinggi. Skor sama tetap ikut urutan data,
  /// dan kos dengan skor 0 otomatis berada paling akhir.
  Future<List<Kos>> rekomendasi(PreferensiMatchmaking preferensi) async {
    final semua = await kos.cari('');
    final berskor =
        [for (final (i, k) in semua.indexed) (k, preferensi.skor(k), i)]..sort(
          (a, b) => a.$2 != b.$2 ? b.$2.compareTo(a.$2) : a.$3.compareTo(b.$3),
        );
    return [for (final (k, _, _) in berskor) k];
  }
}
