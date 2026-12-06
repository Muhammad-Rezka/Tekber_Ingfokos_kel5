import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/profil/daftar_pengajuan.dart';
import '../widgets/profil/halaman_profil.dart';

/// Kos yang pernah atau sedang disewa (pengajuan disetujui atau selesai).
class RiwayatKosScreen extends StatelessWidget {
  const RiwayatKosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(fontFamily: kFontJakarta, color: kTextSoft);
    return HalamanProfil(
      judul: 'Riwayat Kos',
      isi: [
        DaftarPengajuan(
          saring: (p) => p.pernahDisewa,
          kosong: _kosong(s, teks),
        ),
      ],
    );
  }

  Widget _kosong(double s, TextStyle teks) {
    return Column(
      children: [
        SizedBox(height: 152 * s),
        Center(
          child: Image.asset(
            'assets/images/riwayat_kos_kosong.png',
            width: 308 * s,
            height: 208 * s,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 110 * s),
        Text(
          'Belum Ada Kos',
          textAlign: TextAlign.center,
          style: teks.copyWith(fontSize: 31.2 * s, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 17 * s),
        Center(
          child: SizedBox(
            width: 293 * s,
            child: Text(
              'Semua kos yang pernah kamu sewa di Ingfokos nantinya akan '
              'muncul di halaman ini.',
              textAlign: TextAlign.center,
              style: teks.copyWith(fontSize: 18.2 * s, height: 1.0),
            ),
          ),
        ),
      ],
    );
  }
}
