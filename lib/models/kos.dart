enum JenisKos {
  putra('Putra'),
  putri('Putri'),
  campur('Campur');

  const JenisKos(this.label);

  final String label;
}

class Kos {
  const Kos({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.daerah,
    required this.hargaBulanan,
    required this.jenis,
    required this.kapasitas,
    required this.rating,
    required this.foto,
    required this.peraturan,
    required this.fasilitasKamar,
    required this.fasilitasKamarMandi,
    this.hargaPromo,
    this.sisaKamar,
  });

  final String id;
  final String nama;

  /// Alamat singkat untuk layar detail.
  final String lokasi;

  /// Nama daerah untuk kartu.
  final String daerah;
  final int hargaBulanan;

  /// Harga bulan pertama saat ada diskon.
  final int? hargaPromo;
  final JenisKos jenis;
  final int kapasitas;
  final double rating;
  final int? sisaKamar;
  final List<String> foto;
  final List<String> peraturan;
  final List<String> fasilitasKamar;
  final List<String> fasilitasKamarMandi;

  String get ringkasanFasilitas =>
      [...fasilitasKamarMandi, ...fasilitasKamar].join(' · ');
}
