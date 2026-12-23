kata: STRUK
judul: Foto struk jadi laporan pengeluaran
ket: 2 prompt: baca struk jadi tabel, lalu ubah jadi CSV untuk Google Sheets.
kelompok: usaha
tayang: 5 Des 2026
urut: 32
---
Tutup nama dan nomor kartu di struk, foto, lalu kirim fotonya bersama prompt pertama.

```prompt Prompt 1: baca struk
Baca struk ini. Buat tabel:
tanggal, toko, barang, harga,
kategori (bahan baku / operasional / pribadi).
Pakai TOTAL setelah diskon.
Jumlahkan per kategori.
Kalau ada yang tidak terbaca, tulis "tidak terbaca", jangan menebak.
```

```prompt Prompt 2: siap masuk spreadsheet
Ubah tabel tadi jadi format CSV, pisahkan dengan koma.
```

## Masuk ke Google Sheets

Tempel hasil CSV di kolom A, lalu pilih Data → Pisahkan teks menjadi kolom. Template kolomnya bisa diunduh di sini:

@berkas template-struk.csv | Template kolom struk

> **Catatan dari ujiku.** Total di 3 struk asli terbaca benar. Tapi nama barang yang disingkat kasir (misalnya "Y.B.BAT") tetap harus kamu cek sendiri.
