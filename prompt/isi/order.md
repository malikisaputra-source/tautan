kata: ORDER
judul: Voice note pesanan jadi tabel order
ket: 1 prompt yang mengubah pesanan pelanggan jadi CSV, lengkap dengan hal yang perlu ditanyakan.
kelompok: usaha
alat: Claude
tayang: 14 Des 2026
urut: 37
---
Cara ini manual dan gratis, dan sudah aku uji.

1. Ubah voice note jadi teks. Bisa pakai fitur transkrip bawaan HP, atau Whisper di laptop.
2. Tempel ke Claude pakai prompt di bawah. Ganti nama toko, tanggal, dan transkripnya.
3. Simpan hasilnya sebagai .csv, lalu di Google Sheets pilih File → Impor.
4. Cek kolom `perlu_ditanyakan`, dan tanyakan ke pelanggan sebelum pesanan diproses.

```prompt voice-note-ke-order
Kamu membantu toko kue rumahan mencatat pesanan dari voice note pelanggan (sudah ditranskripsi otomatis, bisa ada salah dengar). Hari ini [HARI, TANGGAL].

Ubah tiap pesan menjadi baris CSV dengan kolom persis:
tanggal_masuk,nama,no_hp,produk,jumlah,tanggal_ambil_antar,jam,alamat_atau_ambil,catatan,perlu_ditanyakan

Aturan:
- Satu produk = satu baris.
- Jangan mengarang. Kalau suatu info tidak disebut atau tidak jelas, kosongkan kolomnya dan tulis pertanyaannya di kolom perlu_ditanyakan.
- Tanggal tulis YYYY-MM-DD hanya kalau pasti dari teks; hari seperti "Sabtu" boleh diubah ke tanggal terdekat setelah hari ini.
- Keluarkan HANYA CSV (dengan header), tanpa penjelasan.

Transkrip:
[TEMPEL TRANSKRIP DI SINI]
```

> **Catatan dari ujiku.** Suara di ujiku jernih. Rekaman HP yang bising atau berlogat kental bisa lebih banyak salah dengarnya.

## Mau otomatis dari Telegram?

Bisa dirangkai di n8n, tapi alur ini **belum aku uji dari awal sampai akhir**. Urutannya: Telegram Trigger → transkrip suara → AI dengan prompt di atas → Google Sheets.

- Bot Telegram dibuat lewat @BotFather. n8n-nya harus bisa dibuka lewat HTTPS. [Panduan Telegram Trigger](https://docs.n8n.io/integrations/builtin/trigger-nodes/n8n-nodes-base.telegramtrigger/)
- Transkrip suara memakai API key OpenAI yang berbayar, maksimal 25 MB per file. [Panduan node audio](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-langchain.openai/audio-operations/)
- AI penyusun tabelnya juga butuh API key. Claude Pro tidak termasuk API, jadi biayanya terpisah.
- Hasilnya ditulis ke Sheets dengan operasi Append Row. [Panduan Google Sheets](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.googlesheets/)
