import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Pesan gagal memuat yang bisa diketuk untuk mencoba lagi.
class GagalMuat extends StatelessWidget {
  const GagalMuat({super.key, required this.onCobaLagi});

  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: onCobaLagi,
        child: Text(
          'Gagal memuat. Coba lagi',
          style: TextStyle(
            color: Colors.white,
            fontFamily: kFontJakarta,
            fontSize: 13.7 * uiScale(context),
          ),
        ),
      ),
    );
  }
}
