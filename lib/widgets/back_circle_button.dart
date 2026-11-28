import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';

/// Tombol kembali bulat hijau.
class BackCircleButton extends StatelessWidget {
  const BackCircleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return IconButton(
      tooltip: 'Kembali',
      padding: EdgeInsets.zero,
      onPressed: () => Navigator.of(context).maybePop(),
      icon: SizedBox(
        width: 59.4 * s,
        height: 59 * s,
        // Aset di Figma dicerminkan horizontal.
        child: Transform.flip(
          flipX: true,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset('assets/icons/back_circle.svg'),
              SvgPicture.asset(
                'assets/icons/back_arrow.svg',
                width: 19.4 * s,
                height: 12.5 * s,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
