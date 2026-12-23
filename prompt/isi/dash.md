kata: DASH
judul: File penjualan jadi dashboard di HP
ket: 7 prompt: cek data, ringkasan, dashboard, saran bulan depan, sampai laporan WhatsApp.
kelompok: usaha
alat: Claude
tayang: 10 Des 2026
urut: 31
---
Unggah file CSV/Excel penjualanmu, lalu kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ini data penjualan tokoku bulan [bulan] (CSV/Excel). Periksa dulu: tanggal tidak valid, total yang tidak sama dengan jumlah × harga, atau baris ganjil. Tampilkan tabel: baris, masalah, saran. Jangan ubah datanya dulu.
```

```prompt Prompt 2 dari 7
Perbaiki baris itu sesuai saranmu. Lalu buat ringkasan: total omzet, total terjual, produk terlaris, hari paling ramai, porsi tiap kanal. Pakai angka dari data saja.
```

```prompt Prompt 3 dari 7
Buat dashboard dari data yang sudah diperbaiki, artifact satu halaman yang rapi dibuka di HP: 4 kartu angka, grafik omzet harian, grafik per produk, porsi kanal. Jangan menambah angka yang tidak ada di data.
```

```prompt Prompt 4 dari 7
Di layar HP lebar 375 px, [sebut bagian yang terpotong]. Perbaiki supaya muat, tanpa mengubah isi datanya.
```

```prompt Prompt 5 dari 7
Dari data ini, beri 3 saran untuk bulan depan, masing-masing dengan angka pendukung dari data. Jangan menebak alasan di luar data; kalau butuh info tambahan, tulis sebagai pertanyaan.
```

```prompt Prompt 6 dari 7
Tulis versi ringkas laporan ini sebagai pesan WhatsApp untuk tim (maks. 8 baris), angka penting saja, bahasa santai.
```

```prompt Prompt 7 dari 7
Aku mau menawarkan jasa bikin dashboard penjualan seperti ini ke UMKM lain. Tulis pesan WhatsApp penawaran yang sopan, maks. 6 kalimat, sebut apa yang mereka dapat, isi harga dengan [harga].
```

## Berkas contoh

@berkas contoh-penjualan-fiktif.csv | Contoh data penjualan (fiktif)

## Catatan dari ujiku

- Cek ulang angka penting dengan kalkulator atau Sheets.
- Samarkan nama dan nomor pelanggan sebelum diunggah.
