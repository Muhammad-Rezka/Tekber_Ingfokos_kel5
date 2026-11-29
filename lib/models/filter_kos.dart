import 'kos.dart';

class FilterKos {
  const FilterKos({
    this.jenis,
    this.kapasitas,
    this.fasilitas = const {},
    this.hargaMaks,
  });

  final JenisKos? jenis;
  final int? kapasitas;
  final Set<String> fasilitas;

  final int? hargaMaks;

  bool get kosong =>
      jenis == null &&
      kapasitas == null &&
      fasilitas.isEmpty &&
      hargaMaks == null;

  /// Semua kriteria yang dipilih harus terpenuhi sekaligus.
  bool cocok(Kos kos) {
    final punya = {...kos.fasilitasKamar, ...kos.fasilitasKamarMandi};
    final maks = hargaMaks;
    return (jenis == null || kos.jenis == jenis) &&
        (kapasitas == null || kos.kapasitas == kapasitas) &&
        punya.containsAll(fasilitas) &&
        (maks == null || kos.hargaBulanan <= maks);
  }
}
