import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Tombol abu-abu dengan border gradien hijau lime.
/// Ukuran dalam satuan desain Figma (dikali skala layar).
class OutlinedLimeButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final double fontSize;
  final FontWeight fontWeight;

  /// true: sisi terang gradien ada di kiri.
  final bool reversed;

  const OutlinedLimeButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width = 242.5,
    this.height = 69.7,
    this.fontSize = 27.9,
    this.fontWeight = FontWeight.w700,
    this.reversed = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(27 * s);
    return Container(
      width: width * s,
      height: height * s,
      padding: EdgeInsets.all(2 * s),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: reversed ? [kLime, kLimeDark] : [kLimeDark, kLime],
        ),
      ),
      child: Material(
        color: kButtonFill,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onPressed,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: fontSize * s,
                fontWeight: fontWeight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
