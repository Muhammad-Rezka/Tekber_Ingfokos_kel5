import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';
import '../../models/durasi_sewa.dart';

/// Isi pop-up pilihan durasi sewa.
class DurasiMenu extends StatelessWidget {
  const DurasiMenu({
    super.key,
    required this.width,
    required this.onPilih,
    required this.onTutup,
  });

  final double width;
  final ValueChanged<DurasiSewa> onPilih;
  final VoidCallback onTutup;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: width * 459 / 240,
      child: FittedBox(
        child: SizedBox(
          width: 240,
          height: 459,
          child: Material(
            color: Colors.white,
            elevation: 6,
            borderRadius: BorderRadius.circular(30),
            child: MediaQuery.withNoTextScaling(
              child: Stack(
                children: [
                  Positioned(
                    right: 6,
                    top: 9,
                    child: IconButton(
                      tooltip: 'Tutup pilihan durasi',
                      onPressed: onTutup,
                      icon: RotatedBox(
                        quarterTurns: 3,
                        child: SvgPicture.asset(
                          'assets/icons/kos/chevron_down.svg',
                          width: 21,
                        ),
                      ),
                    ),
                  ),
                  for (final (i, durasi) in DurasiSewa.values.indexed)
                    Positioned(
                      left: 37,
                      top: 58 + 75.0 * i,
                      width: 163,
                      height: 59,
                      child: OutlinedButton(
                        onPressed: () => onPilih(durasi),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kDurationInk,
                          side: const BorderSide(color: kDurationInk, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: kFontPoppins,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        child: Text(durasi.label),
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
