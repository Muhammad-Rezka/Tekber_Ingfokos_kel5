-- Seed IngfoKos (fokus Surabaya): kos, foto, fasilitas, kabar kos.
-- Jalankan di Supabase SQL Editor. Aman dijalankan ulang.
-- Tidak mengubah atau menghapus data yang sudah ada.

begin;

-- ---------- 1. Sepuluh kos baru: 8 di Surabaya, 2 di luar Surabaya ----------
insert into public.kos (
  id, nama, lokasi, daerah, alamat, harga_bulanan, harga_promo, jenis, kapasitas,
  rating, sisa_kamar, tipe_kamar, sewa_bulanan, deskripsi,
  foto, peraturan, fasilitas_kamar, fasilitas_kamar_mandi, terdekat, created_at
) values
-- ===== Surabaya =====
(
  'keputih-asri', 'Kost Keputih Asri Tipe A', 'Sukolilo, Surabaya', 'Keputih',
  'Jl. Keputih Tegal No. 17', 750000, null, 'putra', 1, 4.3, 6, 'private', true,
  'Kost putra murah, jalan kaki 5 menit ke gerbang ITS.',
  array['assets/images/lukman.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tamu dilarang menginap'],
  array['WiFi', 'Kipas Angin', 'Kasur', 'Lemari'],
  array['Kloset Duduk'],
  array['ITS', 'Jl. Keputih Tegal'],
  now() + interval '9 second'
),
(
  'gubeng-residence', 'Kost Gubeng Residence Tipe B', 'Gubeng, Surabaya', 'Gubeng',
  'Jl. Gubeng Kertajaya No. 9', 1400000, 1200000, 'putri', 1, 4.7, 2, 'private', true,
  'Kost putri dekat Stasiun Gubeng dan UNAIR Kampus B.',
  array['assets/images/parami.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur', 'Lemari', 'Meja'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['UNAIR', 'Stasiun Gubeng'],
  now() + interval '10 second'
),
(
  'rungkut-co-living', 'Kost Rungkut Co Living Tipe C', 'Rungkut, Surabaya', 'Rungkut',
  'Jl. Rungkut Madya No. 30', 1850000, null, 'campur', 2, 4.6, 3, 'sharing', true,
  'Co-living dengan dapur bersama dan parkiran mobil, dekat kawasan industri SIER.',
  array['assets/images/cozy_2.jpg', 'assets/images/cozy_5.jpg'],
  array['Tipe ini maks 2 orang/kamar', 'Boleh pasutri'],
  array['WiFi', 'AC', 'Kasur', 'TV', 'Lemari'],
  array['K. Mandi Dalam', 'Water Heater', 'Kloset Duduk'],
  array['SIER', 'Jl. Rungkut Industri'],
  now() + interval '11 second'
),
(
  'darmo-indah', 'Kost Darmo Indah Tipe A', 'Wonokromo, Surabaya', 'Wonokromo',
  'Jl. Darmo Permai Selatan No. 4', 1100000, null, 'putri', 1, 4.5, 4, 'private', true,
  'Kost putri tenang di area Darmo, dekat Terminal Joyoboyo.',
  array['assets/images/cozy_3.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'Kipas Angin', 'Kasur', 'Meja', 'Kursi'],
  array['Kloset Duduk'],
  array['Terminal Joyoboyo', 'Kebun Binatang Surabaya'],
  now() + interval '12 second'
),
(
  'mulyorejo-unair', 'Kost Mulyorejo UNAIR Tipe A', 'Mulyorejo, Surabaya', 'Mulyorejo',
  'Jl. Mulyorejo Utara No. 22', 900000, 800000, 'putra', 1, 4.4, 5, 'private', true,
  'Kost putra sederhana, 10 menit ke UNAIR Kampus C.',
  array['assets/images/lukman.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tamu dilarang menginap'],
  array['WiFi', 'Kipas Angin', 'Kasur', 'Lemari'],
  array['Kloset Duduk'],
  array['UNAIR', 'Pantai Kenjeran'],
  now() + interval '13 second'
),
(
  'tenggilis-mejoyo', 'Kost Tenggilis Mejoyo Tipe B', 'Tenggilis Mejoyo, Surabaya', 'Tenggilis',
  'Jl. Tenggilis Mejoyo No. 41', 1250000, null, 'putri', 1, 4.6, 3, 'private', true,
  'Kost putri bersih dan aman, dekat UBAYA dan UPN.',
  array['assets/images/parami.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Jam malam pukul 22.00'],
  array['WiFi', 'AC', 'Kasur', 'Lemari', 'Meja'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['UBAYA', 'UPN Veteran'],
  now() + interval '14 second'
),
(
  'manyar-kertoarjo', 'Kost Manyar Kertoarjo Tipe C', 'Gubeng, Surabaya', 'Manyar',
  'Jl. Manyar Kertoarjo No. 15', 2100000, 1850000, 'campur', 2, 4.8, 1, 'sharing', true,
  'Kost campur modern dengan ruang tamu dan dapur bersama, dekat ITS dan Galaxy Mall.',
  array['assets/images/cozy_3.jpg', 'assets/images/cozy_5.jpg'],
  array['Tipe ini maks 2 orang/kamar', 'Boleh pasutri'],
  array['WiFi', 'AC', 'Kasur', 'TV', 'Lemari', 'Jendela'],
  array['K. Mandi Dalam', 'Water Heater', 'Kloset Duduk'],
  array['ITS', 'Galaxy Mall'],
  now() + interval '15 second'
),
(
  'wiyung-sakura', 'Kost Wiyung Sakura Tipe A', 'Wiyung, Surabaya', 'Wiyung',
  'Jl. Wiyung Indah No. 8', 850000, null, 'putra', 1, 4.2, 7, 'private', true,
  'Kost putra ekonomis di Surabaya Barat, dekat Terminal Bungurasih.',
  array['assets/images/lukman.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tamu dilarang menginap'],
  array['WiFi', 'Kipas Angin', 'Kasur', 'Meja'],
  array['Kloset Duduk'],
  array['Terminal Bungurasih', 'Stasiun Wonokromo'],
  now() + interval '16 second'
),
-- ===== Luar Surabaya =====
(
  'griya-kenanga', 'Kost Griya Kenanga Tipe A', 'Lenteng Agung, Jakarta Selatan', 'Lenteng Agung',
  'Jl. Lenteng Agung Raya No. 12', 1350000, 1150000, 'putri', 1, 4.7, 2, 'private', true,
  'Kost putri tenang dekat stasiun, cocok untuk mahasiswa dan karyawan.',
  array['assets/images/cozy_2.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur', 'Lemari'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['UI', 'Stasiun Lenteng Agung'],
  now() + interval '17 second'
),
(
  'the-hive-living', 'Kost The Hive Living Deluxe', 'Kebayoran Baru, Jakarta Selatan', 'Kebayoran Baru',
  'Jl. Wolter Monginsidi No. 21', 3200000, 2900000, 'campur', 2, 4.8, 1, 'sharing', true,
  'Co-living modern dengan dapur dan ruang tamu bersama.',
  array['assets/images/cozy_3.jpg', 'assets/images/cozy_5.jpg'],
  array['Tipe ini maks 2 orang/kamar', 'Boleh pasutri'],
  array['WiFi', 'AC', 'Kasur', 'TV', 'Lemari', 'Jendela'],
  array['K. Mandi Dalam', 'Water Heater', 'Kloset Duduk'],
  array['Halte Blok M', 'MRT Blok M'],
  now() + interval '18 second'
)
on conflict (id) do nothing;

-- ---------- 2. Foto (kos_foto), diambil dari kolom foto ----------
insert into public.kos_foto (kos_id, url, urutan)
select k.id, f.url, f.urutan
from public.kos k
cross join lateral unnest(k.foto) with ordinality as f(url, urutan)
where k.id in (
    'keputih-asri', 'gubeng-residence', 'rungkut-co-living', 'darmo-indah',
    'mulyorejo-unair', 'tenggilis-mejoyo', 'manyar-kertoarjo', 'wiyung-sakura',
    'griya-kenanga', 'the-hive-living')
  and not exists (select 1 from public.kos_foto kf where kf.kos_id = k.id);

-- ---------- 3. Fasilitas (kos_fasilitas), diambil dari kolom fasilitas ----------
insert into public.kos_fasilitas (kos_id, fasilitas_id)
select k.id, f.id
from public.kos k
join public.fasilitas f
  on f.nama = any (k.fasilitas_kamar || k.fasilitas_kamar_mandi)
where k.id in (
    'keputih-asri', 'gubeng-residence', 'rungkut-co-living', 'darmo-indah',
    'mulyorejo-unair', 'tenggilis-mejoyo', 'manyar-kertoarjo', 'wiyung-sakura',
    'griya-kenanga', 'the-hive-living')
  and not exists (
    select 1 from public.kos_fasilitas kf
    where kf.kos_id = k.id and kf.fasilitas_id = f.id
  );

-- ---------- 4. Kabar kos ----------
insert into public.kabar_kos (kos_id, isi, created_at)
select v.kos_id, v.isi, now() - v.lalu
from (values
  ('omah-bunda',        'Air panas di lantai 2 sudah diperbaiki dan kembali normal.',     interval '2 days'),
  ('paus-residence',    'WiFi diganti ke paket 100 Mbps untuk semua kamar.',              interval '3 days'),
  ('east-37',           'Tersisa 1 kamar, hubungi pengelola untuk survei.',               interval '1 day'),
  ('keputih-asri',      'Tersedia 6 kamar, survei setiap hari pukul 09.00-20.00.',        interval '1 day'),
  ('keputih-asri',      'Token listrik kini sudah termasuk dalam harga sewa.',            interval '8 days'),
  ('gubeng-residence',  'Promo bulan ini: potongan Rp200.000 untuk sewa 6 bulan.',        interval '2 days'),
  ('rungkut-co-living', 'Parkiran mobil diperluas, kini muat 10 kendaraan.',              interval '6 days'),
  ('mulyorejo-unair',   'Harga promo berlaku sampai akhir bulan untuk 5 kamar pertama.',  interval '3 days'),
  ('tenggilis-mejoyo',  'Kamar mandi dalam semua lantai sudah dicat ulang.',              interval '5 days'),
  ('manyar-kertoarjo',  'Tersisa 1 kamar terakhir, segera ajukan sewa.',                  interval '1 day'),
  ('manyar-kertoarjo',  'Dapur bersama kini buka sampai pukul 23.00.',                    interval '4 days'),
  ('wiyung-sakura',     'Tambahan 3 kamar baru siap huni minggu depan.',                  interval '2 days'),
  ('griya-kenanga',     'Kamar tipe A baru kosong, siap huni awal bulan depan.',          interval '1 day')
) as v(kos_id, isi, lalu)
where not exists (
  select 1 from public.kabar_kos kb where kb.kos_id = v.kos_id and kb.isi = v.isi
);

commit;