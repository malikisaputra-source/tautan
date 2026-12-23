kata: KALENDER
judul: 1 produk jadi kalender konten 30 hari
ket: 7 prompt: dari tanya jawab, pilar konten, kalender, caption, sampai CSV untuk Google Sheets.
kelompok: jualan
alat: Claude
urut: 12
daftar: tidak
---
Kirim berurutan di chat yang sama. Isi bagian yang disorot dengan data usahamu.

```prompt Prompt 1 dari 7
Aku jualan 1 produk. Data: [nama produk, ukuran, harga, dibuat di mana, izin yang SUDAH dan BELUM ada (PIRT/BPOM/halal), kapasitas produksi, hari libur, cara jualan & kirim, siapa pembelinya]. Aku mau kalender konten Instagram 30 hari untuk [bulan tahun]. Sebelum membuat apa pun, tanyakan maksimal 5 hal yang paling kamu butuhkan dari aku. Jangan buat kalendernya dulu.
```

```prompt Prompt 2 dari 7
Jawabanku: [jawab pertanyaannya: berapa kali bisa posting, keunggulan produk, testimoni yang ada, promo & tanggalnya, mau tampil wajah atau tidak]. Sekarang buat 5 pilar konten untuk produkku, masing-masing 1 kalimat tujuan + persentase porsinya dalam 30 hari.
```

```prompt Prompt 3 dari 7
Buat kalender konten [tanggal awal–akhir] dalam tabel: tanggal, hari, pilar, format (feed/carousel/reels/story), ide judul. Aturan: reels maksimal [n] per minggu, promo hanya [tanggal], jangan ada klaim yang tidak ada di data aku.
```

```prompt Prompt 4 dari 7
Tulis caption lengkap untuk 7 hari pertama sesuai kalender tadi. Tiap caption: hook kalimat pertama, isi, ajakan, maksimal 5 hashtag. Bahasa santai seperti [gaya bahasamu].
```

```prompt Prompt 5 dari 7
Untuk 3 reels pertama, buatkan naskah 15–20 detik tanpa wajah: shot apa yang direkam di HP, teks di layar, dan suara/musik.
```

```prompt Prompt 6 dari 7
Periksa ulang semua hasilmu terhadap data dan jawabanku. Tandai: (a) klaim yang tidak ada di data aku (misalnya halal, BPOM, sehat, tahan lama), (b) hari dan tanggal yang salah, (c) aturan yang dilanggar, (d) ide yang berulang. Jujur kalau ada kesalahanmu sendiri, lalu beri perbaikannya.
```

```prompt Prompt 7 dari 7
Terakhir: ubah kalender yang sudah diperbaiki jadi format CSV (kolom: tanggal,hari,pilar,format,ide) supaya bisa aku tempel ke Google Sheets. Lalu tulis SATU prompt siap pakai maksimal 150 kata untuk membuat kalender bulan depan tanpa mengulang kesalahan tadi.
```

## Berkas contoh

@berkas contoh-kalender-januari-fiktif.csv | Contoh hasil kalender (produk fiktif)

## Catatan dari ujiku

- **Prompt 6 jangan dilewati.** Claude nggak pernah menulis halal/BPOM, tapi klaim tersirat lolos di draf pertama ("bekal kantor", "sedia di rumah" = tahan lama). Baru ketahuan di prompt 6.
- Hari libur nasional cek sendiri dari kalender resmi. Testimoni pelanggan: minta izin dulu sebelum diunggah.
