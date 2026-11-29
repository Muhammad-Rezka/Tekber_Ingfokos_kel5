import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/glow_background.dart';
import '../widgets/ingfokos_logo.dart';
import '../widgets/outlined_lime_button.dart';
import 'login_screen.dart';
import 'sign_up_screen.dart';

/// Layar 3: pilihan Log in / Sign Up.
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return GlowBackground(
      showBack: true,
      spots: const [GlowSpot(Alignment(1.4, 1.1), kBlueGlow)],
      child: Column(
        children: [
          const Spacer(flex: 24),
          const IngfokosLogo(),
          SizedBox(height: 74 * s),
          OutlinedLimeButton(
            label: 'Log in',
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const LoginScreen())),
          ),
          SizedBox(height: 26 * s),
          OutlinedLimeButton(
            label: 'Sign Up',
            reversed: true,
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const SignUpScreen())),
          ),
          const Spacer(flex: 30),
        ],
      ),
    );
  }
}
