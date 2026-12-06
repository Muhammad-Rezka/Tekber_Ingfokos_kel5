/// Kabar terbaru kondisi kos, sesuai tabel `kabar_kos`.
class KabarKos {
  const KabarKos({
    required this.id,
    required this.kosId,
    required this.isi,
    required this.waktu,
  });

  factory KabarKos.dariBaris(Map<String, dynamic> baris) => KabarKos(
    id: baris['id'] as String,
    kosId: baris['kos_id'] as String,
    isi: baris['isi'] as String,
    waktu: DateTime.parse(baris['created_at'] as String),
  );

  final String id;
  final String kosId;
  final String isi;
  final DateTime waktu;
}
