import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Chip outline putih; terpilih berubah jadi lime.
/// Ukuran dalam satuan desain Figma (dikali skala layar).
class ChipPilihan extends StatelessWidget {
  const ChipPilihan({
    super.key,
    required this.label,
    required this.dipilih,
    required this.onTap,
    this.lebar,
    this.tinggi = 33,
    this.fontSize = 17.7,
    this.ikon,
  });

  final String label;
  final bool dipilih;

  /// null: chip hanya hiasan.
  final VoidCallback? onTap;

  /// null: lebar mengikuti teks.
  final double? lebar;
  final double tinggi;
  final double fontSize;
  final IconData? ikon;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(10 * s);
    final warnaTeks = dipilih ? Colors.black : Colors.white;
    return Semantics(
      button: onTap != null,
      selected: dipilih,
      child: Material(
        color: dipilih ? kLime : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: dipilih ? kLime : Colors.white),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Container(
            width: lebar == null ? null : lebar! * s,
            height: tinggi * s,
            padding: EdgeInsets.symmetric(horizontal: fontSize * s),
            // widthFactor 1: tanpa lebar tetap, chip selebar isinya saja.
            child: Center(
              widthFactor: lebar == null ? 1 : null,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (ikon != null) ...[
                    Icon(ikon, color: warnaTeks, size: fontSize * 1.2 * s),
                    SizedBox(width: 5 * s),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        color: warnaTeks,
                        fontFamily: kFontGeist,
                        fontSize: fontSize * s,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Judul grup, keterangan opsional, lalu deretan chip.
class GrupPilihan extends StatelessWidget {
  const GrupPilihan({
    super.key,
    required this.judul,
    required this.pilihan,
    this.keterangan,
  });

  final String judul;
  final String? keterangan;
  final List<Widget> pilihan;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Padding(
      padding: EdgeInsets.only(top: 18 * s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            judul,
            style: TextStyle(
              color: Colors.white,
              fontFamily: kFontGeist,
              fontSize: 17.7 * s,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (keterangan != null) ...[
            SizedBox(height: 4 * s),
            Text(
              keterangan!,
              style: TextStyle(
                color: Colors.white,
                fontFamily: kFontPoppins,
                fontSize: 11 * s,
              ),
            ),
          ],
          SizedBox(height: 10 * s),
          Wrap(spacing: 11 * s, runSpacing: 9 * s, children: pilihan),
        ],
      ),
    );
  }
}
