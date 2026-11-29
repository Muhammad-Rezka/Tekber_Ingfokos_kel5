import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/kos.dart';
import 'kos_card.dart';

/// Daftar kartu kos yang digeser ke samping.
class KosList extends StatelessWidget {
  const KosList({
    super.key,
    required this.daftar,
    required this.onOpenKos,
    required this.paddingKiri,
  });

  final List<Kos> daftar;
  final ValueChanged<Kos> onOpenKos;

  /// Dalam satuan desain Figma.
  final double paddingKiri;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return SizedBox(
      height: KosCard.designSize.height * s,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(left: paddingKiri * s, right: 23 * s),
        itemCount: daftar.length,
        separatorBuilder: (_, _) => SizedBox(width: 27 * s),
        itemBuilder: (_, i) =>
            KosCard(kos: daftar[i], onTap: () => onOpenKos(daftar[i])),
      ),
    );
  }
}
