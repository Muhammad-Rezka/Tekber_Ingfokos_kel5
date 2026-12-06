import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/profil/daftar_pengajuan.dart';
import '../widgets/profil/halaman_profil.dart';
import '../widgets/profil/tombol_hijau.dart';

/// Daftar pengajuan sewa; tampil keadaan kosong bila belum ada.
class RiwayatPengajuanScreen extends StatelessWidget {
  const RiwayatPengajuanScreen({super.key});

  /// Indeks tab Search pada MainScreen.
  static const _tabSearch = 1;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return HalamanProfil(
      judul: 'Riwayat Pengajuan',
      isi: [DaftarPengajuan(kosong: _kosong(context, s))],
    );
  }

  Widget _kosong(BuildContext context, double s) {
    return Column(
      children: [
        SizedBox(height: 183 * s),
        Center(
          child: Image.asset(
            'assets/images/riwayat_pengajuan_kosong.png',
            width: 291 * s,
            height: 238 * s,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 85 * s),
        Center(
          child: SizedBox(
            width: 370 * s,
            child: Text(
              'Kamu belum booking kost nih, yuk mulai booking kosan yang '
              'kamu inginkan!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: kFontJakarta,
                color: kTextSoft,
                fontSize: 18.2 * s,
                height: 1.0,
              ),
            ),
          ),
        ),
        SizedBox(height: 87 * s),
        Padding(
          padding: EdgeInsets.only(left: 35 * s, right: 35 * s),
          child: TombolHijau(
            label: 'Cari Kos',
            onPressed: () => Navigator.of(context).pop(_tabSearch),
          ),
        ),
      ],
    );
  }
}
