import 'dart:math' as math;

import 'package:flutter/material.dart';

// ---------- Palet warna Ingfokos ----------
const Color kBackground = Color(0xFF1E1E1E);
const Color kLime = Color(0xFFACFD04);
const Color kLimeDark = Color(0xFF5E9E00);
const Color kBlueGlow = Color(0xFF4A6AB0);
const Color kOrangeGlow = Color(0xFFA63A0C);
const Color kButtonFill = Color(0xFF444343);
const Color kError = Color(0xFFFF8A80);

// ---------- Font (didaftarkan di pubspec.yaml) ----------
const String kFontGeist = 'Geist'; // font utama
const String kFontJakarta = 'PlusJakartaSans'; // label & input form

// Ukuran frame desain di Figma (iPhone 16 Pro Max).
const double kDesignWidth = 440;
const double kDesignHeight = 956;
// Lebar maksimal konten (supaya di layar laptop tetap seperti HP).
const double kMaxContentWidth = 480;

/// Faktor skala: 1.0 = ukuran persis seperti di Figma.
/// Semua ukuran di UI dikali nilai ini supaya proporsional di semua layar.
double uiScale(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final w = math.min(size.width, kMaxContentWidth);
  final s = math.min(w / kDesignWidth, size.height / kDesignHeight);
  return s.clamp(0.6, 1.2).toDouble();
}
