import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';
import '../data/profil_repository.dart';
import '../models/profil.dart';
import '../widgets/gagal_muat.dart';
import '../widgets/kos/kos_bottom_nav.dart';
import '../widgets/profil/dialog_hapus_akun.dart';
import '../widgets/profil/dialog_keluar.dart';
import '../widgets/profil/menu_profil.dart';
import 'auth_screen.dart';
import 'detail_profile_screen.dart';
import 'pengaturan_screen.dart';
import 'riwayat_kos_screen.dart';
import 'riwayat_pengajuan_screen.dart';

/// Isi tab Profil; latar dan navigasi disediakan MainScreen.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.onPilihTab,
    this.repository = const ProfilRepository(),
  });

  /// Dipanggil saat navigasi bawah diketuk dari sub-halaman.
  final ValueChanged<int> onPilihTab;
  final ProfilRepository repository;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<Profil> _profil = widget.repository.getProfil();

  void _muatUlang() => setState(() {
    _profil = widget.repository.getProfil();
  });

  Future<void> _buka(Widget halaman) async {
    final tab = await Navigator.of(context)
        .push<int>(MaterialPageRoute(builder: (_) => halaman));
    if (!mounted) return;
    // Muat ulang, siapa tahu profil baru disimpan.
    _muatUlang();
    if (tab != null) widget.onPilihTab(tab);
  }

  Future<void> _keluar() async {
    if (!await tanyaKeluar(context)) return;
    await widget.repository.keluar();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
      (_) => false,
    );
  }

  Future<void> _hapusAkun() async {
    if (!await tanyaHapusAkun(context)) return;
    if (!mounted) return;
    final pesan = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) =>
          const Center(child: CircularProgressIndicator(color: kLime)),
    );
    try {
      await widget.repository.hapusAkun();
    } catch (_) {
      if (!mounted) return;
      navigator.pop(); // tutup indikator
      pesan.showSnackBar(
        const SnackBar(
          content: Text('Akun gagal dihapus. Coba lagi nanti.'),
        ),
      );
      return;
    }
    if (!mounted) return;
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
      (_) => false,
    );
    pesan.showSnackBar(
      const SnackBar(content: Text('Akun berhasil dihapus.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 65 * s - MediaQuery.paddingOf(context).top;
    final repo = widget.repository;
    return FutureBuilder(
      future: _profil,
      builder: (context, snapshot) {
        final profil = snapshot.data;
        if (snapshot.hasError) {
          // Log Out tetap tersedia walaupun profil tidak bisa dimuat.
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GagalMuat(onCobaLagi: _muatUlang),
              TextButton(
                onPressed: _keluar,
                style: TextButton.styleFrom(foregroundColor: kMenuText),
                child: const Text('Log Out'),
              ),
            ],
          );
        }
        if (profil == null) {
          return const Center(child: CircularProgressIndicator(color: kLime));
        }
        final menu = [
          (
            'menu_profil',
            'Detail Profile',
            23.4,
            DetailProfileScreen(repository: repo),
          ),
          ('menu_riwayat', 'Riwayat Kos', 27.0, const RiwayatKosScreen()),
          (
            'menu_pengajuan',
            'Riwayat Pengajuan',
            27.0,
            const RiwayatPengajuanScreen(),
          ),
          (
            'menu_pengaturan',
            'Pengaturan',
            27.0,
            PengaturanScreen(repository: repo),
          ),
        ];
        return ListView(
          padding: EdgeInsets.only(
            top: top < 8 ? 8 : top,
            bottom: KosBottomNav.heightFor(context) + 16 * s,
          ),
          children: [
            Center(child: _Avatar(onEdit: () => _buka(menu.first.$4))),
            SizedBox(height: 20 * s),
            _teksTengah(
              profil.namaLengkap,
              TextStyle(
                color: Colors.white,
                fontSize: 32.9 * s,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 8 * s),
            _teksTengah(
              profil.email,
              TextStyle(
                fontFamily: kFontJakarta,
                color: Colors.white,
                fontSize: 19.95 * s,
              ),
            ),
            SizedBox(height: 44 * s),
            for (final (ikon, label, ukuran, halaman) in menu) ...[
              const GarisProfil(),
              SizedBox(height: 15 * s),
              MenuProfil(
                ikon: ikon,
                label: label,
                ukuranIkon: ukuran,
                onTap: () => _buka(halaman),
              ),
              SizedBox(height: 15 * s),
            ],
            const GarisProfil(),
            SizedBox(height: 26 * s),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 24 * s),
                child: TextButton.icon(
                  onPressed: _keluar,
                  style: TextButton.styleFrom(
                    foregroundColor: kMenuText,
                    padding: EdgeInsets.symmetric(horizontal: 8 * s),
                  ),
                  icon: SvgPicture.asset(
                    'assets/icons/profil/logout.svg',
                    width: 31.6 * s,
                    height: 31.6 * s,
                  ),
                  label: Text(
                    'Log Out   >',
                    style: TextStyle(
                      fontFamily: kFontJakarta,
                      fontSize: 17.1 * s,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 4 * s),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 24 * s),
                child: TextButton.icon(
                  onPressed: _hapusAkun,
                  style: TextButton.styleFrom(
                    foregroundColor: kHapusAkun,
                    padding: EdgeInsets.symmetric(horizontal: 8 * s),
                  ),
                  icon: Icon(Icons.delete_outline_rounded, size: 31.6 * s),
                  label: Text(
                    'Hapus Akun   >',
                    style: TextStyle(
                      fontFamily: kFontJakarta,
                      fontSize: 17.1 * s,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _teksTengah(String teks, TextStyle gaya) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Text(
      teks,
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: gaya,
    ),
  );
}

/// Foto profil besar dengan lencana pensil di kanan bawah.
class _Avatar extends StatelessWidget {
  const _Avatar({required this.onEdit});

  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return SizedBox(
      width: 216 * s,
      height: 216 * s,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SvgPicture.asset('assets/icons/profil/avatar.svg'),
          Positioned(
            left: 169 * s,
            top: 151 * s,
            child: IconButton(
              tooltip: 'Ubah profil',
              onPressed: onEdit,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: SvgPicture.asset(
                'assets/icons/profil/edit_badge.svg',
                width: 44 * s,
                height: 44 * s,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
