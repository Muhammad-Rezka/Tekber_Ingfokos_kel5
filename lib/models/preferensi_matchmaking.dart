import 'kos.dart';

enum TipeKamar {
  private('Private Room'),
  sharing('Sharing Room');

  const TipeKamar(this.label);

  final String label;
}

enum JamTidur {
  awal('19.00 - 21.00'),
  malam('21.00 - 00.00'),
  larut('> 00.00');

  const JamTidur(this.label);

  final String label;
}

enum Kepribadian {
  introvert('Introvert'),
  ekstrovert('Ekstrovert');

  const Kepribadian(this.label);

  final String label;
}

enum IntensitasKegiatan {
  ringan('Ringan'),
  sedang('Sedang'),
  tinggi('Tinggi');

  const IntensitasKegiatan(this.label);

  final String label;
}

/// Pilihan di layar Matchmaking (langkah kos dan roommate).
class PreferensiMatchmaking {
  const PreferensiMatchmaking({
    this.gender,
    this.lokasi = const {},
    this.fasilitasPribadi = const {},
    this.fasilitasBersama = const {},
    this.tipeKamar,
    this.jamTidur,
    this.kepribadian,
    this.intensitas,
    this.kegiatan = const {},
  });

  /// Label chip Lokasi -> kata yang dicari di `kos.terdekat`.
  static const pilihanLokasi = {
    'Masjid': ['masjid'],
    'Warung': ['warung'],
    'Gym': ['gym'],
    'Minimarket': ['minimarket', 'indomaret', 'alfamart'],
    'Gereja': ['gereja'],
    'Akses Transportasi Umum': ['halte', 'stasiun', 'terminal'],
  };

  /// Label chip Fasilitas Pribadi -> label di data (semua harus ada).
  static const pilihanFasilitasPribadi = {
    'Kamar Mandi Dalam': ['K. Mandi Dalam'],
    'AC': ['AC'],
    'Kloset Duduk': ['Kloset Duduk'],
    'Kipas Angin': ['Kipas Angin'],
    'Meja & Kursi': ['Meja', 'Kursi'],
    'Jendela': ['Jendela'],
    'Lemari': ['Lemari'],
    'TV': ['TV'],
  };

  static const pilihanFasilitasBersama = [
    'Ruang Laundry',
    'Ruang Jemur',
    'Ruang Tamu',
    'Parkiran Mobil',
    'Laundry Gratis',
    'Dapur',
  ];

  static const pilihanKegiatan = ['Meeting', 'Olahraga', 'Merokok', 'Belajar'];

  final JenisKos? gender;
  final Set<String> lokasi;
  final Set<String> fasilitasPribadi;

  // TODO: Fasilitas Bersama, Tipe Kamar, dan seluruh pilihan roommate belum
  // punya kolom di tabel `kos`, jadi hanya disimpan dan belum ikut skor.
  final Set<String> fasilitasBersama;
  final TipeKamar? tipeKamar;
  final JamTidur? jamTidur;
  final Kepribadian? kepribadian;
  final IntensitasKegiatan? intensitas;
  final Set<String> kegiatan;

  /// Pilihan yang dipenuhi kos (true) atau tidak (false), sesuai urutan chip.
  /// Hanya pilihan yang punya data di skema yang dihitung.
  Map<String, bool> rincian(Kos kos) {
    final hasil = <String, bool>{};
    final g = gender;
    if (g != null) {
      // Kos campur cocok untuk semua, begitu juga pilihan Campur.
      hasil['Kos ${g.label}'] =
          g == JenisKos.campur ||
          kos.jenis == JenisKos.campur ||
          kos.jenis == g;
    }
    final dekat = kos.terdekat.map((t) => t.toLowerCase()).toList();
    for (final label in lokasi) {
      final kata = pilihanLokasi[label] ?? [label.toLowerCase()];
      hasil[label] = dekat.any((t) => kata.any(t.contains));
    }
    final punya = {...kos.fasilitasKamar, ...kos.fasilitasKamarMandi};
    for (final label in fasilitasPribadi) {
      hasil[label] = punya.containsAll(
        pilihanFasilitasPribadi[label] ?? [label],
      );
    }
    return hasil;
  }

  /// Jumlah pilihan yang cocok dengan kos.
  int skor(Kos kos) => rincian(kos).values.where((cocok) => cocok).length;
}
