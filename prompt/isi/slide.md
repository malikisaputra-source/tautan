kata: SLIDE
judul: Laporan bulanan jadi slide investor
ket: 7 prompt: cek angka, metrik kunci, kerangka 8 slide, latihan tanya jawab, sampai cek ulang.
kelompok: usaha
alat: Claude
tayang: 20 Des 2026
urut: 35
---
Siapkan laporan bulananmu (penjualan per minggu, jumlah transaksi, HPP, biaya tetap), lalu kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ini laporan bulanan usahaku: [tempel laporan]. Sebelum apa pun, periksa datanya: jumlahkan ulang semua total, cari angka yang tidak konsisten, tanggal yang bolong, dan angka yang tidak biasa. JANGAN ubah angka apa pun, cukup tandai dan tanyakan ke aku.
```

```prompt Prompt 2 dari 7
Jawabanku: [jawab pertanyaan Claude]. Sekarang hitung metrik kunci bulan ini vs bulan lalu: pertumbuhan penjualan (dengan DAN tanpa pesanan sekali/tidak rutin), rata-rata belanja per transaksi, margin kotor, laba operasional. Tunjukkan rumus dan angkanya di tabel supaya bisa aku cek.
```

```prompt Prompt 3 dari 7
Ceritakan kondisi usahaku dalam 5 poin untuk calon investor. Pisahkan dengan jelas: FAKTA dari data vs DUGAAN yang perlu dibuktikan. Jangan membesar-besarkan.
```

```prompt Prompt 4 dari 7
Buat kerangka 8 slide pitch ke investor untuk pendanaan [jumlah & tujuan]. Judul tiap slide harus berupa kesimpulan (bukan "Data Penjualan"), plus 1 kalimat isi utama. Pakai hanya angka dari data dan perhitungan tadi.
```

```prompt Prompt 5 dari 7
Untuk tiap slide: tulis isi slide (maks 25 kata), saran grafik yang paling cocok (jenis grafik + data apa), dan catatan pembicara 2 kalimat.
```

```prompt Prompt 6 dari 7
Kamu sekarang investor yang skeptis. Ajukan 5 pertanyaan tersulit tentang pitch ini, lalu beri jawaban jujur yang bisa aku pakai. Kalau datanya belum cukup untuk menjawab, bilang data apa yang harus aku siapkan.
```

```prompt Prompt 7 dari 7
Periksa ulang semua slide dan catatan terhadap laporan asli dan jawabanku. Tandai: angka yang salah hitung, angka yang tidak ada di data, klaim yang terlalu optimis. Hitung ulang benar-benar. Jujur kalau ada kesalahanmu sendiri, lalu beri versi perbaikannya.
```

## Berkas contoh

@berkas contoh-laporan-bulanan-fiktif.txt | Contoh laporan bulanan (fiktif)

## Catatan dari ujiku

- Di ujiku Claude menemukan total yang selisih Rp1 juta (prompt 1), dan pertumbuhan 19% yang ternyata cuma 3,9% tanpa satu pesanan besar (prompt 2).
- Di prompt 7 Claude mengakui klaim "margin stabil" dan kalimat "sedang kami telusuri" padahal belum dilakukan.
- Hasilnya berupa teks. Slide-nya tetap kamu susun sendiri di PowerPoint atau Canva.
- Ini bukan nasihat investasi. Cek ulang angkamu, dan jangan tempel data pribadi pelanggan.
