import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/kos_repository.dart';
import '../models/filter_kos.dart';
import '../models/kos.dart';
import '../widgets/kos/kos_bottom_nav.dart';
import '../widgets/search/dialog_lokasi.dart';
import '../widgets/search/filter_sheet.dart';
import '../widgets/search/hasil_pencarian.dart';
import '../widgets/search/jelajah_pencarian.dart';
import '../widgets/search/kolom_cari.dart';

/// Isi tab Search; latar dan navigasi disediakan MainScreen.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.onOpenKos,
    this.aktif = true,
    this.repository = const KosRepository(),
  });

  final ValueChanged<Kos> onOpenKos;

  /// false saat tab lain yang tampil.
  final bool aktif;
  final KosRepository repository;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _kolom = TextEditingController();
  FilterKos _filter = const FilterKos();
  String? _kataKunci;

  /// null: tampilkan halaman jelajah.
  Future<List<Kos>>? _hasil;

  @override
  void dispose() {
    _kolom.dispose();
    super.dispose();
  }

  void _cari(String kataKunci) {
    final bersih = kataKunci.trim();
    if (bersih.isEmpty) return;
    FocusScope.of(context).unfocus();
    _kolom.text = bersih;
    _kataKunci = bersih;
    _muatUlang();
  }

  void _muatUlang() {
    setState(() {
      _hasil = widget.repository.cari(_kataKunci!, _filter);
    });
  }

  void _kembali() {
    FocusScope.of(context).unfocus();
    _kolom.clear();
    setState(() {
      _kataKunci = null;
      _hasil = null;
      _filter = const FilterKos();
    });
  }

  Future<void> _pakaiLokasi() async {
    final alamat = await tampilkanDialogLokasi(context);
    if (alamat != null && mounted) _cari(alamat);
  }

  Future<void> _bukaFilter() async {
    final filter = await tampilkanFilterSheet(context, _filter);
    if (filter == null || !mounted) return;
    _filter = filter;
    _muatUlang();
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 59 * s - MediaQuery.paddingOf(context).top;
    final hasil = _hasil;
    final kolom = KolomCari(controller: _kolom, onCari: _cari);
    // Tombol kembali HP menutup hasil dulu, baru keluar.
    return PopScope(
      canPop: !widget.aktif || hasil == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _kembali();
      },
      child: Padding(
        padding: EdgeInsets.only(
          top: top < 8 ? 8 : top,
          bottom: KosBottomNav.heightFor(context),
        ),
        child: Column(
          children: [
            if (hasil == null)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 54 * s),
                child: kolom,
              )
            else
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18 * s),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Kembali',
                      onPressed: _kembali,
                      icon: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 24 * s,
                      ),
                    ),
                    Expanded(child: kolom),
                    IconButton(
                      tooltip: 'Filter',
                      onPressed: _bukaFilter,
                      icon: Badge(
                        isLabelVisible: !_filter.kosong,
                        backgroundColor: kLime,
                        smallSize: 9,
                        child: Icon(
                          Icons.tune,
                          color: Colors.white,
                          size: 26 * s,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 20 * s),
            const Divider(height: 1, thickness: 1, color: kDivider),
            Expanded(
              child: hasil == null
                  ? JelajahPencarian(onCari: _cari, onLokasi: _pakaiLokasi)
                  : HasilPencarian(
                      hasil: hasil,
                      onOpenKos: widget.onOpenKos,
                      onCobaLagi: _muatUlang,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
