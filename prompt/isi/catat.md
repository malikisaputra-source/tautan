kata: CATAT
judul: Chat WA jadi catatan pengeluaran rapi
ket: 7 prompt: tabel pengeluaran, ringkasan mingguan, CSV, sampai laporan untuk keluarga.
kelompok: usaha
alat: Claude
tayang: 11 Des 2026
urut: 33
---
Salin chat catatan pengeluaranmu dari WA, lalu kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ini chat WA catatan keuangan tokoku minggu ini: [tempel chat]. Ubah jadi tabel: tanggal, barang/keterangan, kategori, nominal (angka penuh, contoh 140000), jenis (pengeluaran/pemasukan). Kalau ada pesan ralat, pakai angka yang terakhir. Pesan yang dobel atau tidak jelas JANGAN dimasukkan, taruh di daftar 'perlu dicek' beserta alasannya.
```

```prompt Prompt 2 dari 7
[Jawab daftar 'perlu dicek', contoh: "Gula itu cuma sekali beli. Transfer Pak X itu Rp300.000 untuk ongkos antar."] Masukkan semuanya, lalu tampilkan tabel lengkap yang sudah final.
```

```prompt Prompt 3 dari 7
Buat ringkasan minggu ini: total per kategori (urut dari terbesar, dengan persen), total pengeluaran, total pemasukan, dan selisihnya. Pakai angka dari tabel saja.
```

```prompt Prompt 4 dari 7
Ubah tabel final jadi CSV dengan kolom: tanggal (YYYY-MM-DD), keterangan, kategori, nominal, jenis. Pemisah koma, nominal angka polos tanpa titik. Tulis CSV-nya saja, siap aku tempel ke Google Sheets.
```

```prompt Prompt 5 dari 7
Buatkan aturan format chat singkat (maks. 5 baris) yang bisa aku pin di grup WA keluarga/karyawan, supaya ke depan setiap catatan langsung jelas: nominal, keluar/masuk, dan untuk apa. Kasih 3 contoh pesan yang benar.
```

```prompt Prompt 6 dari 7
Dari data minggu ini, beri 3 saran berhemat, masing-masing dengan angka dari data. Jangan menebak di luar data; kalau butuh info tambahan, tulis sebagai pertanyaan.
```

```prompt Prompt 7 dari 7
Tulis laporan mingguan ini sebagai pesan WhatsApp untuk [suami/istri/partner] (maks. 8 baris), angka penting saja, bahasa santai.
```

## Berkas contoh

@berkas contoh-chat-pengeluaran-fiktif.txt | Contoh chat WA (fiktif)

## Catatan dari ujiku

- Cek ulang total dengan kalkulator atau Sheets.
- Baca ulang pesan dari prompt 7 sebelum dikirim. Di ujiku Claude menambah satu kalimat yang tidak ada di data.
- Samarkan nama dan nomor pelanggan sebelum ditempel.
