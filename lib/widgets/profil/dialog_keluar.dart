import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Pop-up "Keluar dari akun?". Hasilnya true jika pengguna memilih Log Out.
Future<bool> tanyaKeluar(BuildContext context) async {
  final keluar = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Tutup',
    barrierColor: Colors.transparent,
    pageBuilder: (_, _, _) => const _DialogKeluar(),
  );
  return keluar ?? false;
}

class _DialogKeluar extends StatelessWidget {
  const _DialogKeluar();

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(fontFamily: kFontJakarta, color: Colors.white);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4.2, sigmaY: 4.2),
      child: ColoredBox(
        color: kSearchFill.withValues(alpha: 0.05),
        child: Align(
          alignment: const Alignment(0, 0.14),
          child: Material(
            type: MaterialType.transparency,
            child: Container(
              width: 389 * s,
              padding: EdgeInsets.only(top: 29 * s, bottom: 42 * s),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36.3 * s),
                border: Border.all(color: Colors.white, width: 0.77),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: 0.35),
                    const Color(0x00999999),
                  ],
                  stops: const [0.2, 0.89],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Keluar dari akun?',
                    style: teks.copyWith(
                      fontSize: 28.6 * s,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 12 * s),
                  Container(
                    height: 0.77,
                    color: Colors.white.withValues(alpha: 0.62),
                  ),
                  SizedBox(height: 9 * s),
                  Text(
                    'Anda akan keluar dari sesi saat ini.',
                    style: teks.copyWith(fontSize: 15.6 * s),
                  ),
                  SizedBox(height: 25 * s),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _TombolPil(
                        label: 'Batal',
                        width: 103.8,
                        onTap: () => Navigator.of(context).pop(false),
                      ),
                      SizedBox(width: 50 * s),
                      _TombolPil(
                        label: 'Log Out',
                        width: 139,
                        onTap: () => Navigator.of(context).pop(true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TombolPil extends StatelessWidget {
  const _TombolPil({
    required this.label,
    required this.width,
    required this.onTap,
  });

  final String label;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    const bentuk = StadiumBorder(
      side: BorderSide(color: Color(0xCCFFFFFF), width: 0.8),
    );
    return Material(
      color: Colors.transparent,
      shape: bentuk,
      child: InkWell(
        customBorder: bentuk,
        onTap: onTap,
        child: SizedBox(
          width: width * s,
          height: 36.5 * s,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: kFontJakarta,
                color: const Color(0xFFF7F7F7),
                fontSize: 26.5 * s,
                height: 1.1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
