import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../data/kabar_kos_repository.dart';
import '../../models/kabar_kos.dart';
import '../gagal_muat.dart';

/// Kabar terbaru satu kos, terbaru di atas.
class KabarKosSection extends StatefulWidget {
  const KabarKosSection({
    super.key,
    required this.kosId,
    this.repository = const KabarKosRepository(),
  });

  final String kosId;
  final KabarKosRepository repository;

  @override
  State<KabarKosSection> createState() => _KabarKosSectionState();
}

class _KabarKosSectionState extends State<KabarKosSection> {
  late Future<List<KabarKos>> _kabar = widget.repository.getByKos(
    widget.kosId,
  );

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(
      color: Colors.white,
      fontFamily: kFontPoppins,
      fontSize: 11.9 * s,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Kabar terbaru',
          style: teks.copyWith(fontSize: 17.8 * s, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 6 * s),
        FutureBuilder(
          future: _kabar,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const LinearProgressIndicator(color: kLime);
            }
            final daftar = snapshot.data;
            if (daftar == null) {
              return GagalMuat(
                onCobaLagi: () => setState(() {
                  _kabar = widget.repository.getByKos(widget.kosId);
                }),
              );
            }
            if (daftar.isEmpty) {
              return Text('Belum ada kabar terbaru', style: teks);
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final k in daftar)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.8 * s),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formatTanggalPanjang(k.waktu.toLocal()),
                          style: teks.copyWith(
                            color: kTextSoft,
                            fontSize: 10 * s,
                          ),
                        ),
                        Text(k.isi, style: teks),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
