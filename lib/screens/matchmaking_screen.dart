import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/matchmaking_repository.dart';
import '../data/preferensi_repository.dart';
import '../models/kos.dart';
import '../models/preferensi_matchmaking.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/glow_background.dart';
import '../widgets/matchmaking/chip_pilihan.dart';
import '../widgets/matchmaking/tombol_lanjut.dart';
import 'hasil_matchmaking_screen.dart';

/// Cahaya ungu di layar-layar Matchmaking.
const glowMatchmaking = [
  GlowSpot(Alignment(0.45, -0.97), kMatchGlow, size: 1.9),
  GlowSpot(Alignment(-0.89, 0.65), kMatchGlow, size: 1.9),
];

/// Tes preferensi: langkah 1 kos, langkah 2 roommate, lalu hasil.
class MatchmakingScreen extends StatefulWidget {
  const MatchmakingScreen({
    super.key,
    this.repository = const MatchmakingRepository(),
    this.preferensi = const PreferensiRepository(),
  });

  final MatchmakingRepository repository;
  final PreferensiRepository preferensi;

  @override
  State<MatchmakingScreen> createState() => _MatchmakingScreenState();
}

class _MatchmakingScreenState extends State<MatchmakingScreen> {
  final _halaman = PageController();
  int _langkah = 0;

  JenisKos? _gender;
  final _lokasi = <String>{};
  final _fasilitasPribadi = <String>{};
  final _fasilitasBersama = <String>{};
  TipeKamar? _tipeKamar;
  JamTidur? _jamTidur;
  Kepribadian? _kepribadian;
  IntensitasKegiatan? _intensitas;
  final _kegiatan = <String>{};

  @override
  void initState() {
    super.initState();
    _muatTersimpan();
  }

  /// Mengisi pilihan dari jawaban tersimpan. Gagal memuat tidak mengganggu tes.
  Future<void> _muatTersimpan() async {
    try {
      final p = await widget.preferensi.ambil();
      if (p == null || !mounted) return;
      setState(() {
        _gender = p.gender;
        _fasilitasPribadi.addAll(p.fasilitasPribadi);
        _fasilitasBersama.addAll(p.fasilitasBersama);
        _tipeKamar = p.tipeKamar;
        _jamTidur = p.jamTidur;
        _kepribadian = p.kepribadian;
        _intensitas = p.intensitas;
        _kegiatan.addAll(p.kegiatan);
      });
    } on Exception {
      // Tes tetap bisa diisi dari awal.
    }
  }

  @override
  void dispose() {
    _halaman.dispose();
    super.dispose();
  }

  void _keLangkah(int langkah) {
    setState(() => _langkah = langkah);
    _halaman.animateToPage(
      langkah,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Future<void> _lanjut() async {
    if (_langkah == 0) return _keLangkah(1);
    final preferensi = PreferensiMatchmaking(
      gender: _gender,
      lokasi: {..._lokasi},
      fasilitasPribadi: {..._fasilitasPribadi},
      fasilitasBersama: {..._fasilitasBersama},
      tipeKamar: _tipeKamar,
      jamTidur: _jamTidur,
      kepribadian: _kepribadian,
      intensitas: _intensitas,
      kegiatan: {..._kegiatan},
    );
    try {
      await widget.preferensi.simpan(preferensi);
    } on Exception {
      if (mounted) tampilkanPesan(context, 'Preferensi belum tersimpan.');
    }
    if (!mounted) return;
    // true: pengguna memilih kembali ke Home dari layar hasil.
    final keHome = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => HasilMatchmakingScreen(
          preferensi: preferensi,
          repository: widget.repository,
        ),
      ),
    );
    if (keHome == true && mounted) Navigator.of(context).pop();
  }

  /// Chip pilih satu: diketuk lagi untuk membatalkan.
  Widget _satu<T>(
    T nilai,
    String label,
    T? terpilih,
    ValueChanged<T?> ubah, {
    double? lebar,
  }) => ChipPilihan(
    label: label,
    lebar: lebar,
    dipilih: terpilih == nilai,
    onTap: () => setState(() => ubah(terpilih == nilai ? null : nilai)),
  );

