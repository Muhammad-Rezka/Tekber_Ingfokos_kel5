import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../back_circle_button.dart';

class DetailHeader extends StatelessWidget {
  const DetailHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Row(
      children: [
        const BackCircleButton(),
        SizedBox(width: 14 * s),
        Text(
          'Detail Kos',
          style: TextStyle(
            color: Colors.white,
            fontFamily: kFontJakarta,
            fontSize: 23.2 * s,
            fontWeight: FontWeight.w700,
            decoration: TextDecoration.underline,
            decorationColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
