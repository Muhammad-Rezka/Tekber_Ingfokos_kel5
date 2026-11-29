import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Kotak isian pada form sewa (tanggal dan durasi).
class KolomSewa extends StatelessWidget {
  const KolomSewa({
    super.key,
    required this.teks,
    required this.ikon,
    required this.width,
    required this.onTap,
  });

  final String teks;
  final Widget ikon;

  /// Dalam satuan desain Figma.
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(kRadiusField * s);
    return Semantics(
      button: true,
      child: Material(
        color: kFieldFill,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: kFieldBorder, width: 0.7),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: SizedBox(
            width: width * s,
            height: 33 * s,
            child: Padding(
              padding: EdgeInsets.only(left: 12 * s, right: 8 * s),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      teks,
                      maxLines: 1,
                      style: TextStyle(
                        color: kFieldBorder,
                        fontFamily: kFontPoppins,
                        fontSize: 9.9 * s,
                      ),
                    ),
                  ),
                  ikon,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
