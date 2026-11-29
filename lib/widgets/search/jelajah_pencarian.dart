import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../belum_tersedia.dart';
import 'tab_kategori.dart';

const _kategori = [
  (
    judul: 'Kampus',
    populer: [
      'UNAIR', 'ITS', 'UB', 'UT', 'UI', 'UNS', 'UNDIP', 'UGM', 'UNPAD', //
      'UNNES', 'UPN VJ',
    ],
  ),
  (
    judul: 'Area',
    populer: [
      'Yogyakarta', 'Surabaya', 'Malang', 'Medan', 'Semarang', 'Jakarta', //
      'Makassar', 'Bandung', 'Bogor',
    ],
  ),
  (
    judul: 'Stasiun & Halte',
    populer: [
      'Stasiun Gubeng', 'Stasiun Ps. Turi', 'Halte UNAIR', //
      'Stasiun MRT Blok M', 'Halte Monas', 'Halte Cawang Uki',
    ],
  ),
];

const _kota = [
  'Surabaya', 'Jember', 'Bandung', 'Jakarta', 'Semarang', 'Bogor', 'Malang', //
];

/// Halaman awal Search: lokasi, tab kategori, pencarian populer, dan kota.
class JelajahPencarian extends StatefulWidget {
  const JelajahPencarian({
    super.key,
    required this.onCari,
    required this.onLokasi,
  });

  final ValueChanged<String> onCari;
  final VoidCallback onLokasi;

  @override
  State<JelajahPencarian> createState() => _JelajahPencarianState();
}

class _JelajahPencarianState extends State<JelajahPencarian> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final kategori = _kategori[_tab];
    const garis = Divider(height: 1, thickness: 1, color: kDivider);
    final judul = TextStyle(
      color: Colors.white,
      fontFamily: kFontJakarta,
      fontSize: 18.9 * s,
      fontWeight: FontWeight.w700,
    );
    final isi = TextStyle(
      color: Colors.white,
      fontFamily: kFontJakarta,
      fontSize: 18.9 * s,
    );
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _tombolLokasi(s),
        garis,
        TabKategori(
          judul: [for (final k in _kategori) k.judul],
          index: _tab,
          onPilih: (i) => setState(() => _tab = i),
        ),
        garis,
        SizedBox(height: 26 * s),
        garis,
        Padding(
          padding: EdgeInsets.fromLTRB(41 * s, 22 * s, 41 * s, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pencarian popular', style: judul),
              SizedBox(height: 18 * s),
              Wrap(
                spacing: 11 * s,
                runSpacing: 12 * s,
                children: [for (final p in kategori.populer) _chip(p, isi, s)],
              ),
              Center(
                child: TextButton(
                  onPressed: () => showBelumTersedia(context, 'Daftar lengkap'),
                  child: Text(
                    'Show More',
                    style: TextStyle(
                      color: kFieldBorder,
                      fontFamily: kFontJakarta,
                      fontSize: 12.7 * s,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8 * s),
              Text('${kategori.judul} berdasarkan kota', style: judul),
              SizedBox(height: 12 * s),
            ],
          ),
        ),
        // Sementara semua tab mencari berdasarkan nama kota.
        for (final kota in _kota) ...[
          garis,
          InkWell(
            onTap: () => widget.onCari(kota),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 67 * s,
                vertical: 15 * s,
              ),
              child: Row(
                children: [
                  Expanded(child: Text(kota, style: isi)),
                  Icon(Icons.chevron_right, color: Colors.white, size: 22 * s),
                ],
              ),
            ),
          ),
        ],
        garis,
      ],
    );
  }

  Widget _tombolLokasi(double s) => InkWell(
    onTap: widget.onLokasi,
    child: Padding(
      padding: EdgeInsets.all(12 * s),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.my_location, color: kLime, size: 25 * s),
          SizedBox(width: 11 * s),
          Flexible(
            child: Text(
              'Sesuaikan dengan lokasi anda',
              style: TextStyle(
                color: Colors.white,
                fontFamily: kFontPoppins,
                fontSize: 15 * s,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _chip(String label, TextStyle style, double s) {
    final radius = BorderRadius.circular(12 * s);
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: Colors.white54),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: () => widget.onCari(label),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 6 * s),
          child: Text(label, style: style),
        ),
      ),
    );
  }
}
