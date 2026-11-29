import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';
import 'kalender_grid.dart';

const _bulan = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// Pop-up pemilih tanggal. Mengembalikan tanggal lewat Navigator.
class KalenderDialog extends StatefulWidget {
  const KalenderDialog({super.key, required this.hariIni, this.terpilih});

  static const designSize = Size(385, 360);

  final DateTime hariIni;
  final DateTime? terpilih;

  @override
  State<KalenderDialog> createState() => _KalenderDialogState();
}

class _KalenderDialogState extends State<KalenderDialog> {
  late DateTime? _terpilih = widget.terpilih;
  late DateTime _tampil = DateTime(
    (widget.terpilih ?? widget.hariIni).year,
    (widget.terpilih ?? widget.hariIni).month,
  );

  String _judul(DateTime bulan) => '${_bulan[bulan.month - 1]} ${bulan.year}';

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: Align(
        alignment: const Alignment(0, 0.3),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            width: KalenderDialog.designSize.width * s,
            child: FittedBox(
              child: SizedBox.fromSize(
                size: KalenderDialog.designSize,
                child: MediaQuery.withNoTextScaling(child: _kartu()),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _kartu() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(kRadiusCalendar),
      child: DefaultTextStyle(
        style: const TextStyle(
          color: kInk,
          fontFamily: kFontPoppins,
          fontSize: 11.8,
          fontWeight: FontWeight.w500,
        ),
        child: Stack(
          children: [
            Positioned(left: 16, top: 11, child: _pilihBulan()),
            Positioned(
              right: 4,
              top: 6,
              child: IconButton(
                tooltip: 'Tutup',
                onPressed: () => Navigator.of(context).pop(),
                icon: SvgPicture.asset(
                  'assets/icons/kos/cal_close.svg',
                  width: 12,
                ),
              ),
            ),
            Positioned(
              left: 15,
              top: 51.7,
              width: 355.3,
              height: 205.7,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: kCalendarGrid,
                  borderRadius: BorderRadius.circular(9.9),
                ),
              ),
            ),
            Positioned.fill(
              child: KalenderGrid(
                bulan: _tampil,
                hariIni: widget.hariIni,
                terpilih: _terpilih,
                onPilih: (tanggal) => setState(() => _terpilih = tanggal),
              ),
            ),
            Positioned(
              left: 110,
              top: 274,
              width: 164,
              height: 23,
              child: FilledButton(
                onPressed: _terpilih == null
                    ? null
                    : () => Navigator.of(context).pop(_terpilih),
                style: FilledButton.styleFrom(
                  backgroundColor: kCalendarButton,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3.7),
                  ),
                  textStyle: const TextStyle(
                    fontFamily: kFontPoppins,
                    fontSize: 9.3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                child: const Text('Konfirmasi'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pilihBulan() {
    return PopupMenuButton<DateTime>(
      tooltip: 'Pilih bulan',
      onSelected: (bulan) => setState(() => _tampil = bulan),
      itemBuilder: (_) => [
        for (var i = 0; i < 12; i++)
          PopupMenuItem(
            value: DateTime(widget.hariIni.year, widget.hariIni.month + i),
            child: Text(
              _judul(DateTime(widget.hariIni.year, widget.hariIni.month + i)),
            ),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _judul(_tampil),
              style: const TextStyle(
                fontSize: 15.8,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            RotatedBox(
              quarterTurns: 2,
              child: SvgPicture.asset(
                'assets/icons/kos/cal_triangle.svg',
                width: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
