enum DurasiSewa {
  satuBulan('1 Bulan', 1),
  tigaBulan('3 Bulan', 3),
  enamBulan('6 Bulan', 6),
  satuTahun('1 Tahun', 12),
  duaTahun('2 Tahun', 24);

  const DurasiSewa(this.label, this.bulan);

  final String label;

  /// Nilai kolom `durasi_bulan`.
  final int bulan;
}
