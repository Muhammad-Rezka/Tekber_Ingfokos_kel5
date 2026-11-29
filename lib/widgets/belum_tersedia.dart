import 'package:flutter/material.dart';

/// Pemberitahuan untuk tombol yang fiturnya belum dibuat.
void showBelumTersedia(BuildContext context, String fitur) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$fitur belum tersedia')));
}
