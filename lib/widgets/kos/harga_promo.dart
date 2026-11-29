import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/format.dart';
import '../../core/theme.dart';

/// Harga diskon pada kartu, dalam satuan desain Figma.
class HargaPromo extends StatelessWidget {
  const HargaPromo({super.key, required this.normal, required this.promo});

  final int normal;
  final int promo;

  @override
  Widget build(BuildContext context) {
    // Baris diperkecil bila angka atau font lebih lebar dari kartu.
    Widget muat(List<Widget> isi) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(mainAxisSize: MainAxisSize.min, children: isi),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        muat([
          SvgPicture.asset('assets/icons/kos/flash.svg', width: 10),
          const SizedBox(width: 2),
          Text(
            'Diskon ${(normal - promo) ~/ 1000}rb',
            style: const TextStyle(
              color: kDiscount,
              fontSize: 6.9,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            formatRupiah(normal),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 6.1,
              decoration: TextDecoration.lineThrough,
              decorationColor: Colors.white,
            ),
          ),
        ]),
        muat([
          Text(
            formatRupiah(promo),
            style: const TextStyle(
              color: kPriceText,
              fontSize: 9.2,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 3),
          const Text(
            '(Bulan Pertama)',
            style: TextStyle(color: Colors.white, fontSize: 4.5),
          ),
        ]),
      ],
    );
  }
}
