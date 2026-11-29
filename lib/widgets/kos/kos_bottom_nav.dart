import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';
import 'nav_shape.dart';

/// Navigasi bawah: tab aktif terangkat ke lingkaran di atas lekukan.
class KosBottomNav extends StatelessWidget {
  const KosBottomNav({super.key, required this.index, required this.onTap});

  static const _tinggi = 101.0;
  static const _tab = [
    (label: 'Home', ikon: 'nav_home', pusat: 91.0, ukuran: 32.0),
    (label: 'Search', ikon: 'nav_search', pusat: 220.0, ukuran: 46.0),
    (label: 'Profil', ikon: 'nav_profile', pusat: 352.0, ukuran: 38.0),
  ];

  /// Ruang yang tertutup navigasi, untuk padding bawah isi halaman.
  static double heightFor(BuildContext context) {
    final width = math.min(MediaQuery.sizeOf(context).width, kMaxContentWidth);
    return _tinggi * width / kDesignWidth;
  }

  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final k = c.maxWidth / kDesignWidth;
        final aktif = _tab[index].pusat;
        final bentuk = NavShapeClipper(notchOffset: aktif - 90.5);
        return SizedBox(
          width: c.maxWidth,
          height: _tinggi * k,
          child: Stack(
            children: [
              Positioned(
                left: -15 * k,
                top: 32 * k,
                width: 469 * k,
                height: 115 * k,
                child: ClipPath(
                  clipper: bentuk,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Color(0x00444343), Color(0x85AAA8A8)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: (aktif - 32.5) * k,
                top: 0,
                width: 65 * k,
                height: 64 * k,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white24),
                    gradient: LinearGradient(
                      begin: const Alignment(0, -1.67),
                      end: const Alignment(0, 1.87),
                      colors: [kSearchFill, kNavTop.withValues(alpha: 0.24)],
                    ),
                  ),
                ),
              ),
              for (final (i, tab) in _tab.indexed)
                Positioned(
                  left: (tab.pusat - 32) * k,
                  top: (i == index ? 0 : 32) * k,
                  width: 64 * k,
                  height: 64 * k,
                  child: Semantics(
                    button: true,
                    selected: i == index,
                    label: tab.label,
                    child: InkResponse(
                      key: Key('nav-${tab.label}'),
                      onTap: () => onTap(i),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/kos/${tab.ikon}.svg',
                          width: tab.ukuran * k,
                          height: tab.ukuran * k,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
