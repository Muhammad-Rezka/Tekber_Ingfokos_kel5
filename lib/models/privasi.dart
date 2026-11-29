/// Pilihan data yang boleh diperlihatkan ke pemilik kos (halaman Pengaturan).
enum Privasi {
  informasiUmum(
    'Informasi Umum (Data Wajib)',
    'Nama, status perkawinan, jenis kelamin, pekerjaan, lama bergabung, '
        'kelengkapan akun.',
    wajib: true,
  ),
  dataDiri(
    'Informasi Data Diri',
    'Berisi informasi lanjutan seperti asal daerah dan no. Hp yang disensor.',
    kolom: 'tampil_data_diri',
  ),
  aktivitas(
    'Riwayat Aktivitas di Ingfokos',
    'Berisi riwayat jumlah chat, jumlah pembayaran, rentang harga kos, serta '
        'lama sewa, yang tercatat di platform.',
    kolom: 'tampil_aktivitas',
  ),
  pencarian(
    'Riwayat Pencarian Kos',
    'Riwayat jenis kos, rentang harga dan fasilitas yang dicari dan kata kunci',
    kolom: 'tampil_pencarian',
  );

  const Privasi(this.judul, this.deskripsi, {this.wajib = false, this.kolom});

  final String judul;
  final String deskripsi;

  /// Data wajib selalu ditampilkan dan tidak bisa dimatikan.
  final bool wajib;

  /// Kolom di tabel `profil`; null untuk data wajib.
  final String? kolom;
}
