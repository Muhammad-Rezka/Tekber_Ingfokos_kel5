/// Satu ulasan penghuni, sesuai tabel `ulasan`.
class Ulasan {
  const Ulasan({
    required this.id,
    required this.kosId,
    required this.userId,
    required this.namaPenulis,
    required this.rating,
    required this.isi,
    required this.dibuat,
    required this.diubah,
  });

  /// Dari baris `ulasan` yang diambil dengan `select=*,nama_penulis`.
  factory Ulasan.dariBaris(Map<String, dynamic> baris) => Ulasan(
    id: baris['id'] as String,
    kosId: baris['kos_id'] as String,
    userId: baris['user_id'] as String,
    namaPenulis: (baris['nama_penulis'] as String?) ?? 'Pengguna',
    rating: baris['rating'] as int,
    isi: baris['isi'] as String,
    dibuat: DateTime.parse(baris['created_at'] as String),
    diubah: DateTime.parse(baris['updated_at'] as String),
  );

  final String id;
  final String kosId;
  final String userId;
  final String namaPenulis;

  /// 1 sampai 5.
  final int rating;
  final String isi;
  final DateTime dibuat;
  final DateTime diubah;

  bool get pernahDiubah => diubah.isAfter(dibuat);
}
