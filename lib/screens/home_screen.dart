import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/kos_repository.dart';
import '../data/matchmaking_repository.dart';
import '../models/kos.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/gagal_muat.dart';
import '../widgets/kos/deals_section.dart';
import '../widgets/kos/home_header.dart';
import '../widgets/kos/kos_bottom_nav.dart';
import '../widgets/kos/kos_list.dart';
import '../widgets/kos/search_field.dart';
import '../widgets/matchmaking/banner_matchmaking.dart';
import 'matchmaking_screen.dart';

/// Isi tab Home; latar dan navigasi disediakan MainScreen.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onSearch,
    required this.onOpenKos,
    this.aktif = true,
    this.repository = const KosRepository(),
  });

  final VoidCallback onSearch;
  final ValueChanged<Kos> onOpenKos;

  /// false saat tab lain yang tampil.
  final bool aktif;
  final KosRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<String> _nama = widget.repository.getNamaPengguna();
  late Future<(List<Kos>, List<Kos>)> _kos = _muatKos();

  Future<(List<Kos>, List<Kos>)> _muatKos() =>
      (widget.repository.getDeals(), widget.repository.getRekomendasi()).wait;

  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Nama bisa saja baru diubah di Detail Profile.
    if (widget.aktif && !oldWidget.aktif) {
      _nama = widget.repository.getNamaPengguna();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 69 * s - MediaQuery.paddingOf(context).top;
    return FutureBuilder(
      future: _kos,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator(color: kLime));
        }
        final data = snapshot.data;
        if (data == null) {
          return GagalMuat(
            onCobaLagi: () => setState(() {
              _kos = _muatKos();
            }),
          );
        }
        final (deals, rekomendasi) = data;
        return ListView(
          padding: EdgeInsets.only(
            top: top < 8 ? 8 : top,
            bottom: KosBottomNav.heightFor(context),
          ),
          children: [
            FutureBuilder(
              future: _nama,
              builder: (context, nama) => HomeHeader(
                nama: nama.data ?? 'Pengguna',
                onChat: () => showBelumTersedia(context, 'Chat'),
              ),
            ),
            SizedBox(height: 22 * s),
            Padding(
              padding: EdgeInsets.only(left: 36 * s),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SearchField(onTap: widget.onSearch),
              ),
            ),
            SizedBox(height: 30 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 36 * s),
              child: BannerMatchmaking(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => MatchmakingScreen(
                      repository: MatchmakingRepository(kos: widget.repository),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 36 * s),
            DealsSection(daftar: deals, onOpenKos: widget.onOpenKos),
            SizedBox(height: 27 * s),
            Padding(
              padding: EdgeInsets.only(left: 36 * s, bottom: 14 * s),
              child: Text(
                'Rekomendasi kos untukmu !',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23 * s,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            KosList(
              daftar: rekomendasi,
              onOpenKos: widget.onOpenKos,
              paddingKiri: 35,
            ),
            SizedBox(height: 24 * s),
          ],
        );
      },
    );
  }
}
