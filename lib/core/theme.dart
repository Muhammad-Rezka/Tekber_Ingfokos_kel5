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

const Color kPriceText = Color(0xFFE5FFAE);
const Color kDiscount = Color(0xFFFD4801);
const Color kTextSoft = Color(0xFFD9D9D9);
const Color kBadgeBorder = Color(0xFFB2B0B0);
const Color kSearchFill = Color(0xFFD9D9D9);
const Color kDealsTop = Color(0xFF001241);
const Color kDealsBottom = Color(0x004285F4);
const Color kFieldFill = Color(0xFFF6F6F6);
const Color kFieldBorder = Color(0xFF8E8E8E);
const Color kOnLime = Color(0xFF2D4103);
const Color kInk = Color(0xFF303030);
const Color kDurationInk = Color(0xFF4A4A4A);
const Color kCalendarGrid = Color(0xFFF4F4F4);
const Color kCalendarOther = Color(0xFFD9D9D9);
const Color kCalendarButton = Color(0xFF3C72DC);
const Color kNavTop = Color(0xFFAAA8A8);
const Color kDivider = Color(0x40FFFFFF);

// Halaman Profil
const Color kMenuBlue = Color(0xFFB3C9FF);
const Color kMenuText = Color(0xFFCBCBCB);
const Color kLimeDeep = Color(0xFF527704);
const Color kCardBorder = Color(0xFF4A4A4A);
const Color kSwitchDisabled = Color(0xADDFDFDD);

// Halaman Matchmaking
const Color kMatchGlow = Color(0xFF8A6A9A);
const Color kMatchUngu = Color(0xFF451D58);
const Color kMatchTeks = Color(0xFF3C005B);

const double kRadiusField = 5.3;
const double kRadiusCard = 8.7;
const double kRadiusDeals = 27;
const double kRadiusSearch = 34;
const double kRadiusCalendar = 13.8;

// ---------- Font (didaftarkan di pubspec.yaml) ----------
const String kFontGeist = 'Geist'; // font utama
const String kFontJakarta = 'PlusJakartaSans'; // label & input form
const String kFontPoppins = 'Poppins'; // kartu & detail kos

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
