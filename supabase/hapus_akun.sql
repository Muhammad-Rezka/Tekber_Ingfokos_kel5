-- Jalankan sekali di Supabase: SQL Editor -> New query -> Run.
-- Fungsi ini dipanggil aplikasi lewat supabase.rpc('hapus_akun').
-- Pengguna hanya bisa menghapus akunnya sendiri (auth.uid()).
create or replace function public.hapus_akun()
returns void
language plpgsql
security definer
set search_path = public, auth
as $$
begin
  if auth.uid() is null then
    raise exception 'Tidak ada sesi masuk';
  end if;

  -- Hapus baris profil dulu (aman walau sudah cascade).
  delete from public.profil where id = auth.uid();

  -- Hapus akun login.
  delete from auth.users where id = auth.uid();
end;
$$;

revoke all on function public.hapus_akun() from public, anon;
grant execute on function public.hapus_akun() to authenticated;
