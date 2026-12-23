kata: KUNCI
judul: Password & API key: aman saat pakai AI
ket: Ceklis dari panduan resmi NIST, OpenAI, dan GitHub.
kelompok: aman
tayang: 9 Des 2026
urut: 53
---
## Password

- Minimal 15 karakter, atau 8 kalau pakai verifikasi dua langkah. Pakai frasa panjang.
- Pakai password manager.
- Ganti hanya kalau ada tanda bocor.
- Nyalakan verifikasi dua langkah di email, bank, dan akun AI.

## API key

- Jangan taruh di website atau aplikasi HP, dan jangan commit ke GitHub.
- Simpan di environment variable (file `.env`, jangan di-commit).
- Kunci unik per orang, beri tanggal kedaluwarsa, rotasi, dan pantau pemakaiannya.
- Terlanjur bocor? Cabut kuncinya dan buat baru. Secret scanning GitHub gratis untuk repo publik.

> **Saat chat dengan AI:** jangan tempel password, API key, token, atau kode OTP. Tulis `[KUNCI]` sebagai pengganti.

@berkas ceklis-kunci.pdf | Versi PDF (7 halaman)

Sumber: NIST SP 800-63B; help.openai.com, "Best practices for API key safety"; docs.github.com, "About secret scanning".
