import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';

/// Tampilan kolom pencarian; mengetuknya membuka halaman Search.
class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(kRadiusSearch * s);
    return Semantics(
      button: true,
      child: Material(
        color: kSearchFill,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: SizedBox(
            width: 333 * s,
            height: 47 * s,
            child: Row(
              children: [
                SizedBox(width: 19 * s),
                SvgPicture.asset(
                  'assets/icons/kos/search_field.svg',
                  width: 25 * s,
                ),
                SizedBox(width: 6 * s),
                Text(
                  'Search',
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: kFontJakarta,
                    fontSize: 15 * s,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
