import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Logo Ingfokos (ikon + tulisan), ukurannya ikut skala layar.
class IngfokosLogo extends StatelessWidget {
  const IngfokosLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 135 * s,
          height: 130 * s,
          child: const CustomPaint(painter: _LogoPainter()),
        ),
        SizedBox(height: 4 * s),
        Text(
          'Ingfokos',
          style: TextStyle(
            color: Colors.white,
            fontSize: 54 * s,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

/// Menggambar ikon: kepala (oval) + badan huruf "A" dengan klip kertas.
class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / 100;
    final h = size.height / 100;

    final lime = Paint()
      ..color = kLime
      ..isAntiAlias = true;

    // Kepala
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(50 * w, 11 * h),
        width: 26 * w,
        height: 21 * h,
      ),
      lime,
    );

    // Badan "A" (stroke tebal dengan ujung bulat)
    final body = Paint()
      ..color = kLime
      ..style = PaintingStyle.stroke
      ..strokeWidth = 26 * w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(20 * w, 82 * h)
        ..lineTo(50 * w, 42 * h)
        ..lineTo(80 * w, 82 * h),
      body,
    );

    // Klip kertas (potongan gelap di dalam "A")
    final clip = Paint()
      ..color = kBackground
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.5 * w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(27 * w, 86 * h)
        ..lineTo(46 * w, 59 * h)
        ..quadraticBezierTo(53 * w, 49 * h, 60 * w, 59 * h)
        ..lineTo(67 * w, 70 * h),
      clip,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
