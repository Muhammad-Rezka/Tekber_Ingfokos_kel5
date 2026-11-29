import 'package:flutter/material.dart';

class KosBadge extends StatelessWidget {
  const KosBadge({
    super.key,
    required this.label,
    required this.width,
    required this.height,
    required this.fontSize,
    this.borderColor = Colors.white,
    this.textColor = Colors.white,
  });

  final String label;
  final double width;
  final double height;
  final double fontSize;
  final Color borderColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: height / 30),
        borderRadius: BorderRadius.circular(height * 0.16),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: TextStyle(
          color: textColor,
          fontFamily: 'Poppins',
          fontSize: fontSize,
        ),
      ),
    );
  }
}
