kata: CELAH
judul: 5 celah aplikasi buatan AI
ket: Ceklis sebelum aplikasi buatan AI-mu online, dengan link sumber resminya.
kelompok: aman
tayang: 16 Des 2026
urut: 55
---
## 1. Kunci rahasia di frontend

Cari `sb_secret` atau `service_role` di kode yang jalan di browser. Di browser hanya boleh publishable key (dulu namanya anon). [Panduan Supabase](https://supabase.com/docs/guides/api/api-keys)

## 2. Tabel tanpa RLS

Nyalakan Row Level Security di setiap tabel, lalu buat policy. RLS aktif tanpa policy berarti data tidak bisa diambil lewat API: aman, tapi aplikasinya belum jalan. [Panduan Supabase](https://supabase.com/docs/guides/database/postgres/row-level-security)

## 3. Form cuma dicek di browser

Server wajib cek ulang isi form: format, batas panjang, dan angka yang masuk akal. [Panduan OWASP](https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html)

## 4. File .env ikut ke GitHub

Masukkan `.env` ke `.gitignore`. Kalau pernah ter-upload, ganti (rotate) kuncinya dulu. Menghapus file saja tidak cukup, karena masih ada di riwayat git. [Panduan GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository)

## 5. Data pelanggan di log

Jangan catat password, token, nomor HP, alamat, atau isi form sensitif. Catat id pesanan saja. [Panduan OWASP](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html)
