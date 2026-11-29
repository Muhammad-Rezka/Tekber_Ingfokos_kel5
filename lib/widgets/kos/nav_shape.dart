import 'package:flutter/material.dart';

/// Bentuk pil dengan lekukan (path dari Figma, 469 x 115).
class NavShapeClipper extends CustomClipper<Path> {
  const NavShapeClipper({required this.notchOffset});

  /// Geser lekukan dari posisi tab Home.
  final double notchOffset;

  static const _lekukan = <List<double>>[
    [51.45, 0.51, 52.16, 0.69, 53, 1],
    [55.38, 1.89, 56.47, 2.96, 58.5, 4.5],
    [60.34, 5.9, 61.29, 6.82, 63, 8.5],
    [65.08, 10.53, 65.75, 11.68, 67.5, 14],
    [69.25, 16.32, 70.32, 18.04, 72, 20.5],
    [73.65, 22.92, 74.51, 24.35, 76.5, 26.5],
    [78.76, 28.94, 80.3, 30.56, 83, 32.5],
    [85.78, 34.49, 87.34, 35.22, 90.5, 36.5],
    [93.66, 37.78, 95.62, 38.01, 99, 38.5],
    [102.1, 38.95, 103.87, 39.1, 107, 39],
    [110.15, 38.9, 111.95, 38.78, 115, 38],
    [119.15, 36.94, 121.29, 36.14, 125, 34],
    [127.44, 32.59, 128.83, 31.29, 131, 29.5],
    [133.5, 27.44, 135.34, 25.54, 137.5, 22.5],
    [138.82, 20.65, 139.25, 19.4, 140.5, 17.5],
    [142.79, 14, 144.13, 12.03, 147, 9],
    [149.67, 6.19, 152.12, 4.39, 155.5, 2.5],
    [157.87, 1.17, 159.5, 0.5, 162, 0],
  ];

  @override
  Path getClip(Size size) {
    final x = notchOffset;
    final path = Path()
      ..moveTo(469, 57.5)
      ..cubicTo(469, 89.26, 443.26, 115, 411.5, 115)
      ..lineTo(57.5, 115)
      ..cubicTo(25.74, 115, 0, 89.26, 0, 57.5);
    if (x < 8) {
      path.cubicTo(0, 28.02, 22.18, 3.73, 50.76 + x, 0.39);
    } else {
      path
        ..cubicTo(0, 25.74, 25.74, 0, 50, 0)
        ..lineTo(50.76 + x, 0.39);
    }
    for (final c in _lekukan) {
      path.cubicTo(c[0] + x, c[1], c[2] + x, c[3], c[4] + x, c[5]);
    }
    if (162 + x < 411.5) {
      path
        ..lineTo(411.5, 0)
        ..cubicTo(443.26, 0, 469, 25.74, 469, 57.5);
    } else {
      path.cubicTo(450, 3, 469, 28, 469, 57.5);
    }
    return (path..close()).transform(
      Matrix4.diagonal3Values(size.width / 469, size.height / 115, 1).storage,
    );
  }

  @override
  bool shouldReclip(NavShapeClipper old) => old.notchOffset != notchOffset;
}
