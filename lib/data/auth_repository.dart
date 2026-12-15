import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';

/// Akun pengguna lewat Supabase Auth.
class AuthRepository {
  const AuthRepository();

  bool get sudahMasuk => supabase.auth.currentSession != null;

  Future<void> masuk(String email, String password) =>
      supabase.auth.signInWithPassword(email: email, password: password);

  /// false: akun dibuat, tetapi email harus dikonfirmasi sebelum masuk.
  Future<bool> daftar({
    required String nama,
    required String email,
    required String password,
  }) async {
    final hasil = await supabase.auth.signUp(
      email: email,
      password: password,
      data: {'nama_lengkap': nama},
    );
    // Saat konfirmasi aktif, email yang sudah terdaftar dibalas tanpa identitas.
    if (hasil.user?.identities?.isEmpty ?? false) {
      throw const AuthException('terdaftar', code: 'user_already_exists');
    }
    return hasil.session != null;
  }

  Future<void> keluar() async {
    try {
      await supabase.auth.signOut();
    } on AuthException {
      // Sesi di perangkat sudah dihapus walaupun server tidak terjangkau.
    }
  }

  /// Menghapus akun yang sedang masuk lewat fungsi `hapus_akun` di Supabase
  /// (lihat supabase/hapus_akun.sql), lalu mengakhiri sesi di perangkat.
  Future<void> hapusAkun() async {
    await supabase.rpc('hapus_akun');
    await keluar();
  }
}

/// Pesan untuk pengguna dari galat Log in atau Sign Up.
String pesanGalat(Object galat) {
  const umum = 'Terjadi kesalahan. Coba lagi.';
  if (galat is AuthRetryableFetchException) {
    return 'Tidak bisa terhubung. Periksa internet.';
  }
  if (galat is! AuthException) return umum;
  return switch (galat.code) {
    'invalid_credentials' => 'Email atau password salah',
    'email_not_confirmed' => 'Email belum dikonfirmasi. Cek kotak masukmu.',
    'user_already_exists' || 'email_exists' => 'Email sudah terdaftar',
    'weak_password' => 'Password terlalu lemah',
    'over_email_send_rate_limit' ||
    'over_request_rate_limit' => 'Terlalu banyak percobaan. Coba lagi nanti.',
    _ => umum,
  };
}
