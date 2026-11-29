import 'dart:async';

import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/auth_repository.dart';
import '../widgets/glow_background.dart';
import '../widgets/ingfokos_logo.dart';
import 'main_screen.dart';
import 'welcome_screen.dart';

/// Layar 1: splash 2 detik, lalu ke Beranda bila sudah masuk, jika tidak Welcome.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      final tujuan = const AuthRepository().sudahMasuk
          ? const MainScreen()
          : const WelcomeScreen();
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, _, _) => tujuan,
          transitionsBuilder: (_, anim, _, child) =>
              FadeTransition(opacity: anim, child: child),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const GlowBackground(
      spots: [
        GlowSpot(Alignment(-1.2, -1.1), kBlueGlow),
        GlowSpot(Alignment(1.0, 1.2), kOrangeGlow),
      ],
      child: Center(child: IngfokosLogo()),
    );
  }
}
