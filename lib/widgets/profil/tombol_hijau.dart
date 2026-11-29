import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Tombol lebar bergradien hijau (Simpan, Cari Kos).
class TombolHijau extends StatelessWidget {
  const TombolHijau({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(12 * s);
    return Container(
      height: 46 * s,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: kPriceText),
        // Sudut -37° di Figma: terang di kanan atas, gelap di kiri bawah.
        gradient: const LinearGradient(
          begin: Alignment(1, -0.75),
          end: Alignment(-1, 0.75),
          colors: [kLime, kLimeDeep],
          stops: [0.06, 1.28],
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: onPressed,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: kFontJakarta,
                color: Colors.white,
                fontSize: 22 * s,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
