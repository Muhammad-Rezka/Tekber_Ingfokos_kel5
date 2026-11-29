import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';
import 'belum_tersedia.dart';

/// Pemisah "Or" di antara dua garis.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    const line = Expanded(child: Divider(color: Colors.white, thickness: 1));
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.7 * s),
      child: Row(
        children: [
          line,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12 * s),
            child: Text(
              'Or',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10.6 * s,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          line,
        ],
      ),
    );
  }
}

/// Tombol Gmail, Apple, dan Google.
class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _SocialButton('Gmail', 'assets/icons/gmail.svg', Size(27.5, 21.3)),
        _SocialButton('Apple', 'assets/icons/apple.svg', Size(38.7, 38.7)),
        _SocialButton('Google', 'assets/icons/google.svg', Size(29.7, 29.7)),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String name;
  final String asset;
  final Size iconSize;

  const _SocialButton(this.name, this.asset, this.iconSize);

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(24 * s);
    return Container(
      width: 101.8 * s,
      height: 44.8 * s,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x61D9D9D9),
            blurRadius: 4.2,
            blurStyle: BlurStyle.outer,
          ),
        ],
      ),
      child: Material(
        color: const Color(0x05D9D9D9),
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: () => showBelumTersedia(context, 'Masuk dengan $name'),
          child: Center(
            child: SvgPicture.asset(
              asset,
              width: iconSize.width * s,
              height: iconSize.height * s,
              semanticsLabel: 'Masuk dengan $name',
            ),
          ),
        ),
      ),
    );
  }
}
