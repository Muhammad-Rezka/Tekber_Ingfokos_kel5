import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../models/filter_kos.dart';
import '../../models/kos.dart';
import '../outlined_lime_button.dart';

/// Panel filter. Mengembalikan null jika ditutup tanpa diterapkan.
Future<FilterKos?> tampilkanFilterSheet(BuildContext context, FilterKos awal) =>
    showModalBottomSheet<FilterKos>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: kBackground,
      constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
      builder: (_) => _FilterSheet(awal: awal),
    );

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.awal});

  final FilterKos awal;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late JenisKos? _jenis = widget.awal.jenis;
  late int? _kapasitas = widget.awal.kapasitas;
  late final Set<String> _fasilitas = {...widget.awal.fasilitas};
  late int? _hargaMaks = widget.awal.hargaMaks;

  Widget _chip(String label, bool dipilih, VoidCallback ubah) => FilterChip(
    label: Text(label),
    selected: dipilih,
    onSelected: (_) => setState(ubah),
    showCheckmark: false,
    backgroundColor: kBackground,
    selectedColor: kLime,
    labelStyle: TextStyle(color: dipilih ? Colors.black : Colors.white),
    side: BorderSide(color: dipilih ? kLime : Colors.white54),
  );

  List<Widget> _grup(String judul, List<Widget> pilihan) => [
    const SizedBox(height: 16),
    Text(
      judul,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
    ),
    const SizedBox(height: 8),
    Wrap(spacing: 8, runSpacing: 4, children: pilihan),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Apa Kriteria Kos Kamu?',
            style: TextStyle(
              color: kLime,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          ..._grup('Tipe Kos', [
            for (final j in JenisKos.values)
              _chip(j.label, _jenis == j, () {
                _jenis = _jenis == j ? null : j;
              }),
          ]),
          ..._grup('Kapasitas', [
            for (final k in const [1, 2])
              _chip('$k Orang', _kapasitas == k, () {
                _kapasitas = _kapasitas == k ? null : k;
              }),
          ]),
          ..._grup('Fasilitas Kos', [
            for (final f in const ['K. Mandi Dalam', 'WiFi', 'AC', 'TV'])
              _chip(f, _fasilitas.contains(f), () {
                if (!_fasilitas.remove(f)) _fasilitas.add(f);
              }),
          ]),
          ..._grup('Harga maksimal per bulan', [
            for (final h in const [1500000, 2500000, 4000000])
              _chip(formatRupiah(h), _hargaMaks == h, () {
                _hargaMaks = _hargaMaks == h ? null : h;
              }),
          ]),
          const SizedBox(height: 24),
          Center(
            child: OutlinedLimeButton(
              label: 'Tampilkan Kos',
              fontSize: 17,
              height: 52,
              onPressed: () => Navigator.of(context).pop(
                FilterKos(
                  jenis: _jenis,
                  kapasitas: _kapasitas,
                  fasilitas: {..._fasilitas},
                  hargaMaks: _hargaMaks,
                ),
              ),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(const FilterKos()),
              child: const Text(
                'Hapus filter',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
