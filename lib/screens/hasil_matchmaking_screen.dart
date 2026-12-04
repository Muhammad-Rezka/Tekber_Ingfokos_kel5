import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';
import '../data/matchmaking_repository.dart';
import '../models/kos.dart';
import '../models/preferensi_matchmaking.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/gagal_muat.dart';
import '../widgets/glow_background.dart';
import '../widgets/matchmaking/kartu_matchmaking.dart';
import '../widgets/outlined_lime_button.dart';
import 'detail_kos_screen.dart';
import 'matchmaking_screen.dart';

/// Hasil Matchmaking: satu kos per kartu, urut dari yang paling cocok.
/// Menutup dengan true bila pengguna memilih kembali ke Home.
class HasilMatchmakingScreen extends StatefulWidget {
  const HasilMatchmakingScreen({
    super.key,
    required this.preferensi,
    this.repository = const MatchmakingRepository(),
  });

  final PreferensiMatchmaking preferensi;
  final MatchmakingRepository repository;

  @override
  State<HasilMatchmakingScreen> createState() => _HasilMatchmakingScreenState();
}

class _HasilMatchmakingScreenState extends State<HasilMatchmakingScreen> {
  late Future<List<Kos>> _hasil = _muat();
  int _indeks = 0;

  Future<List<Kos>> _muat() => widget.repository.rekomendasi(widget.preferensi);

  void _berikutnya() => setState(() => _indeks++);

  void _simpan() {
    showBelumTersedia(context, 'Simpan kos');
    _berikutnya();
  }

  void _keHome() => Navigator.of(context).pop(true);

  Future<void> _bukaDetail(Kos kos) async {
    final tab = await Navigator.of(context).push<int>(
      MaterialPageRoute(builder: (_) => DetailKosScreen(kosId: kos.id)),
    );
    // Navigasi bawah di Detail diketuk: kembali ke kerangka utama.
    if (tab != null && mounted) _keHome();
  }

  @override
  Widget build(BuildContext context) {
    return GlowBackground(
      spots: glowMatchmaking,
      showBack: true,
      child: FutureBuilder(
        future: _hasil,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator(color: kLime));
          }
          final daftar = snapshot.data;
          if (daftar == null) {
            return GagalMuat(
              onCobaLagi: () => setState(() {
                _hasil = _muat();
              }),
            );
          }
          return _isi(daftar);
        },
      ),
    );
  }

  Widget _isi(List<Kos> daftar) {
    final s = uiScale(context);
    final kos = _indeks < daftar.length ? daftar[_indeks] : null;
    // Column, bukan ListView, supaya tombol di bawah kartu selalu dibangun.
    return SingleChildScrollView(
      // Atas diberi ruang untuk tombol kembali.
      padding: EdgeInsets.fromLTRB(29 * s, 64, 29 * s, 24 * s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Ini Rekomendasi Kos yang Kamu Banget!',
            style: TextStyle(
              color: Colors.white,
              fontFamily: kFontGeist,
              fontSize: 40 * s,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
          SizedBox(height: 16 * s),
          Text(
            'Ini Dia Pilihan Kos yang Match Sama Preferensimu!',
            style: TextStyle(
              color: Colors.white,
              fontFamily: kFontPoppins,
              fontSize: 13 * s,
            ),
          ),
          SizedBox(height: 32 * s),
          if (kos == null)
            _kosong(daftar.isEmpty)
          else ...[
            Center(
              child: KartuMatchmaking(
                key: ValueKey(kos.id),
                kos: kos,
                rincian: widget.preferensi.rincian(kos),
                onTap: () => _bukaDetail(kos),
              ),
            ),
            SizedBox(height: 31 * s),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _tombol('tidak_suka', 'Tidak suka', _berikutnya),
                _tombol('simpan', 'Simpan', _simpan),
                _tombol('suka', 'Suka', _berikutnya),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _tombol(String aset, String tooltip, VoidCallback onTap) {
    final s = uiScale(context);
    return IconButton(
      tooltip: tooltip,
      padding: EdgeInsets.zero,
      onPressed: onTap,
      icon: SvgPicture.asset(
        'assets/icons/mm_$aset.svg',
        width: 73 * s,
        height: 73 * s,
      ),
    );
  }

  Widget _kosong(bool tidakAda) {
    final s = uiScale(context);
    return Column(
      children: [
        SizedBox(height: 40 * s),
        Icon(Icons.search_off_rounded, color: Colors.white54, size: 64 * s),
        SizedBox(height: 16 * s),
        Text(
          tidakAda
              ? 'Belum ada kos yang bisa direkomendasikan.'
              : 'Semua rekomendasi sudah kamu lihat.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontFamily: kFontPoppins,
            fontSize: 14 * s,
          ),
        ),
        SizedBox(height: 32 * s),
        OutlinedLimeButton(
          label: 'Kembali ke Home',
          fontSize: 20,
          height: 56,
          onPressed: _keHome,
        ),
      ],
    );
  }
}
