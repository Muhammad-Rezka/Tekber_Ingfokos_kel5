import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/kos_repository.dart';
import '../models/kos.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/kos/deals_section.dart';
import '../widgets/kos/home_header.dart';
import '../widgets/kos/kos_bottom_nav.dart';
import '../widgets/kos/kos_list.dart';
import '../widgets/kos/search_field.dart';

/// Isi tab Home; latar dan navigasi disediakan MainScreen.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onSearch,
    required this.onOpenKos,
    this.repository = const KosRepository(),
  });

  final VoidCallback onSearch;
  final ValueChanged<Kos> onOpenKos;
  final KosRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final _data = (
    widget.repository.getNamaPengguna(),
    widget.repository.getDeals(),
    widget.repository.getRekomendasi(),
  ).wait;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 69 * s - MediaQuery.paddingOf(context).top;
    return FutureBuilder(
      future: _data,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Text(
              'Data kos gagal dimuat',
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        final data = snapshot.data;
        if (data == null) {
          return const Center(child: CircularProgressIndicator(color: kLime));
        }
        final (nama, deals, rekomendasi) = data;
        return ListView(
          padding: EdgeInsets.only(
            top: top < 8 ? 8 : top,
            bottom: KosBottomNav.heightFor(context),
          ),
          children: [
            HomeHeader(
              nama: nama,
              onChat: () => showBelumTersedia(context, 'Chat'),
            ),
            SizedBox(height: 22 * s),
            Padding(
              padding: EdgeInsets.only(left: 36 * s),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SearchField(onTap: widget.onSearch),
              ),
            ),
            SizedBox(height: 59 * s),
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
