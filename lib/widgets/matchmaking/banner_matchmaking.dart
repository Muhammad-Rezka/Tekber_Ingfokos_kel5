import 'package:flutter/material.dart';

import '../../core/theme.dart';
import 'chip_pilihan.dart';

/// Kartu ajakan Matchmaking di Beranda; seluruh kartu bisa diketuk.
class BannerMatchmaking extends StatelessWidget {
  const BannerMatchmaking({super.key, required this.onTap});

  final VoidCallback onTap;

  static const _topik = [
    ('Lokasi', Icons.location_on_outlined),
    ('Lingkungan Sekitar', Icons.storefront_outlined),
    ('Fasilitas Pribadi', Icons.bed_outlined),
    ('Gaya Hidup', Icons.self_improvement),
  ];

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(20 * s);
    return Material(
      color: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: Colors.white24),
      ),
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [kMatchUngu, kMatchTeks],
          ),
        ),
        child: InkWell(
          key: const Key('banner-matchmaking'),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(18 * s),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Temukan Match Kos & Roommate Kamu',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: kFontGeist,
                    fontSize: 19 * s,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                  ),
                ),
                SizedBox(height: 6 * s),
                Text(
                  'Ikuti tes preferensi untuk mendapatkan rekomendasi yang '
                  'paling cocok',
                  style: TextStyle(
                    color: kTextSoft,
                    fontFamily: kFontPoppins,
                    fontSize: 11.5 * s,
                  ),
                ),
                SizedBox(height: 14 * s),
                // Chip hanya hiasan; ketukan diteruskan ke kartu.
                ExcludeSemantics(
                  child: IgnorePointer(
                    child: Wrap(
                      spacing: 8 * s,
                      runSpacing: 8 * s,
                      children: [
                        for (final (label, ikon) in _topik)
                          ChipPilihan(
                            label: label,
                            ikon: ikon,
                            dipilih: false,
                            onTap: null,
                            tinggi: 26,
                            fontSize: 11,
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
