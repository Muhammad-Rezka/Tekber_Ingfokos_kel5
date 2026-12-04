import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';

/// Tombol putih besar "Lanjut →" di bawah layar Matchmaking.
class TombolLanjut extends StatelessWidget {
  const TombolLanjut({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(30 * s);
    return Container(
      width: 288 * s,
      height: 60 * s,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000),
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Lanjut',
                textScaler: TextScaler.noScaling,
                style: TextStyle(
                  color: kMatchTeks,
                  fontFamily: kFontGeist,
                  fontSize: 32 * s,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 8 * s),
              // Ikon di Figma adalah panah ke atas yang diputar ke kanan.
              RotatedBox(
                quarterTurns: 1,
                child: SvgPicture.asset(
                  'assets/icons/mm_panah_lanjut.svg',
                  width: 37.8 * s,
                  height: 37.8 * s,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
