-- Pendaftaran Rakn Academy (/academy)
-- Jalankan sekali di Supabase: SQL Editor > New query > tempel > Run.
-- Data pendaftar TIDAK bisa dibaca publik. Lihat di Table Editor > pendaftar_academy.
create table if not exists public.pendaftar_academy (
  id bigserial primary key,
  kode text unique,
  batch text not null check (char_length(batch) between 1 and 40),
  nama text not null check (char_length(nama) between 2 and 80),
  wa text not null check (wa ~ '^[0-9+ ]{9,16}$'),
  email text not null check (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$' and char_length(email) <= 120),
  peran text not null check (peran in ('Kreator','Agency','Business owner')),
  laptop text not null check (laptop in ('Mac','Windows')),
  langganan text not null check (langganan in ('Claude','ChatGPT','Google AI','Belum')),
  status text not null default 'menunggu bayar' check (status in ('menunggu bayar','lunas','batal')),
  waktu timestamptz not null default now()
);
alter table public.pendaftar_academy enable row level security;   -- tanpa policy: tidak bisa dibaca/ditulis langsung
revoke all on public.pendaftar_academy from anon, authenticated;

-- daftar (dipanggil dari browser dengan anon key); mengembalikan kode pendaftaran, mis. RA1-007
create or replace function public.daftar_academy(p_batch text, p_nama text, p_wa text, p_email text, p_peran text, p_laptop text, p_langganan text)
returns text language plpgsql security definer set search_path = public as $$
declare v_id bigint; v_kode text; v_wa text := regexp_replace(p_wa, '[^0-9+]', '', 'g');
begin
  -- nomor WA yang sama di batch yang sama tidak dobel: kembalikan kode lamanya
  select kode into v_kode from pendaftar_academy where batch = p_batch and wa = v_wa and status <> 'batal' limit 1;
  if v_kode is not null then return v_kode; end if;
  insert into pendaftar_academy (batch, nama, wa, email, peran, laptop, langganan)
  values (p_batch, trim(p_nama), v_wa, lower(trim(p_email)), p_peran, p_laptop, p_langganan)
  returning id into v_id;
  v_kode := 'RA' || regexp_replace(p_batch, '[^0-9]', '', 'g') || '-' || lpad((select count(*) from pendaftar_academy where batch = p_batch and id <= v_id)::text, 3, '0');
  update pendaftar_academy set kode = v_kode where id = v_id;
  return v_kode;
end $$;

-- jumlah kursi terisi per batch (publik, hanya angka; yang batal tidak dihitung)
create or replace function public.kursi_academy(p_batch text)
returns bigint language sql stable security definer set search_path = public as $$
  select count(*) from pendaftar_academy where batch = p_batch and status <> 'batal';
$$;

revoke all on function public.daftar_academy(text, text, text, text, text, text, text) from public;
revoke all on function public.kursi_academy(text) from public;
grant execute on function public.daftar_academy(text, text, text, text, text, text, text) to anon;
grant execute on function public.kursi_academy(text) to anon;
