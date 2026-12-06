import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../data/pengajuan_repository.dart';
import '../../models/pengajuan.dart';
import '../gagal_muat.dart';
import '../kos/gambar_kos.dart';

/// Daftar pengajuan sewa milik pengguna. [saring] memilih yang ditampilkan;
/// bila hasilnya kosong, yang tampil adalah [kosong].
class DaftarPengajuan extends StatefulWidget {
  const DaftarPengajuan({
    super.key,
    required this.kosong,
    this.saring,
    this.repository = const PengajuanRepository(),
  });

  final Widget kosong;
  final bool Function(Pengajuan)? saring;
  final PengajuanRepository repository;

  @override
  State<DaftarPengajuan> createState() => _DaftarPengajuanState();
}

class _DaftarPengajuanState extends State<DaftarPengajuan> {
  late Future<List<Pengajuan>> _daftar = widget.repository.saya();

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return FutureBuilder(
      future: _daftar,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Padding(
            padding: EdgeInsets.only(top: 200 * s),
            child: const Center(child: CircularProgressIndicator(color: kLime)),
          );
        }
        final semua = snapshot.data;
        if (semua == null) {
          return Padding(
            padding: EdgeInsets.only(top: 200 * s),
            child: GagalMuat(
              onCobaLagi: () => setState(() {
                _daftar = widget.repository.saya();
              }),
            ),
          );
        }
        final tampil = semua.where(widget.saring ?? (_) => true).toList();
        if (tampil.isEmpty) return widget.kosong;
        return Padding(
          padding: EdgeInsets.fromLTRB(35 * s, 30 * s, 35 * s, 0),
          child: Column(
            children: [for (final p in tampil) _Kartu(pengajuan: p)],
          ),
        );
      },
    );
  }
}

class _Kartu extends StatelessWidget {
  const _Kartu({required this.pengajuan});

  final Pengajuan pengajuan;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(
      color: Colors.white,
      fontFamily: kFontJakarta,
      fontSize: 13 * s,
    );
    return Container(
      margin: EdgeInsets.only(bottom: 14 * s),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: Colors.white24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: 96 * s,
            height: 96 * s,
            child: GambarKos(pengajuan.foto),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(12 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pengajuan.namaKos,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: teks.copyWith(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 4 * s),
                  Text(
                    'Mulai ${formatTanggalPanjang(pengajuan.tanggalMulai)} '
                    '· ${pengajuan.durasiBulan} bulan',
                    style: teks.copyWith(color: kTextSoft, fontSize: 11 * s),
                  ),
                  SizedBox(height: 4 * s),
                  Text(
                    pengajuan.labelStatus,
                    style: teks.copyWith(
                      color: kLime,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
