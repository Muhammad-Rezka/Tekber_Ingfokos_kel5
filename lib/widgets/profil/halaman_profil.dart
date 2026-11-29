import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../glow_background.dart';
import '../kos/detail_header.dart';
import '../kos/kos_bottom_nav.dart';

/// Cahaya biru di latar semua halaman Profil.
const glowProfil = [
  GlowSpot(Alignment(0.93, -0.47), kBlueGlow),
  GlowSpot(Alignment(-0.98, 0.31), kBlueGlow),
];

/// Kerangka sub-halaman Profil: judul + tombol kembali, isi, dan navigasi bawah.
/// Menutup dengan indeks tab bila navigasi bawah diketuk.
class HalamanProfil extends StatelessWidget {
  const HalamanProfil({super.key, required this.judul, required this.isi});

  final String judul;
  final List<Widget> isi;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 40 * s - MediaQuery.paddingOf(context).top;
    return GlowBackground(
      spots: glowProfil,
      child: Stack(
        children: [
          Positioned.fill(
            child: ListView(
              padding: EdgeInsets.only(
                top: top < 8 ? 8 : top,
                bottom: KosBottomNav.heightFor(context) + 16 * s,
              ),
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 36 * s),
                  child: DetailHeader(judul: judul),
                ),
                ...isi,
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: KosBottomNav(
              index: 2,
              onTap: (tab) => Navigator.of(context).pop(tab),
            ),
          ),
        ],
      ),
    );
  }
}
