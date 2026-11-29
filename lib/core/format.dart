String formatRupiah(int nilai) {
  final digit = nilai.toString().replaceAllMapped(
    RegExp(r'(?<=\d)(?=(\d{3})+$)'),
    (_) => '.',
  );
  return 'Rp$digit';
}

String formatTanggal(DateTime tanggal) {
  String dua(int n) => n.toString().padLeft(2, '0');
  return '${dua(tanggal.day)}/${dua(tanggal.month)}/${tanggal.year}';
}
