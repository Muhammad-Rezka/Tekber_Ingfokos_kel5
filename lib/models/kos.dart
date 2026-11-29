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
    this.terdekat = const [],
  });

  /// Dari satu baris tabel `kos`.
  factory Kos.dariBaris(Map<String, dynamic> baris) {
    List<String> daftar(String kolom) =>
        List<String>.from(baris[kolom] as List);
    return Kos(
      id: baris['id'] as String,
      nama: baris['nama'] as String,
      lokasi: baris['lokasi'] as String,
      daerah: baris['daerah'] as String,
      hargaBulanan: baris['harga_bulanan'] as int,
      hargaPromo: baris['harga_promo'] as int?,
      jenis: JenisKos.values.byName(baris['jenis'] as String),
      kapasitas: baris['kapasitas'] as int,
      rating: (baris['rating'] as num).toDouble(),
      sisaKamar: baris['sisa_kamar'] as int?,
      foto: daftar('foto'),
      peraturan: daftar('peraturan'),
      fasilitasKamar: daftar('fasilitas_kamar'),
      fasilitasKamarMandi: daftar('fasilitas_kamar_mandi'),
      terdekat: daftar('terdekat'),
    );
  }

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

  /// Kampus, jalan, atau halte terdekat untuk pencarian.
  final List<String> terdekat;

  String get ringkasanFasilitas =>
      [...fasilitasKamarMandi, ...fasilitasKamar].join(' · ');
}
