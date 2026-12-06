import 'kos.dart';

/// Satu pengajuan sewa, sesuai tabel `pengajuan_sewa` dengan data kosnya.
class Pengajuan {
  const Pengajuan({
    required this.id,
    required this.kosId,
    required this.namaKos,
    required this.daerah,
    required this.foto,
    required this.tanggalMulai,
    required this.durasiBulan,
    required this.status,
  });

  /// Dari baris yang diambil dengan `select=*,kos(nama,daerah,kos_foto(...))`.
  factory Pengajuan.dariBaris(Map<String, dynamic> baris) {
    final kos = (baris['kos'] as Map?) ?? const {};
    return Pengajuan(
      id: baris['id'] as String,
      kosId: baris['kos_id'] as String,
      namaKos: (kos['nama'] as String?) ?? 'Kos',
      daerah: (kos['daerah'] as String?) ?? '',
      foto: Kos.fotoDari(kos['kos_foto']).firstOrNull,
      tanggalMulai: DateTime.parse(baris['tanggal_mulai'] as String),
      durasiBulan: baris['durasi_bulan'] as int,
      status: baris['status'] as String,
    );
  }

  static const _label = {
    'menunggu': 'Menunggu',
    'disetujui': 'Disetujui',
    'ditolak': 'Ditolak',
    'dibatalkan': 'Dibatalkan',
    'selesai': 'Selesai',
  };

  final String id;
  final String kosId;
  final String namaKos;
  final String daerah;
  final String? foto;
  final DateTime tanggalMulai;
  final int durasiBulan;
  final String status;

  String get labelStatus => _label[status] ?? status;

  /// Masuk Riwayat Kos: pernah atau sedang disewa.
  bool get pernahDisewa => status == 'disetujui' || status == 'selesai';
}
