-- Data contoh IngfoKos. Jalankan di SQL Editor setelah schema.sql.
-- Aman dijalankan ulang: baris yang sudah ada dilewati.

begin;

-- Akun yang mendaftar sebelum schema.sql dijalankan belum punya profil.
insert into public.profil (id, nama_lengkap, email)
select
  id,
  coalesce(
    nullif(trim(raw_user_meta_data ->> 'nama_lengkap'), ''),
    nullif(trim(raw_user_meta_data ->> 'full_name'), ''),
    'Pengguna'
  ),
  coalesce(email, '')
from auth.users
on conflict (id) do nothing;

-- created_at dibuat berurutan karena dipakai untuk urutan tampil.
insert into public.kos (
  id, nama, lokasi, daerah, harga_bulanan, harga_promo, jenis, kapasitas,
  rating, sisa_kamar, foto, peraturan, fasilitas_kamar, fasilitas_kamar_mandi,
  terdekat, created_at
) values
(
  'omah-bunda', 'Kost Omah Bunda Baitussalam A', 'Beji, Depok', 'Beji',
  1880000, 1480000, 'putri', 1, 4.9, null,
  array['assets/images/omah.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['ITS', 'UI', 'Jl. Gebang Lor No. 99'],
  now() + interval '1 second'
),
(
  'abel-kalideres', 'Kost Abel Tipe B Kalideres', 'Kali Deres, Jakarta Barat', 'Kali Deres',
  1500000, 1200000, 'putri', 1, 4.6, null,
  array['assets/images/abel.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur', 'Akses 24 Jam'],
  array['Kloset Duduk'],
  array['ITS', 'Jl. Gebang Lor No. 99'],
  now() + interval '2 second'
),
(
  'paus-residence', 'Kost Paus Residence Tipe A', 'Pulo Gadung, Jakarta Timur', 'Pulo Gadung',
  3000000, 2827000, 'campur', 1, 4.8, null,
  array['assets/images/paus.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['ITS', 'Jl. Gebang Lor No. 99', 'Halte Cawang Uki'],
  now() + interval '3 second'
),
(
  'lukman-syariah', 'Kost Lukman Syariah Tipe A', 'Pasar Minggu, Jakarta Selatan', 'Pasar Minggu',
  1100000, 975000, 'putra', 1, 4.6, null,
  array['assets/images/lukman.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'Akses 24 Jam', 'Kasur'],
  array[]::text[],
  array['ITS', 'Jl. Gebang Lor No. 99'],
  now() + interval '4 second'
),
(
  'east-37', 'Kost East 37 Tipe C Timur', 'Tebet, Jakarta Selatan', 'Tebet',
  2450000, null, 'putra', 1, 4.9, 1,
  array['assets/images/east.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['ITS', 'Jl. Gebang Lor No. 99', 'Stasiun Gubeng'],
  now() + interval '5 second'
),
(
  'rumah-adel', 'Kost Rumah Adel Tipe B', 'Makasar, Jakarta Timur', 'Makasar',
  1200000, null, 'putra', 2, 5.0, null,
  array['assets/images/adel.jpg'],
  array['Tipe ini maks 2 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur'],
  array['Kloset Duduk'],
  array['ITS', 'Jl. Gebang Lor No. 99', 'Halte Cawang Uki'],
  now() + interval '6 second'
),
(
  'parami-suites', 'Kost Parami Suites Co Living Tipe A', 'Kelapa Dua, Tangerang', 'Kecamatan Kelapa Dua',
  2200000, null, 'putri', 1, 4.9, 3,
  array['assets/images/parami.jpg'],
  array['Tipe ini maks 1 orang/kamar', 'Tidak boleh bawa anak kecil'],
  array['WiFi', 'AC', 'Kasur'],
  array['K. Mandi Dalam', 'Kloset Duduk'],
  array['ITS', 'UI', 'Jl. Gebang Lor No. 99'],
  now() + interval '7 second'
),
(
  'cozy-raden-saleh', 'Kost Cozy Coliving Raden Saleh Deluxe Window', 'Menteng, Jakarta Pusat', 'Menteng',
  4000000, null, 'campur', 1, 5.0, null,
  array[
    'assets/images/cozy_1.jpg', 'assets/images/cozy_2.jpg',
    'assets/images/cozy_3.jpg', 'assets/images/cozy_4.jpg',
    'assets/images/cozy_5.jpg', 'assets/images/cozy_6.jpg',
    'assets/images/cozy_7.jpg', 'assets/images/cozy_8.jpg'
  ],
  array['Tipe ini maks 2 orang/kamar', 'Boleh pasutri', 'Tidak boleh bawa anak kecil'],
  array['AC', 'Meja', 'Kursi', 'Kasur', 'TV'],
  array['K. Mandi Dalam', 'Water Heater', 'Kloset Duduk'],
  array['ITS', 'UI', 'Jl. Gebang Lor No. 99'],
  now() + interval '8 second'
)
on conflict (id) do nothing;

commit;
