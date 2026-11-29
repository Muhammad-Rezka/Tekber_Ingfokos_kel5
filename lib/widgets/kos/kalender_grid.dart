import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';

/// Nama hari dan lingkaran tanggal, dalam koordinat desain pop-up.
class KalenderGrid extends StatelessWidget {
  const KalenderGrid({
    super.key,
    required this.bulan,
    required this.hariIni,
    required this.terpilih,
    required this.onPilih,
  });

  static const _hari = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];
  static const _kolom = 47.5;

  final DateTime bulan;
  final DateTime hariIni;
  final DateTime? terpilih;
  final ValueChanged<DateTime> onPilih;

  @override
  Widget build(BuildContext context) {
    // weekday: Senin = 1 ... Minggu = 7, sedangkan grid mulai dari Minggu.
    final awal = bulan.weekday % 7;
    final jumlahHari = DateTime(bulan.year, bulan.month + 1, 0).day;
    final baris = ((awal + jumlahHari) / 7).ceil();
    final tinggiBaris = baris > 5 ? 29.0 : 34.0;

    return Stack(
      children: [
        for (var i = 0; i < 7; i++)
          Positioned(
            left: 30.4 + _kolom * i,
            width: 32,
            top: 60,
            child: Text(_hari[i], textAlign: TextAlign.center),
          ),
        for (var i = 0; i < baris * 7; i++)
          Positioned(
            left: 33.6 + _kolom * (i % 7),
            top: 84 + tinggiBaris * (i ~/ 7),
            width: 25.3,
            height: 25.3,
            child: _tanggal(DateTime(bulan.year, bulan.month, i - awal + 1)),
          ),
      ],
    );
  }

  Widget _tanggal(DateTime tanggal) {
    final bulanIni = tanggal.month == bulan.month;
    final aktif = bulanIni && !tanggal.isBefore(hariIni);
    final dipilih = bulanIni && DateUtils.isSameDay(tanggal, terpilih);
    return Semantics(
      button: aktif,
      selected: dipilih,
      label: formatTanggal(tanggal),
      excludeSemantics: true,
      child: Material(
        shape: const CircleBorder(),
        color: dipilih
            ? kDiscount
            : bulanIni
            ? Colors.white
            : kCalendarOther,
        child: InkWell(
          key: bulanIni ? Key('tanggal-${tanggal.day}') : null,
          customBorder: const CircleBorder(),
          onTap: aktif ? () => onPilih(tanggal) : null,
          child: Center(
            child: Text(
              '${tanggal.day}',
              style: TextStyle(
                color: dipilih
                    ? Colors.white
                    : aktif || !bulanIni
                    ? kInk
                    : kInk.withValues(alpha: 0.35),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
