/// Validasi isian form. Mengembalikan pesan error, atau null jika benar.
String? validateName(String? value) =>
    (value ?? '').trim().isEmpty ? 'Nama lengkap wajib diisi' : null;

String? validateEmail(String? value) {
  final email = (value ?? '').trim();
  if (email.isEmpty) return 'Email wajib diisi';
  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)
      ? null
      : 'Format email tidak valid';
}

String? validatePassword(String? value) =>
    (value ?? '').length < 8 ? 'Password minimal 8 karakter' : null;

/// Kontak darurat boleh kosong. Jika diisi: 8–15 digit, boleh diawali "+".
String? validatePhone(String? value) {
  final nomor = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
  if (nomor.isEmpty) return null;
  return RegExp(r'^\+?\d{8,15}$').hasMatch(nomor)
      ? null
      : 'Nomor kontak tidak valid';
}

String? validateAgreement(bool? agreed) =>
    agreed == true ? null : 'Setujui Terms of Service untuk melanjutkan';
