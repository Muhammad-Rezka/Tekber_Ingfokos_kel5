import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../data/pengajuan_repository.dart';
import '../../models/durasi_sewa.dart';
import '../belum_tersedia.dart';
import 'durasi_dropdown.dart';
import 'kalender_dialog.dart';
import 'kolom_sewa.dart';

/// Pilihan tanggal dan durasi, lalu mengajukan sewa ke database.
class SewaForm extends StatefulWidget {
  const SewaForm({
    super.key,
    required this.kosId,
    this.repository = const PengajuanRepository(),
  });

  final String kosId;
  final PengajuanRepository repository;

  @override
  State<SewaForm> createState() => _SewaFormState();
}

class _SewaFormState extends State<SewaForm> {
  DateTime? _tanggal;
  DurasiSewa? _durasi;
  bool _mengirim = false;

  Future<void> _ajukan() async {
    final tanggal = _tanggal;
    final durasi = _durasi;
    if (tanggal == null || durasi == null) return;
    setState(() => _mengirim = true);
    try {
      await widget.repository.tambah(
        kosId: widget.kosId,
        tanggalMulai: tanggal,
        durasi: durasi,
      );
      if (!mounted) return;
      setState(() {
        _tanggal = null;
        _durasi = null;
      });
      tampilkanPesan(context, 'Pengajuan terkirim. Lihat di Riwayat Pengajuan.');
    } on Exception {
      if (mounted) {
        tampilkanPesan(context, 'Pengajuan gagal dikirim. Coba lagi.');
      }
    } finally {
      if (mounted) setState(() => _mengirim = false);
    }
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDialog<DateTime>(
      context: context,
      barrierColor: Colors.black26,
      builder: (_) => KalenderDialog(
        hariIni: DateUtils.dateOnly(DateTime.now()),
        terpilih: _tanggal,
      ),
    );
    if (hasil != null && mounted) setState(() => _tanggal = hasil);
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final lengkap = _tanggal != null && _durasi != null;
    return SizedBox(
      width: 222 * s,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              KolomSewa(
                key: const Key('kolom-tanggal'),
                teks: _tanggal == null
                    ? 'Mulai tanggal'
                    : formatTanggal(_tanggal!),
                width: 124,
                onTap: _pilihTanggal,
                ikon: Icon(
                  Icons.calendar_month_outlined,
                  color: kFieldBorder,
                  size: 16 * s,
                ),
              ),
              DurasiDropdown(
                terpilih: _durasi,
                onPilih: (durasi) => setState(() => _durasi = durasi),
              ),
            ],
          ),
          SizedBox(height: 11 * s),
          SizedBox(
            width: double.infinity,
            height: 31 * s,
            child: FilledButton(
              onPressed: lengkap && !_mengirim ? _ajukan : null,
              style: FilledButton.styleFrom(
                backgroundColor: kLime,
                foregroundColor: kOnLime,
                disabledBackgroundColor: kLime.withValues(alpha: 0.45),
                disabledForegroundColor: kOnLime.withValues(alpha: 0.7),
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5 * s),
                ),
                textStyle: TextStyle(
                  fontFamily: kFontPoppins,
                  fontSize: 13.2 * s,
                ),
              ),
              child: const Text('Sewa Kamar'),
            ),
          ),
        ],
      ),
    );
  }
}
