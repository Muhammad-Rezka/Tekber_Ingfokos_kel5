import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';

/// Kolom pencarian yang bisa diketik. Tampilannya sama dengan SearchField.
class KolomCari extends StatelessWidget {
  const KolomCari({super.key, required this.controller, required this.onCari});

  final TextEditingController controller;
  final ValueChanged<String> onCari;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final style = TextStyle(
      color: Colors.black,
      fontFamily: kFontJakarta,
      fontSize: 15 * s,
    );
    return Container(
      height: 47 * s,
      padding: EdgeInsets.only(left: 19 * s, right: 19 * s),
      decoration: BoxDecoration(
        color: kSearchFill,
        borderRadius: BorderRadius.circular(kRadiusSearch * s),
      ),
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/kos/search_field.svg', width: 25 * s),
          SizedBox(width: 6 * s),
          Expanded(
            child: TextField(
              controller: controller,
              onSubmitted: onCari,
              textInputAction: TextInputAction.search,
              style: style,
              cursorColor: Colors.black,
              decoration: InputDecoration.collapsed(
                hintText: 'Search',
                hintStyle: style,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
