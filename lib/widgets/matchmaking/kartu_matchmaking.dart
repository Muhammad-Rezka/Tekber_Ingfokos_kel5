import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../models/kos.dart';
import '../kos/gambar_kos.dart';
import '../kos/kos_badge.dart';

/// Kartu kos besar di hasil Matchmaking, dengan dua kartu bertumpuk di
/// belakangnya. Disusun pada ukuran desain lalu diskalakan ke layar.
class KartuMatchmaking extends StatelessWidget {
  const KartuMatchmaking({
    super.key,
    required this.kos,
    required this.rincian,
    required this.onTap,
  });

  static const designSize = Size(324, 475);

  /// Jarak kartu depan dari atas tumpukan.
  static const _atas = 35.0;

  final Kos kos;

  /// Pilihan pengguna: true jika dipenuhi kos (Plus), false jika tidak (Minus).
  final Map<String, bool> rincian;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return SizedBox(
      width: designSize.width * s,
      height: designSize.height * s,
      child: FittedBox(
        child: SizedBox.fromSize(
          size: designSize,
          child: MediaQuery.withNoTextScaling(child: _isi()),
        ),
      ),
    );
  }

  Widget _isi() {
    const belakang = 'assets/icons/mm_kartu_belakang.svg';
    Widget teks(String isi, double ukuran, [FontWeight? tebal, Color? warna]) =>
        Text(
          isi,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: warna ?? Colors.white,
            fontFamily: kFontPoppins,
            fontSize: ukuran,
            fontWeight: tebal,
          ),
        );
    Widget di(double top, double left, Widget child, {double? right}) =>
        Positioned(top: _atas + top, left: left, right: right, child: child);
    final plus = [
      for (final e in rincian.entries)
        if (e.value) e.key,
    ];
    final minus = [
      for (final e in rincian.entries)
        if (!e.value) e.key,
    ];

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: 0,
          left: 0,
          child: SvgPicture.asset(belakang, width: 324, height: 440),
        ),
        Positioned(
          top: 16,
          left: 0,
          child: SvgPicture.asset(belakang, width: 324, height: 440),
        ),
        // Aset kartu depan punya ruang bayangan di sekelilingnya.
        Positioned(
          top: _atas - 4.04,
          left: -5.19,
          child: SvgPicture.asset(
            'assets/icons/mm_kartu_depan.svg',
            width: 334.38,
            height: 450.38,
          ),
        ),
        Positioned(
          top: _atas,
          left: 0,
          right: 0,
          height: 208,
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(kRadiusCard),
            ),
            child: GambarKos(kos.foto.firstOrNull),
          ),
        ),
        di(
          217,
          15,
          KosBadge(
            label: kos.jenis.label,
            width: 81.6,
            height: 28.8,
            fontSize: 14,
          ),
        ),
        di(
          217,
          108,
          KosBadge(
            label: '${kos.kapasitas} Orang',
            width: 81.6,
            height: 28.8,
            fontSize: 14,
          ),
        ),
        di(
          222,
          203,
          Row(
            children: [
              SvgPicture.asset('assets/icons/kos/star_green.svg', width: 17.6),
              const SizedBox(width: 3),
              teks(kos.rating.toStringAsFixed(1), 14),
            ],
          ),
        ),
        di(254, 17, teks(kos.nama, 14, FontWeight.w600), right: 15),
        di(274, 17, teks(kos.daerah, 10), right: 15),
        di(
          288,
          15,
          teks(
            formatRupiah(kos.hargaPromo ?? kos.hargaBulanan),
            16,
            FontWeight.w600,
            kPriceText,
          ),
        ),
        if (plus.isNotEmpty) ...[
          di(319, 16, teks('Plus', 11)),
          di(343, 17, _daftarChip(plus, 150)),
        ],
        if (minus.isNotEmpty) ...[
          di(319, 180, teks('Minus', 11)),
          di(343, 180, _daftarChip(minus, 130)),
        ],
        Positioned.fill(
          top: _atas,
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(kRadiusCard),
            child: InkWell(
              key: const Key('kartu-matchmaking'),
              borderRadius: BorderRadius.circular(kRadiusCard),
              onTap: onTap,
            ),
          ),
        ),
      ],
    );
  }

  /// Chip kecil Plus/Minus; yang tidak muat dipotong.
  Widget _daftarChip(List<String> label, double lebar) => SizedBox(
    width: lebar,
    height: 82,
    child: ClipRect(
      child: Wrap(
        spacing: 6,
        runSpacing: 8,
        children: [
          for (final l in label)
            Container(
              constraints: BoxConstraints(maxWidth: lebar),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                l,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: kFontGeist,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
