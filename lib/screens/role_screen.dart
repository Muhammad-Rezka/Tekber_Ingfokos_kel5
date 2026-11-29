import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/back_circle_button.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/glow_background.dart';
import '../widgets/outlined_lime_button.dart';
import 'main_screen.dart';

/// Layar pilih peran setelah Sign Up.
class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final top = 74.9 * s - MediaQuery.paddingOf(context).top;
    return GlowBackground(
      spots: const [
        GlowSpot(Alignment(1.2, -1.07), kOrangeGlow),
        GlowSpot(Alignment(-1.0, 1.08), kBlueGlow),
      ],
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: top < 8 ? 8 : top),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 47.8 * s),
                // Setelah Sign Up tidak ada halaman sebelumnya.
                child: Visibility.maintain(
                  visible: Navigator.of(context).canPop(),
                  child: const BackCircleButton(),
                ),
              ),
            ),
            SizedBox(height: 221 * s),
            Text(
              'Choose your role !',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 35.7 * s,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 38 * s),
            OutlinedLimeButton(
              label: 'User',
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const MainScreen()),
                (_) => false,
              ),
            ),
            SizedBox(height: 26.5 * s),
            OutlinedLimeButton(
              label: 'Owner',
              reversed: true,
              onPressed: () => showBelumTersedia(context, 'Halaman pemilik'),
            ),
            SizedBox(height: 24 * s),
          ],
        ),
      ),
    );
  }
}
