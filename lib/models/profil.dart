/// Data akun pengguna, sesuai tabel `profil`.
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

  factory Profil.dariBaris(Map<String, dynamic> baris) {
    final lahir = baris['tanggal_lahir'] as String?;
    return Profil(
      namaLengkap: baris['nama_lengkap'] as String,
      email: baris['email'] as String,
      jenisKelamin: baris['jenis_kelamin'] as String?,
      tanggalLahir: lahir == null ? null : DateTime.parse(lahir),
      pekerjaan: baris['pekerjaan'] as String?,
      namaKampus: baris['nama_kampus'] as String?,
      status: baris['status'] as String?,
      kontakDarurat: baris['kontak_darurat'] as String?,
      fotoUrl: baris['foto_url'] as String?,
    );
  }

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

  /// Kolom yang boleh diubah dari formulir; isian kosong disimpan null.
  Map<String, dynamic> keBaris() {
    String? isi(String? nilai) => (nilai ?? '').isEmpty ? null : nilai;
    return {
      'nama_lengkap': namaLengkap,
      'jenis_kelamin': jenisKelamin,
      'tanggal_lahir': tanggalLahir?.toIso8601String().substring(0, 10),
      'pekerjaan': pekerjaan,
      'nama_kampus': isi(namaKampus),
      'status': status,
      'kontak_darurat': isi(kontakDarurat),
    };
  }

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
