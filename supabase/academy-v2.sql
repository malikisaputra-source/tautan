-- Rakn Academy v2: "tampung dulu" (5 Des 2026). Jalankan SETELAH academy.sql. Tidak menghapus data.
-- Form cukup nama + WA; email & voucher opsional; peran/laptop/langganan ditanya saat follow-up WA.
alter table public.pendaftar_academy
  alter column email drop not null,
  alter column peran drop not null,
  alter column laptop drop not null,
  alter column langganan drop not null,
  add column if not exists voucher text check (char_length(voucher) <= 30),
  add column if not exists catatan text;

-- pilihan lama terlalu sempit (halaman sempat mengirim "Claude Pro: sudah") → cukup batasi panjang
alter table public.pendaftar_academy drop constraint if exists pendaftar_academy_langganan_check;
alter table public.pendaftar_academy add constraint pendaftar_academy_langganan_check check (char_length(langganan) <= 60);

-- status: lead → dihubungi → menunggu bayar → dp → lunas (atau batal)
alter table public.pendaftar_academy drop constraint if exists pendaftar_academy_status_check;
alter table public.pendaftar_academy add constraint pendaftar_academy_status_check
  check (status in ('lead','dihubungi','menunggu bayar','dp','lunas','batal'));

-- kursi terisi = hanya yang sudah DP / lunas (keputusan Maliki 5 Des).
-- Pendaftar lama yang sudah transfer DP: ubah statusnya ke 'dp' di Table Editor.
create or replace function public.kursi_academy(p_batch text)
returns bigint language sql stable security definer set search_path = public as $$
  select count(*) from pendaftar_academy where batch = p_batch and status in ('dp','lunas');
$$;
alter table public.pendaftar_academy alter column status set default 'lead';

create or replace function public.daftar_academy_lead(p_batch text, p_nama text, p_wa text, p_email text default null, p_voucher text default null)
returns text language plpgsql security definer set search_path = public as $$
declare v_id bigint; v_kode text; v_wa text := regexp_replace(p_wa, '[^0-9+]', '', 'g');
  v_email text := nullif(lower(trim(coalesce(p_email, ''))), '');
  v_voucher text := nullif(upper(trim(coalesce(p_voucher, ''))), '');
begin
  select kode into v_kode from pendaftar_academy where batch = p_batch and wa = v_wa and status <> 'batal' limit 1;
  if v_kode is not null then
    -- daftar ulang: lengkapi email/voucher yang tadinya kosong
    update pendaftar_academy set email = coalesce(email, v_email), voucher = coalesce(voucher, v_voucher) where kode = v_kode;
    return v_kode;
  end if;
  insert into pendaftar_academy (batch, nama, wa, email, voucher) values (p_batch, trim(p_nama), v_wa, v_email, v_voucher)
  returning id into v_id;
  v_kode := 'RA' || regexp_replace(p_batch, '[^0-9]', '', 'g') || '-' || lpad((select count(*) from pendaftar_academy where batch = p_batch and id <= v_id)::text, 3, '0');
  update pendaftar_academy set kode = v_kode where id = v_id;
  return v_kode;
end $$;

revoke all on function public.daftar_academy_lead(text, text, text, text, text) from public;
grant execute on function public.daftar_academy_lead(text, text, text, text, text) to anon;
