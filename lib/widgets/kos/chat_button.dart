import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';

class ChatButton extends StatelessWidget {
  const ChatButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return IconButton(
      tooltip: 'Chat',
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      icon: SizedBox(
        width: 46.4 * s,
        height: 46 * s,
        child: Stack(
          children: [
            Positioned.fill(
              // Aset di Figma dicerminkan horizontal.
              child: Transform.flip(
                flipX: true,
                child: SvgPicture.asset('assets/icons/kos/chat_button.svg'),
              ),
            ),
            Positioned(
              left: 13 * s,
              top: 14 * s,
              child: SvgPicture.asset(
                'assets/icons/kos/chat_bubble.svg',
                width: 20 * s,
              ),
            ),
            Positioned(
              left: 16.5 * s,
              top: 19 * s,
              child: SvgPicture.asset(
                'assets/icons/kos/chat_lines.svg',
                width: 12.5 * s,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
