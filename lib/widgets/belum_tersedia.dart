import 'package:flutter/material.dart';

void tampilkanPesan(BuildContext context, String pesan) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(pesan)));
}

/// Pemberitahuan untuk tombol yang fiturnya belum dibuat.
void showBelumTersedia(BuildContext context, String fitur) =>
    tampilkanPesan(context, '$fitur belum tersedia');
