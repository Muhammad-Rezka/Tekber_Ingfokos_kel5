import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../data/ulasan_repository.dart';
import '../../models/ulasan.dart';
import '../belum_tersedia.dart';
import '../gagal_muat.dart';
import 'form_ulasan_dialog.dart';

/// Ulasan penghuni satu kos. Hanya penghuni terverifikasi yang bisa menulis;
/// penulis bisa mengubah dan menghapus ulasannya sendiri.
class UlasanSection extends StatefulWidget {
  const UlasanSection({
    super.key,
    required this.kosId,
    this.repository = const UlasanRepository(),
  });

  final String kosId;
  final UlasanRepository repository;

  @override
  State<UlasanSection> createState() => _UlasanSectionState();
}

class _UlasanSectionState extends State<UlasanSection> {
  late Future<(List<Ulasan>, bool)> _data = _muat();

  Future<(List<Ulasan>, bool)> _muat() => (
    widget.repository.getByKos(widget.kosId),
    // Gagal memeriksa status penghuni hanya menyembunyikan tombol tulis.
    widget.repository.bolehMenulis(widget.kosId).catchError((_) => false),
  ).wait;

  void _muatUlang() => setState(() {
    _data = _muat();
  });

  Future<void> _simpan(Ulasan? lama) async {
    final hasil = await showDialog<(int, String)>(
      context: context,
      builder: (_) => FormUlasanDialog(rating: lama?.rating, isi: lama?.isi ?? ''),
    );
    if (hasil == null) return;
    try {
      final (rating, isi) = hasil;
      if (lama == null) {
        await widget.repository.tambah(
          kosId: widget.kosId,
          rating: rating,
          isi: isi,
        );
      } else {
        await widget.repository.ubah(lama.id, rating: rating, isi: isi);
      }
      if (mounted) _muatUlang();
    } on Exception {
      if (mounted) tampilkanPesan(context, 'Ulasan gagal disimpan. Coba lagi.');
    }
  }

  Future<void> _hapus(Ulasan ulasan) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus ulasan?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;
    try {
      await widget.repository.hapus(ulasan.id);
      if (mounted) _muatUlang();
    } on Exception {
      if (mounted) tampilkanPesan(context, 'Ulasan gagal dihapus. Coba lagi.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final teks = TextStyle(
      color: Colors.white,
      fontFamily: kFontPoppins,
      fontSize: 11.9 * s,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ulasan penghuni',
          style: teks.copyWith(fontSize: 17.8 * s, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 6 * s),
        FutureBuilder(
          future: _data,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const LinearProgressIndicator(color: kLime);
            }
            final data = snapshot.data;
            if (data == null) return GagalMuat(onCobaLagi: _muatUlang);
            final (daftar, boleh) = data;
            final sudahMenulis = daftar.any(widget.repository.milikSaya);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (daftar.isEmpty)
                  Text('Belum ada ulasan', style: teks)
                else
                  for (final u in daftar) _kartu(u, teks, s),
                if (boleh && !sudahMenulis)
                  TextButton(
                    onPressed: () => _simpan(null),
                    child: const Text('Tulis ulasan'),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _kartu(Ulasan u, TextStyle teks, double s) {
    final milik = widget.repository.milikSaya(u);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.8 * s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                flex: 0,
                child: Text(
                  u.namaPenulis,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: teks.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(width: 8 * s),
              Icon(Icons.star, color: kLime, size: 13 * s),
              Text('${u.rating}', style: teks),
              Expanded(
                child: Text(
                  formatTanggalPanjang(u.dibuat.toLocal()) +
                      (u.pernahDiubah ? ' (diubah)' : ''),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: teks.copyWith(color: kTextSoft, fontSize: 10 * s),
                ),
              ),
            ],
          ),
          Text(u.isi, style: teks),
          if (milik)
            Row(
              children: [
                TextButton(onPressed: () => _simpan(u), child: const Text('Ubah')),
                TextButton(onPressed: () => _hapus(u), child: const Text('Hapus')),
              ],
            ),
        ],
      ),
    );
  }
}
