import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/kos.dart';
import 'kos_list.dart';

class DealsSection extends StatelessWidget {
  const DealsSection({
    super.key,
    required this.daftar,
    required this.onOpenKos,
  });

  final List<Kos> daftar;
  final ValueChanged<Kos> onOpenKos;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(kRadiusDeals * s);
    return Container(
      // Sama dengan banner Matchmaking, supaya kotak berada di tengah.
      margin: EdgeInsets.symmetric(horizontal: 36 * s),
      padding: EdgeInsets.only(top: 10 * s, bottom: 18 * s),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [kDealsTop, kDealsBottom],
        ),
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 23 * s, bottom: 12 * s),
            child: Text(
              'Ingfo Deals !',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23 * s,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
              ),
            ),
          ),
          KosList(daftar: daftar, onOpenKos: onOpenKos, paddingKiri: 23),
        ],
      ),
    );
  }
}
