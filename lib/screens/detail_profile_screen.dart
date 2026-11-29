import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/format.dart';
import '../core/theme.dart';
import '../core/validators.dart';
import '../data/profil_repository.dart';
import '../models/profil.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/gagal_muat.dart';
import '../widgets/profil/halaman_profil.dart';
import '../widgets/profil/kolom_profil.dart';
import '../widgets/profil/tombol_hijau.dart';

/// Formulir ubah data akun.
class DetailProfileScreen extends StatefulWidget {
  const DetailProfileScreen({
    super.key,
    this.repository = const ProfilRepository(),
  });

  final ProfilRepository repository;

  @override
  State<DetailProfileScreen> createState() => _DetailProfileScreenState();
}

class _DetailProfileScreenState extends State<DetailProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _kampus = TextEditingController();
  final _kontak = TextEditingController();
  Profil? _profil;
  String? _jenisKelamin;
  DateTime? _tanggalLahir;
  String? _pekerjaan;
  String? _status;
  bool _gagalMuat = false;
  bool _menyimpan = false;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    try {
      final p = await widget.repository.getProfil();
      if (!mounted) return;
      setState(() {
        _profil = p;
        _nama.text = p.namaLengkap;
        _kampus.text = p.namaKampus ?? '';
        _kontak.text = p.kontakDarurat ?? '';
        _jenisKelamin = p.jenisKelamin;
        _tanggalLahir = p.tanggalLahir;
        _pekerjaan = p.pekerjaan;
        _status = p.status;
      });
    } on Exception {
      if (mounted) setState(() => _gagalMuat = true);
    }
  }

  @override
  void dispose() {
    _nama.dispose();
    _kampus.dispose();
    _kontak.dispose();
    super.dispose();
  }

  Future<void> _pilih(
    String judul,
    List<String> pilihan,
    String? terpilih,
    ValueChanged<String> simpan,
  ) async {
    final hasil = await pilihDariDaftar(
      context,
      judul: judul,
      pilihan: pilihan,
      terpilih: terpilih,
    );
    if (hasil != null) setState(() => simpan(hasil));
  }

  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggalLahir ?? DateTime(sekarang.year - 19),
      firstDate: DateTime(1950),
      lastDate: sekarang,
      helpText: 'Tanggal Lahir',
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: kLime,
            onPrimary: kOnLime,
            surface: Color(0xFF2A2A2A),
          ),
        ),
        child: child!,
      ),
    );
    if (hasil != null) setState(() => _tanggalLahir = hasil);
  }

  Future<void> _simpan() async {
    final profil = _profil;
    if (profil == null || _menyimpan || !_formKey.currentState!.validate()) {
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _menyimpan = true);
    try {
      await widget.repository.simpanProfil(
        profil.copyWith(
          namaLengkap: _nama.text.trim(),
          jenisKelamin: _jenisKelamin,
          tanggalLahir: _tanggalLahir,
          pekerjaan: _pekerjaan,
          namaKampus: _kampus.text.trim(),
          status: _status,
          kontakDarurat: _kontak.text.trim(),
        ),
      );
    } on Exception {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      tampilkanPesan(context, 'Profil gagal disimpan. Coba lagi.');
      return;
    }
    if (!mounted) return;
    tampilkanPesan(context, 'Profil berhasil disimpan');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final jarak = SizedBox(height: 13 * s);
    if (_profil == null) {
      return HalamanProfil(
        judul: 'Detail Profile',
        isi: [
          if (_gagalMuat)
            GagalMuat(
              onCobaLagi: () {
                setState(() => _gagalMuat = false);
                _muat();
              },
            )
          else
            const Center(child: CircularProgressIndicator(color: kLime)),
        ],
      );
    }
    return HalamanProfil(
      judul: 'Detail Profile',
      isi: [
        Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.only(left: 34 * s, right: 36 * s, top: 18 * s),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Catatan(s: s),
                SizedBox(height: 23 * s),
                _UbahFoto(s: s),
                SizedBox(height: 17 * s),
                KolomTeksProfil(
                  label: 'Nama Lengkap',
                  controller: _nama,
                  validator: validateName,
                  textCapitalization: TextCapitalization.words,
                ),
                jarak,
                KolomPilihProfil(
                  label: 'Jenis Kelamin',
                  nilai: _jenisKelamin,
                  onTap: () => _pilih(
                    'Jenis Kelamin',
                    Profil.pilihanJenisKelamin,
                    _jenisKelamin,
                    (v) => _jenisKelamin = v,
                  ),
                ),
                jarak,
                KolomPilihProfil(
                  label: 'Tanggal Lahir',
                  nilai: _tanggalLahir == null
                      ? null
                      : formatTanggalPanjang(_tanggalLahir!),
                  panah: false,
                  onTap: _pilihTanggal,
                ),
                jarak,
                KolomPilihProfil(
                  label: 'Pekerjaan',
                  nilai: _pekerjaan,
                  onTap: () => _pilih(
                    'Pekerjaan',
                    Profil.pilihanPekerjaan,
                    _pekerjaan,
                    (v) => _pekerjaan = v,
                  ),
                ),
                jarak,
                KolomTeksProfil(
                  label: 'Nama Sekolah/Kampus',
                  controller: _kampus,
                  textCapitalization: TextCapitalization.words,
                ),
                jarak,
                KolomPilihProfil(
                  label: 'Status',
                  nilai: _status,
                  onTap: () => _pilih(
                    'Status',
                    Profil.pilihanStatus,
                    _status,
                    (v) => _status = v,
                  ),
                ),
                jarak,
                KolomTeksProfil(
                  label: 'Kontak Darurat',
                  controller: _kontak,
                  validator: validatePhone,
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 22 * s),
                TombolHijau(
                  label: _menyimpan ? 'Menyimpan...' : 'Simpan',
                  onPressed: _simpan,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Catatan extends StatelessWidget {
  const _Catatan({required this.s});

  final double s;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 3 * s),
      padding: EdgeInsets.fromLTRB(14 * s, 6 * s, 16 * s, 6 * s),
      constraints: BoxConstraints(minHeight: 46 * s),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14 * s),
        border: Border.all(color: kFieldBorder),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/profil/info.svg',
            width: 26 * s,
            height: 26 * s,
          ),
          SizedBox(width: 8 * s),
          Expanded(
            child: Text(
              'Pemilik kos lebih menyukai calon penyewa dengan profil yang '
              'jelas dan lengkap.',
              style: TextStyle(
                fontFamily: kFontJakarta,
                color: Colors.white,
                fontSize: 14.3 * s,
                height: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UbahFoto extends StatelessWidget {
  const _UbahFoto({required this.s});

  final double s;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 3 * s),
        SvgPicture.asset(
          'assets/icons/profil/avatar_kecil.svg',
          width: 68 * s,
          height: 68 * s,
        ),
        SizedBox(width: 9 * s),
        TextButton(
          onPressed: () => showBelumTersedia(context, 'Ubah foto'),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 8 * s),
          ),
          child: Text(
            'Ubah Foto',
            style: TextStyle(
              fontFamily: kFontJakarta,
              fontSize: 19.5 * s,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
