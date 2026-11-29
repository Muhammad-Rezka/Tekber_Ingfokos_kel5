import 'package:flutter/material.dart';

/// Isi sementara untuk tab yang belum dikerjakan.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.judul});

  final String judul;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Halaman $judul belum tersedia',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
