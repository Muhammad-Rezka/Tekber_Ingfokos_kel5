import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../models/kos.dart';
import 'kos_badge.dart';

/// Badge, nama, lokasi, tautan chat, dan harga.
class DetailInfo extends StatelessWidget {
  const DetailInfo({super.key, required this.kos, required this.onChat});

  final Kos kos;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    TextStyle poppins(double ukuran, {Color color = Colors.white}) =>
        TextStyle(color: color, fontFamily: kFontPoppins, fontSize: ukuran * s);
    Widget badge(String label) => KosBadge(
      label: label,
      width: 81 * s,
      height: 32 * s,
      fontSize: 14 * s,
      borderColor: kBadgeBorder,
      textColor: kTextSoft,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            badge(kos.jenis.label),
            SizedBox(width: 11 * s),
            badge('${kos.kapasitas} Orang'),
            SizedBox(width: 16 * s),
            SvgPicture.asset('assets/icons/kos/star_orange.svg', width: 18 * s),
            SizedBox(width: 5 * s),
            Text(
              kos.rating.toStringAsFixed(1),
              style: poppins(14, color: kTextSoft),
            ),
          ],
        ),
        SizedBox(height: 18 * s),
        Text(
          kos.nama,
          style: poppins(21.1)
              .copyWith(fontWeight: FontWeight.w600, height: 1.05),
        ),
        SizedBox(height: 11 * s),
        Row(
          children: [
            SvgPicture.asset('assets/icons/kos/location.svg', width: 14 * s),
            SizedBox(width: 3 * s),
            Expanded(child: Text(kos.lokasi, style: poppins(13.2))),
          ],
        ),
        InkWell(
          onTap: onChat,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6 * s),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/icons/kos/chat_owner.svg',
                  width: 15 * s,
                ),
                SizedBox(width: 5 * s),
                Text('Chat dengan pemilik', style: poppins(10.6, color: kLime)),
              ],
            ),
          ),
        ),
        SizedBox(height: 7 * s),
        Text.rich(
          TextSpan(
            text: formatRupiah(kos.hargaBulanan),
            style: poppins(21.1).copyWith(fontWeight: FontWeight.w600),
            children: [TextSpan(text: '/bulan', style: poppins(13.2))],
          ),
        ),
      ],
    );
  }
}
