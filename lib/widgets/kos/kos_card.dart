import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../models/kos.dart';
import 'gambar_kos.dart';
import 'harga_promo.dart';
import 'kos_badge.dart';

/// Kartu kos. Disusun pada ukuran desain lalu diskalakan ke layar.
class KosCard extends StatelessWidget {
  const KosCard({super.key, required this.kos, required this.onTap});

  static const designSize = Size(163, 222);

  final Kos kos;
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
          // Ukuran teks mengikuti skala kartu agar tidak meluap.
          child: MediaQuery.withNoTextScaling(child: _isi()),
        ),
      ),
    );
  }

  Widget _isi() {
    const teks = TextStyle(
      color: Colors.white,
      fontFamily: kFontPoppins,
      height: 1.3,
    );
    Widget baris(double top, Widget child) =>
        Positioned(left: 8, right: 6, top: top, child: child);
    Widget satuBaris(String isi, double ukuran, [FontWeight? tebal]) => Text(
      isi,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: ukuran, fontWeight: tebal),
    );
    final promo = kos.hargaPromo;

    return Material(
      color: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(kRadiusCard),
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.3),
              Colors.white.withValues(alpha: 0.04),
            ],
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: DefaultTextStyle(
            style: teks,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: 117,
                  child: GambarKos(kos.foto.firstOrNull),
                ),
                Positioned(
                  left: 7.5,
                  top: 122.5,
                  child: KosBadge(
                    label: kos.jenis.label,
                    width: 41,
                    height: 16,
                    fontSize: 8,
                  ),
                ),
                Positioned(
                  left: 54.5,
                  top: 122.5,
                  child: KosBadge(
                    label: '${kos.kapasitas} Orang',
                    width: 41,
                    height: 16,
                    fontSize: 8,
                  ),
                ),
                Positioned(
                  left: 101,
                  top: 125,
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/kos/star_green.svg',
                        width: 8,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        kos.rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 8),
                      ),
                    ],
                  ),
                ),
                baris(144, satuBaris(kos.nama, 8.1, FontWeight.w600)),
                baris(155, satuBaris(kos.daerah, 7.5)),
                baris(167, satuBaris(kos.ringkasanFasilitas, 5.8)),
                if (promo != null)
                  baris(182, HargaPromo(normal: kos.hargaBulanan, promo: promo))
                else ...[
                  if (kos.sisaKamar != null)
                    baris(
                      190,
                      Text(
                        'Sisa ${kos.sisaKamar} Kamar',
                        style: const TextStyle(
                          fontSize: 7,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  baris(
                    199,
                    Text.rich(
                      TextSpan(
                        text: formatRupiah(kos.hargaBulanan),
                        style: const TextStyle(
                          color: kPriceText,
                          fontSize: 9.3,
                          fontWeight: FontWeight.w600,
                        ),
                        children: const [
                          TextSpan(
                            text: '/bulan',
                            style: TextStyle(fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
