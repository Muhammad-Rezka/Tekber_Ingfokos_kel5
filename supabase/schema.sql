-- Skema database IngfoKos (tanpa data).
-- Jalankan sekali di Supabase Dashboard -> SQL Editor.

begin;

-- ---------- profil (lib/models/profil.dart, privasi.dart) ----------
create table public.profil (
  id             uuid primary key references auth.users (id) on delete cascade,
  nama_lengkap   text not null check (trim(nama_lengkap) <> ''),
  email          text not null,
  peran          text not null default 'user' check (peran in ('user', 'owner')),
  jenis_kelamin  text check (jenis_kelamin in ('Laki-laki', 'Perempuan')),
  tanggal_lahir  date,
  pekerjaan      text check (pekerjaan in ('Mahasiswa', 'Pelajar', 'Karyawan', 'Lainnya')),
  nama_kampus    text,
  status         text check (status in ('Belum Kawin', 'Kawin')),
  kontak_darurat text check (
    regexp_replace(kontak_darurat, '[\s-]', '', 'g') ~ '^(\+?[0-9]{8,15})?$'
  ),
  foto_url       text,
  -- Informasi umum wajib tampil, jadi tidak punya kolom.
  tampil_data_diri boolean not null default true,
  tampil_aktivitas boolean not null default true,
  tampil_pencarian boolean not null default true,
  created_at     timestamptz not null default now()
);

-- ---------- kos (lib/models/kos.dart) ----------
-- Deals = baris yang harga_promo-nya terisi.
create table public.kos (
  id             text primary key default gen_random_uuid()::text,
  nama           text not null,
  lokasi         text not null,
  daerah         text not null,
  harga_bulanan  integer not null check (harga_bulanan > 0),
  harga_promo    integer check (harga_promo > 0 and harga_promo < harga_bulanan),
  jenis          text not null check (jenis in ('putra', 'putri', 'campur')),
  kapasitas      smallint not null check (kapasitas > 0),
  rating         numeric(2, 1) not null default 0 check (rating between 0 and 5),
  sisa_kamar     smallint check (sisa_kamar >= 0),
  foto                  text[] not null default '{}',
  peraturan             text[] not null default '{}',
  fasilitas_kamar       text[] not null default '{}',
  fasilitas_kamar_mandi text[] not null default '{}',
  -- Kampus, jalan, atau halte terdekat untuk pencarian.
  terdekat              text[] not null default '{}',
  created_at     timestamptz not null default now()
);

-- ---------- pengajuan sewa (Sewa Kamar, Riwayat Pengajuan, Riwayat Kos) ----------
create table public.pengajuan_sewa (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid not null default auth.uid()
                  references public.profil (id) on delete cascade,
  kos_id        text not null references public.kos (id),
  tanggal_mulai date not null,
  durasi_bulan  smallint not null check (durasi_bulan in (1, 3, 6, 12, 24)),
  status        text not null default 'menunggu'
                  check (status in ('menunggu', 'disetujui', 'ditolak', 'dibatalkan', 'selesai')),
  created_at    timestamptz not null default now()
);

create index pengajuan_sewa_user_id_idx on public.pengajuan_sewa (user_id);

-- ---------- profil dibuat otomatis saat Sign Up ----------
create function public.buat_profil()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profil (id, nama_lengkap, email)
  values (
    new.id,
    coalesce(
      nullif(trim(new.raw_user_meta_data ->> 'nama_lengkap'), ''),
      nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''),
      'Pengguna'
    ),
    coalesce(new.email, '')
  );
  return new;
end;
$$;

create trigger buat_profil_setelah_daftar
  after insert on auth.users
  for each row execute function public.buat_profil();

-- ---------- hak akses ----------
alter table public.profil         enable row level security;
alter table public.kos            enable row level security;
alter table public.pengajuan_sewa enable row level security;

revoke all on public.profil, public.kos, public.pengajuan_sewa
  from anon, authenticated;

-- Kos: semua boleh membaca. Isi data lewat Dashboard.
grant select on public.kos to anon, authenticated;
create policy "kos bisa dibaca semua" on public.kos
  for select to anon, authenticated using (true);

-- Profil: hanya milik sendiri; id dan email tidak bisa diubah dari aplikasi.
grant select on public.profil to authenticated;
grant update (
  nama_lengkap, peran, jenis_kelamin, tanggal_lahir, pekerjaan, nama_kampus,
  status, kontak_darurat, foto_url,
  tampil_data_diri, tampil_aktivitas, tampil_pencarian
) on public.profil to authenticated;
create policy "baca profil sendiri" on public.profil
  for select to authenticated using ((select auth.uid()) = id);
create policy "ubah profil sendiri" on public.profil
  for update to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

-- Pengajuan: baca dan buat milik sendiri; status diubah lewat Dashboard.
grant select on public.pengajuan_sewa to authenticated;
grant insert (user_id, kos_id, tanggal_mulai, durasi_bulan)
  on public.pengajuan_sewa to authenticated;
create policy "baca pengajuan sendiri" on public.pengajuan_sewa
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "buat pengajuan sendiri" on public.pengajuan_sewa
  for insert to authenticated with check ((select auth.uid()) = user_id);

commit;
