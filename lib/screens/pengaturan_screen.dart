import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';
import '../data/profil_repository.dart';
import '../models/privasi.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/profil/halaman_profil.dart';
import '../widgets/profil/saklar_privasi.dart';

/// Pengaturan privasi data yang terlihat oleh pemilik kos.
class PengaturanScreen extends StatefulWidget {
  const PengaturanScreen({
    super.key,
    this.repository = const ProfilRepository(),
  });

  final ProfilRepository repository;

  @override
  State<PengaturanScreen> createState() => _PengaturanScreenState();
}

class _PengaturanScreenState extends State<PengaturanScreen> {
  Map<Privasi, bool> _privasi = {};

  @override
  void initState() {
    super.initState();
    widget.repository.getPrivasi().then((p) {
      if (mounted) setState(() => _privasi = p);
    });
  }

  void _ubah(Privasi privasi, bool tampil) {
    setState(() => _privasi[privasi] = tampil);
    widget.repository.setPrivasi(privasi, tampil);
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(fontFamily: kFontJakarta, color: Colors.white);
    return HalamanProfil(
      judul: 'Pengaturan',
      isi: [
        Padding(
          padding: EdgeInsets.only(left: 30 * s, right: 31 * s, top: 46 * s),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/profil/privasi.svg',
                    width: 36 * s,
                    height: 36 * s,
                  ),
                  SizedBox(width: 12 * s),
                  Text(
                    'Privasi',
                    style: teks.copyWith(
                      fontSize: 25.2 * s,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 19 * s),
              Text(
                'Dengan menampilkan data, pemilik properti dapat memberimu '
                'respons yang lebih lancar. Data hanya diperlihatkan di '
                'platform Ingfokos.',
                style: teks.copyWith(
                  color: kTextSoft,
                  fontSize: 15.7 * s,
                  height: 1.0,
                ),
              ),
              for (final p in Privasi.values) ...[
                SizedBox(height: p == Privasi.values.first ? 34 * s : 48 * s),
                _ItemPrivasi(
                  privasi: p,
                  nilai: p.wajib || (_privasi[p] ?? true),
                  onChanged: p.wajib ? null : (v) => _ubah(p, v),
                ),
              ],
              SizedBox(height: 39 * s),
              _KartuBantuan(s: s),
            ],
          ),
        ),
      ],
    );
  }
}

class _ItemPrivasi extends StatelessWidget {
  const _ItemPrivasi({
    required this.privasi,
    required this.nilai,
    required this.onChanged,
  });

  final Privasi privasi;
  final bool nilai;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                privasi.judul,
                style: TextStyle(
                  fontFamily: kFontJakarta,
                  color: Colors.white,
                  fontSize: 18.7 * s,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 6 * s),
              SizedBox(
                width: 283 * s,
                child: Text(
                  privasi.deskripsi,
                  style: TextStyle(
                    fontFamily: kFontJakarta,
                    color: kTextSoft,
                    fontSize: 11.7 * s,
                    height: 1.0,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8 * s),
        SaklarPrivasi(label: privasi.judul, nilai: nilai, onChanged: onChanged),
      ],
    );
  }
}

class _KartuBantuan extends StatelessWidget {
  const _KartuBantuan({required this.s});

  final double s;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(21 * s);
    return Padding(
      padding: EdgeInsets.only(left: 2 * s, right: 2 * s),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: kCardBorder),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => showBelumTersedia(context, 'Layanan bantuan'),
          child: Container(
            constraints: BoxConstraints(minHeight: 76 * s),
            padding: EdgeInsets.symmetric(vertical: 10 * s),
            child: Row(
              children: [
                SizedBox(width: 18 * s),
                SvgPicture.asset(
                  'assets/icons/profil/bantuan.svg',
                  width: 44 * s,
                  height: 44 * s,
                ),
                SizedBox(width: 15 * s),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Butuh Bantuan?',
                        style: TextStyle(
                          fontFamily: kFontJakarta,
                          color: Colors.white,
                          fontSize: 18.7 * s,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6 * s),
                      Text(
                        'cs@ingfokos.com',
                        style: TextStyle(
                          fontFamily: kFontJakarta,
                          color: kTextSoft,
                          fontSize: 11.7 * s,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '>',
                  style: TextStyle(
                    fontFamily: kFontJakarta,
                    color: Colors.white,
                    fontSize: 52.7 * s,
                    fontWeight: FontWeight.w300,
                    height: 1.0,
                  ),
                ),
                SizedBox(width: 14 * s),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
