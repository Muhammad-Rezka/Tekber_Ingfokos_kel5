import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../models/kos.dart';
import '../widgets/glow_background.dart';
import '../widgets/kos/kos_bottom_nav.dart';
import '../widgets/profil/halaman_profil.dart';
import 'detail_kos_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

/// Kerangka tiga tab: Home, Search, Profil.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0;

  void _pilihTab(int tab) => setState(() => _tab = tab);

  Future<void> _bukaDetail(Kos kos) async {
    final tab = await Navigator.of(context).push<int>(
      MaterialPageRoute(builder: (_) => DetailKosScreen(kosId: kos.id)),
    );
    if (tab != null && mounted) _pilihTab(tab);
  }

  @override
  Widget build(BuildContext context) {
    return GlowBackground(
      spots: _tab == 2
          ? glowProfil
          : const [GlowSpot(Alignment(0.75, -1.05), kOrangeGlow)],
      child: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(
              index: _tab,
              children: [
                HomeScreen(
                  aktif: _tab == 0,
                  onSearch: () => _pilihTab(1),
                  onOpenKos: _bukaDetail,
                ),
                SearchScreen(aktif: _tab == 1, onOpenKos: _bukaDetail),
                ProfileScreen(onPilihTab: _pilihTab),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: KosBottomNav(index: _tab, onTap: _pilihTab),
          ),
        ],
      ),
    );
  }
}
