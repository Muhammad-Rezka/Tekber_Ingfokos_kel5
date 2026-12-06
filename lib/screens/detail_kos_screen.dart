import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/kabar_kos_repository.dart';
import '../data/kos_repository.dart';
import '../data/ulasan_repository.dart';
import '../models/kos.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/gagal_muat.dart';
import '../widgets/glow_background.dart';
import '../widgets/kos/detail_header.dart';
import '../widgets/kos/detail_info.dart';
import '../widgets/kos/foto_kos.dart';
import '../widgets/kos/info_list.dart';
import '../widgets/kos/kabar_kos_section.dart';
import '../widgets/kos/kos_bottom_nav.dart';
import '../widgets/kos/sewa_form.dart';
import '../widgets/kos/ulasan_section.dart';

/// Detail satu kos. Menutup dengan indeks tab bila navigasi bawah diketuk.
class DetailKosScreen extends StatefulWidget {
  const DetailKosScreen({
    super.key,
    required this.kosId,
    this.repository = const KosRepository(),
    this.kabar = const KabarKosRepository(),
    this.ulasan = const UlasanRepository(),
  });

  final String kosId;
  final KosRepository repository;
  final KabarKosRepository kabar;
  final UlasanRepository ulasan;

  @override
  State<DetailKosScreen> createState() => _DetailKosScreenState();
}

class _DetailKosScreenState extends State<DetailKosScreen> {
  late Future<Kos?> _kos = widget.repository.getById(widget.kosId);

  @override
  Widget build(BuildContext context) {
    return GlowBackground(
      spots: const [
        GlowSpot(Alignment(0.93, -0.47), kBlueGlow),
        GlowSpot(Alignment(-0.98, 0.31), kBlueGlow),
      ],
      child: Stack(
        children: [
          Positioned.fill(
            child: FutureBuilder(
              future: _kos,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(color: kLime),
                  );
                }
                return _isi(context, snapshot);
              },
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: KosBottomNav(
              index: 0,
              onTap: (tab) => Navigator.of(context).pop(tab),
            ),
          ),
        ],
      ),
    );
  }

  Widget _isi(BuildContext context, AsyncSnapshot<Kos?> snapshot) {
    final kos = snapshot.data;
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 44 * s - MediaQuery.paddingOf(context).top;
    final sisi = EdgeInsets.symmetric(horizontal: 23 * s);
    return ListView(
      padding: EdgeInsets.only(
        top: top < 8 ? 8 : top,
        bottom: KosBottomNav.heightFor(context),
      ),
      children: [
        Padding(
          padding: EdgeInsets.only(left: 34 * s),
          child: const DetailHeader(),
        ),
        SizedBox(height: 42 * s),
        if (snapshot.hasError)
          GagalMuat(
            onCobaLagi: () => setState(() {
              _kos = widget.repository.getById(widget.kosId);
            }),
          )
        else if (kos == null)
          const Center(
            child: Text(
              'Kos tidak ditemukan',
              style: TextStyle(color: Colors.white),
            ),
          )
        else ...[
          FotoKos(foto: kos.foto),
          SizedBox(height: 19 * s),
          Padding(
            padding: sisi,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailInfo(
                  kos: kos,
                  onChat: () => showBelumTersedia(context, 'Chat'),
                ),
                SizedBox(height: 12 * s),
                SewaForm(kosId: kos.id),
                SizedBox(height: 28 * s),
                InfoList(judul: 'Peraturan khusus', butir: kos.peraturan),
                SizedBox(height: 20 * s),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 190 * s,
                      child: InfoList(
                        judul: 'Fasilitas Kamar',
                        butir: kos.fasilitasKamar,
                      ),
                    ),
                    Expanded(
                      child: InfoList(
                        judul: 'Fasilitas Kamar mandi',
                        butir: kos.fasilitasKamarMandi,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 28 * s),
                KabarKosSection(kosId: kos.id, repository: widget.kabar),
                SizedBox(height: 28 * s),
                UlasanSection(kosId: kos.id, repository: widget.ulasan),
                SizedBox(height: 24 * s),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
