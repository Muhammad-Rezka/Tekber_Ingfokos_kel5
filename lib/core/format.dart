String formatRupiah(int nilai) {
  final digit = nilai.toString().replaceAllMapped(
    RegExp(r'(?<=\d)(?=(\d{3})+$)'),
    (_) => '.',
  );
  return 'Rp$digit';
}

const _namaBulan = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

/// Contoh: 19 Agustus 2005.
String formatTanggalPanjang(DateTime tanggal) =>
    '${tanggal.day} ${_namaBulan[tanggal.month - 1]} ${tanggal.year}';

String formatTanggal(DateTime tanggal) {
  String dua(int n) => n.toString().padLeft(2, '0');
  return '${dua(tanggal.day)}/${dua(tanggal.month)}/${tanggal.year}';
}
