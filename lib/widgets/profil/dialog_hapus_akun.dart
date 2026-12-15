import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Merah lembut untuk aksi yang tidak bisa dibatalkan.
const kHapusAkun = Color(0xFFFF5A5F);

/// Pop-up "Hapus akun?". Hasilnya true jika pengguna memilih Hapus.
Future<bool> tanyaHapusAkun(BuildContext context) async {
  final hapus = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Tutup',
    barrierColor: Colors.transparent,
    pageBuilder: (_, _, _) => const _DialogHapusAkun(),
  );
  return hapus ?? false;
}

class _DialogHapusAkun extends StatelessWidget {
  const _DialogHapusAkun();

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
              padding: EdgeInsets.fromLTRB(24 * s, 29 * s, 24 * s, 36 * s),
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
                    'Hapus akun?',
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
                  SizedBox(height: 12 * s),
                  Text(
                    'Apakah kamu yakin ingin menghapus akun ini? '
                    'Profil dan data akunmu akan dihapus permanen dan '
                    'tidak bisa dikembalikan.',
                    textAlign: TextAlign.center,
                    style: teks.copyWith(fontSize: 15.6 * s, height: 1.35),
                  ),
                  SizedBox(height: 25 * s),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _TombolPil(
                        label: 'Batal',
                        width: 103.8,
                        warna: const Color(0xFFF7F7F7),
                        onTap: () => Navigator.of(context).pop(false),
                      ),
                      SizedBox(width: 40 * s),
                      _TombolPil(
                        label: 'Hapus',
                        width: 139,
                        warna: kHapusAkun,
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
    required this.warna,
    required this.onTap,
  });

  final String label;
  final double width;
  final Color warna;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final bentuk = StadiumBorder(side: BorderSide(color: warna, width: 0.8));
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
                color: warna,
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
