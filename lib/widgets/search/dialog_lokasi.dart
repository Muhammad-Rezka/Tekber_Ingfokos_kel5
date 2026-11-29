import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Pop up "Sesuaikan dengan lokasi anda". Mengembalikan alamat jika
/// dikonfirmasi.
// TODO: alamat dan peta masih contoh. Sambungkan ke GPS dan peta.
Future<String?> tampilkanDialogLokasi(BuildContext context) {
  const alamat = 'Jl. Gebang Lor No. 99';
  return showDialog<String>(
    context: context,
    builder: (context) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 27),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 386),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(Icons.my_location, color: Color(0xFFFD4801)),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        alamat,
                        style: TextStyle(color: Color(0xFF6E6E6E)),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Tutup',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: Color(0xFF8E8E8E)),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(
                  height: 184,
                  width: double.infinity,
                  child: ColoredBox(
                    color: Color(0xFFE8E8E8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.map_outlined, color: Colors.black45),
                        Text(
                          'Peta belum tersedia',
                          style: TextStyle(color: Colors.black45),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: kLime,
                    foregroundColor: const Color(0xFF4A4A4A),
                    minimumSize: const Size(174, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(alamat),
                  child: const Text('Konfirmasi'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
