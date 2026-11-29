/// Data akun pengguna, sesuai rancangan tabel `profil`.
class Profil {
  const Profil({
    required this.namaLengkap,
    required this.email,
    this.jenisKelamin,
    this.tanggalLahir,
    this.pekerjaan,
    this.namaKampus,
    this.status,
    this.kontakDarurat,
    this.fotoUrl,
  });

  static const pilihanJenisKelamin = ['Laki-laki', 'Perempuan'];
  static const pilihanPekerjaan = [
    'Mahasiswa',
    'Pelajar',
    'Karyawan',
    'Lainnya',
  ];
  static const pilihanStatus = ['Belum Kawin', 'Kawin'];

  final String namaLengkap;
  final String email;
  final String? jenisKelamin;
  final DateTime? tanggalLahir;
  final String? pekerjaan;
  final String? namaKampus;
  final String? status;
  final String? kontakDarurat;
  final String? fotoUrl;

  Profil copyWith({
    String? namaLengkap,
    String? jenisKelamin,
    DateTime? tanggalLahir,
    String? pekerjaan,
    String? namaKampus,
    String? status,
    String? kontakDarurat,
  }) {
    return Profil(
      namaLengkap: namaLengkap ?? this.namaLengkap,
      email: email,
      jenisKelamin: jenisKelamin ?? this.jenisKelamin,
      tanggalLahir: tanggalLahir ?? this.tanggalLahir,
      pekerjaan: pekerjaan ?? this.pekerjaan,
      namaKampus: namaKampus ?? this.namaKampus,
      status: status ?? this.status,
      kontakDarurat: kontakDarurat ?? this.kontakDarurat,
      fotoUrl: fotoUrl,
    );
  }
}