  /// Chip pilih banyak.
  Widget _banyak(String label, Set<String> terpilih) => ChipPilihan(
    label: label,
    dipilih: terpilih.contains(label),
    onTap: () => setState(() {
      if (!terpilih.remove(label)) terpilih.add(label);
    }),
  );

  List<Widget> _langkahKos() => [
    GrupPilihan(
      judul: 'Preferensi Gender',
      pilihan: [
        for (final j in JenisKos.values)
          _satu(j, j.label, _gender, (v) => _gender = v, lebar: 120),
      ],
    ),
    GrupPilihan(
      judul: 'Lokasi',
      pilihan: [
        for (final l in PreferensiMatchmaking.pilihanLokasi.keys)
          _banyak(l, _lokasi),
      ],
    ),
    GrupPilihan(
      judul: 'Fasilitas Pribadi',
      pilihan: [
        for (final f in PreferensiMatchmaking.pilihanFasilitasPribadi.keys)
          _banyak(f, _fasilitasPribadi),
      ],
    ),
    GrupPilihan(
      judul: 'Fasilitas Bersama',
      pilihan: [
        for (final f in PreferensiMatchmaking.pilihanFasilitasBersama)
          _banyak(f, _fasilitasBersama),
      ],
    ),
    GrupPilihan(
      judul: 'Tipe Kamar',
      pilihan: [
        for (final t in TipeKamar.values)
          _satu(t, t.label, _tipeKamar, (v) => _tipeKamar = v, lebar: 182),
      ],
    ),
  ];

  List<Widget> _langkahRoommate() => [
    GrupPilihan(
      judul: 'Jam tidur',
      keterangan: 'Kamu biasanya tidur jam berapa?',
      pilihan: [
        for (final j in JamTidur.values)
          _satu(j, j.label, _jamTidur, (v) => _jamTidur = v, lebar: 160),
      ],
    ),
    GrupPilihan(
      judul: 'Kepribadian',
      keterangan: 'Kamu termasuk orang yang seperti apa?',
      pilihan: [
        for (final k in Kepribadian.values)
          _satu(k, k.label, _kepribadian, (v) => _kepribadian = v, lebar: 134),
      ],
    ),
    GrupPilihan(
      judul: 'Kegiatan di Kamar',
      keterangan: 'Bagaimana intensitas kegiatanmu didalam kamar?',
      pilihan: [
        for (final i in IntensitasKegiatan.values)
          _satu(i, i.label, _intensitas, (v) => _intensitas = v, lebar: 134),
      ],
    ),
    GrupPilihan(
      judul: 'Kegiatan yang biasa dilakukan',
      keterangan: 'Biasanya apa saja yang kamu lakukan di kamar?',
      pilihan: [
        for (final k in PreferensiMatchmaking.pilihanKegiatan)
          _banyak(k, _kegiatan),
      ],
    ),
  ];

  Widget _halamanLangkah(String subjudul, List<Widget> grup) {
    final s = uiScale(context);
    return ListView(
      padding: EdgeInsets.fromLTRB(22 * s, 0, 22 * s, 24 * s),
      children: [
        Text(
          'Matchmaking',
          style: TextStyle(
            color: Colors.white,
            fontFamily: kFontGeist,
            fontSize: 43.9 * s,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          subjudul,
          style: TextStyle(
            color: Colors.white,
            fontFamily: kFontPoppins,
            fontSize: 11 * s,
          ),
        ),
        SizedBox(height: 8 * s),
        ...grup,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Tombol kembali HP di langkah 2 kembali ke langkah 1 dulu.
    return PopScope(
      canPop: _langkah == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _keLangkah(0);
      },
      child: GlowBackground(
        spots: glowMatchmaking,
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 8 * s, top: 4 * s),
                child: IconButton(
                  tooltip: 'Kembali',
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 22 * s,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _halaman,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _halamanLangkah(
                    'Temukan kos yang paling cocok dengan preferensimu!',
                    _langkahKos(),
                  ),
                  _halamanLangkah(
                    'Temukan teman sekamar yang cocok dengan keseharianmu!',
                    _langkahRoommate(),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 12 * s, bottom: 30 * s),
              child: TombolLanjut(onPressed: _lanjut),
            ),
          ],
        ),
      ),
    );
  }
}
