import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';

/// Judul diikuti daftar butir berikon (peraturan atau fasilitas).
class InfoList extends StatelessWidget {
  const InfoList({super.key, required this.judul, required this.butir});

  static const _ikon = {
    'Boleh pasutri': 'couple',
    'Tidak boleh bawa anak kecil': 'child',
    'AC': 'ac',
    'Meja': 'table',
    'Kursi': 'chair',
    'Kasur': 'bed',
    'TV': 'tv',
    'K. Mandi Dalam': 'bathtub',
    'Water Heater': 'water_heater',
    'Kloset Duduk': 'toilet',
  };

  final String judul;
  final List<String> butir;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            judul,
            style: TextStyle(
              color: Colors.white,
              fontFamily: kFontPoppins,
              fontSize: 17.8 * s,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: 4 * s),
        for (final isi in butir)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 4.8 * s),
            child: Row(
              children: [
                _gambar(isi, 17.8 * s),
                SizedBox(width: 7 * s),
                Expanded(
                  child: Text(
                    isi,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: kFontPoppins,
                      fontSize: 11.9 * s,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _gambar(String isi, double ukuran) {
    final nama = isi.startsWith('Tipe ini') ? 'room_capacity' : _ikon[isi];
    if (nama == null) {
      return Icon(
        Icons.check_circle_outline,
        color: Colors.white,
        size: ukuran,
      );
    }
    return SvgPicture.asset(
      'assets/icons/kos/$nama.svg',
      width: ukuran,
      height: ukuran,
    );
  }
}
