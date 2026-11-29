import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';

/// Satu tombol menu bergaris biru pada halaman Profil.
class MenuProfil extends StatelessWidget {
  const MenuProfil({
    super.key,
    required this.ikon,
    required this.label,
    required this.onTap,
    this.ukuranIkon = 27,
  });

  final String ikon;
  final String label;
  final VoidCallback onTap;
  final double ukuranIkon;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(13 * s);
    return Padding(
      padding: EdgeInsets.only(left: 32 * s, right: 50 * s),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: kMenuBlue),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: SizedBox(
            height: 51 * s,
            child: Row(
              children: [
                SizedBox(width: 11 * s),
                Container(
                  width: 31.2 * s,
                  height: 31.2 * s,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: kMenuBlue,
                    borderRadius: BorderRadius.circular(6.2 * s),
                  ),
                  child: SvgPicture.asset(
                    'assets/icons/profil/$ikon.svg',
                    width: ukuranIkon * s,
                    height: ukuranIkon * s,
                  ),
                ),
                SizedBox(width: 12.8 * s),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: kFontJakarta,
                      color: kMenuText,
                      fontSize: 19.95 * s,
                    ),
                  ),
                ),
                Text(
                  '>',
                  style: TextStyle(
                    fontFamily: kFontJakarta,
                    color: Colors.white,
                    fontSize: 17.1 * s,
                  ),
                ),
                SizedBox(width: 24 * s),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Garis pemisah tipis selebar layar.
class GarisProfil extends StatelessWidget {
  const GarisProfil({super.key});

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: kFieldBorder.withValues(alpha: 0.5));
}
