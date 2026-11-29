import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/kos.dart';
import '../kos/kos_card.dart';

/// Hasil pencarian dalam grid 2 kolom.
class HasilPencarian extends StatelessWidget {
  const HasilPencarian({
    super.key,
    required this.hasil,
    required this.onOpenKos,
    required this.onCobaLagi,
  });

  final Future<List<Kos>> hasil;
  final ValueChanged<Kos> onOpenKos;
  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(
      color: Colors.white,
      fontFamily: kFontJakarta,
      fontSize: 13.7 * s,
    );
    return FutureBuilder<List<Kos>>(
      future: hasil,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator(color: kLime));
        }
        if (snapshot.hasError) {
          return Center(
            child: TextButton(
              onPressed: onCobaLagi,
              child: Text('Gagal memuat. Coba lagi', style: teks),
            ),
          );
        }
        final daftar = snapshot.data ?? const <Kos>[];
        final sisi = 43 * s;
        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(sisi, 18 * s, sisi, 14 * s),
              sliver: SliverToBoxAdapter(
                child: Text(
                  daftar.isEmpty
                      ? 'Kos tidak ditemukan. Coba kata kunci atau filter lain.'
                      : 'Ditemukan ${daftar.length} Kecocokan',
                  style: teks,
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(sisi, 0, sisi, 16 * s),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: KosCard.designSize.aspectRatio,
                  crossAxisSpacing: 27 * s,
                  mainAxisSpacing: 17 * s,
                ),
                itemCount: daftar.length,
                itemBuilder: (_, i) =>
                    KosCard(kos: daftar[i], onTap: () => onOpenKos(daftar[i])),
              ),
            ),
          ],
        );
      },
    );
  }
}
