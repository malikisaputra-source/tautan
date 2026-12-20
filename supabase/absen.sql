-- Absen + feedback + pelunasan di akhir kelas Rakn Academy (/academy/absen)
-- Jalankan di Supabase: SQL Editor > New query > tempel > Run. Aman dijalankan ulang. Butuh tabel pendaftar_academy (academy.sql).
-- Data TIDAK bisa dibaca publik. Lihat di Table Editor > absen_academy, atau pakai query di bawah.
create table if not exists public.absen_academy (
  id bigserial primary key,
  batch text not null check (char_length(batch) between 1 and 40),
  nama text not null check (char_length(nama) between 2 and 80),
  wa text not null check (wa ~ '^[0-9+]{9,16}$'),
  usaha text check (char_length(usaha) <= 100),
  kode text,                                   -- kode pendaftaran (RA2-xxx) bila nomor WA cocok
  waktu timestamptz not null default now()
);
-- 20 Des 2026: feedback & pelunasan
alter table public.absen_academy
  add column if not exists rating smallint check (rating between 1 and 5),
  add column if not exists berguna text check (char_length(berguna) <= 600),
  add column if not exists perbaikan text check (char_length(perbaikan) <= 600),
  add column if not exists testimoni text check (char_length(testimoni) <= 600),
  add column if not exists izin_testimoni boolean not null default false,
  add column if not exists lanjutan text check (lanjutan in ('Ya','Mungkin','Belum')),
  add column if not exists bayar text check (bayar in ('Sudah lunas','Transfer','Tunai')),
  add column if not exists nominal integer check (nominal between 0 and 5000000),
  add column if not exists pengirim text check (char_length(pengirim) <= 80),
  add column if not exists status_bayar text not null default 'cek' check (status_bayar in ('cek','lunas'));
alter table public.absen_academy enable row level security;   -- tanpa policy: tidak bisa dibaca/ditulis langsung
revoke all on public.absen_academy from anon, authenticated;

-- isi absen + feedback + pelunasan (dipanggil dari browser dengan anon key); mengembalikan jam absen pertama.
-- Nomor WA yang sama di batch yang sama tidak dobel: isian terbaru menimpa, jam absen tetap yang pertama.
drop function if exists public.isi_absen_academy(text, text, text, text);
create or replace function public.isi_penutup_academy(
  p_batch text, p_nama text, p_wa text, p_usaha text,
  p_rating int, p_berguna text, p_perbaikan text, p_testimoni text, p_izin boolean, p_lanjutan text,
  p_bayar text, p_nominal int, p_pengirim text)
returns timestamptz language plpgsql security definer set search_path = public as $$
declare
  v_wa text := regexp_replace(coalesce(p_wa, ''), '[^0-9+]', '', 'g');
  v_inti text := regexp_replace(regexp_replace(coalesce(p_wa, ''), '[^0-9+]', '', 'g'), '^(\+?62|0)', '');
  v_id bigint; v_waktu timestamptz;
begin
  select id into v_id from absen_academy
   where batch = p_batch and regexp_replace(wa, '^(\+?62|0)', '') = v_inti limit 1;
  if v_id is null then
    insert into absen_academy (batch, nama, wa, kode)
    values (p_batch, trim(p_nama), v_wa,
            (select kode from pendaftar_academy
              where batch = p_batch and status <> 'batal' and regexp_replace(wa, '^(\+?62|0)', '') = v_inti limit 1))
    returning id into v_id;
  end if;
  update absen_academy set
    nama = trim(p_nama), usaha = nullif(trim(coalesce(p_usaha, '')), ''),
    rating = p_rating, berguna = nullif(trim(coalesce(p_berguna, '')), ''),
    perbaikan = nullif(trim(coalesce(p_perbaikan, '')), ''), testimoni = nullif(trim(coalesce(p_testimoni, '')), ''),
    izin_testimoni = coalesce(p_izin, false), lanjutan = p_lanjutan,
    bayar = p_bayar, nominal = p_nominal, pengirim = nullif(trim(coalesce(p_pengirim, '')), '')
  where id = v_id
  returning waktu into v_waktu;
  return v_waktu;
end $$;

revoke all on function public.isi_penutup_academy(text, text, text, text, int, text, text, text, boolean, text, text, int, text) from public;
grant execute on function public.isi_penutup_academy(text, text, text, text, int, text, text, text, boolean, text, text, int, text) to anon;

-- ===== Query untuk Maliki (jalankan di SQL Editor kapan saja) =====
-- Daftar hadir + pelunasan:
--   select to_char(waktu at time zone 'Asia/Jakarta', 'HH24:MI') jam, nama, usaha, coalesce(kode, '(tidak cocok)') kode,
--          bayar, nominal, pengirim, status_bayar
--   from absen_academy where batch = 'Batch 2' order by waktu;
-- Feedback:
--   select nama, rating, lanjutan, berguna, perbaikan, testimoni, izin_testimoni
--   from absen_academy where batch = 'Batch 2' order by rating nulls last;
--   select round(avg(rating), 2) rata_rata, count(rating) responden from absen_academy where batch = 'Batch 2';
-- Tandai lunas setelah cek mutasi:  update absen_academy set status_bayar = 'lunas' where kode = 'RA2-001';
-- Pendaftar yang belum absen:
--   select p.kode, p.nama, p.wa from pendaftar_academy p
--   where p.batch = 'Batch 2' and p.status <> 'batal'
--     and not exists (select 1 from absen_academy a where a.batch = p.batch
--                     and regexp_replace(a.wa, '^(\+?62|0)', '') = regexp_replace(p.wa, '^(\+?62|0)', ''))
--   order by p.kode;
