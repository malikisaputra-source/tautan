kata: KONTEN
judul: 1 artikel jadi 10 carousel Instagram
ket: 7 prompt: poin kunci, 10 sudut, isi slide, caption, cek fakta, sampai jadwal posting.
kelompok: jualan
alat: Claude
tayang: 17 Des 2026
urut: 13
---
Siapkan 1 tulisan panjangmu (blog, caption panjang, atau catatan), lalu kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ini artikel blogku: [tempel artikel]. Ringkas artikel ini jadi daftar poin kunci. Pisahkan: (a) fakta/angka yang tertulis di artikel, (b) tips yang bisa dipraktikkan, (c) klaim yang sebaiknya aku cek dulu sebelum dipublikasikan. Jangan menambah fakta yang tidak ada di artikel.
```

```prompt Prompt 2 dari 7
Dari artikel itu, buat 10 ide carousel Instagram yang sudutnya BEDA-BEDA (contoh: daftar kesalahan, mitos vs fakta, sebelum-sesudah, cerita, tanya-jawab, checklist). Tiap ide: judul hook maks 8 kata, sudutnya, dan bagian artikel mana yang jadi sumbernya. Jangan ada 2 ide yang isinya sama.
```

```prompt Prompt 3 dari 7
Tulis isi slide carousel 1 sampai 5. Aturan: 6 slide per carousel (slide 1 = hook, slide 6 = ajakan simpan/komen), maksimal 25 kata per slide, bahasa santai. Semua angka dan klaim HARUS dari artikel. Kalau bahan artikel kurang untuk 6 slide, bilang, jangan mengarang.
```

```prompt Prompt 4 dari 7
Lanjut carousel 6 sampai 10 dengan aturan yang sama. Kalau ada carousel yang bahannya terlalu tipis, usulkan ganti atau gabung, jangan dipaksakan.
```

```prompt Prompt 5 dari 7
Buat caption untuk tiap carousel yang lolos: maksimal 60 kata, 1 pertanyaan pancingan komen, 5 hashtag relevan (campur umum dan lokal [kotamu]). Tulis jumlah kata tiap caption.
```

```prompt Prompt 6 dari 7
Periksa ulang SEMUA slide dan caption yang sudah kamu buat. Tandai: (1) angka atau klaim yang TIDAK ada di artikel, (2) isi yang terulang antar-carousel, (3) slide lebih dari 25 kata, (4) caption lebih dari 60 kata. Hitung benar-benar, jangan kira-kira. Jujur kalau ada kesalahanmu sendiri, lalu beri perbaikannya.
```

```prompt Prompt 7 dari 7
Susun jadwal posting 2 minggu untuk carousel yang lolos dalam format CSV (tanggal mulai [tanggal], kolom: tanggal,hari,jam,carousel,judul_hook). Lalu, karena targetku 10 carousel, tulis maksimal 5 pertanyaan yang harus aku jawab supaya carousel yang dihapus bisa dibuat tanpa mengarang.
```

## Berkas contoh

@berkas contoh-artikel-fiktif.txt | Contoh artikel (fiktif)

## Catatan dari ujiku

- Artikel pendek (±300 kata) di ujiku cuma cukup untuk 7 carousel. Claude menolak memaksakan 10 dan malah bertanya balik. Jawab pertanyaannya, baru genap 10.
- **Prompt 6 wajib.** Di ujiku Claude menemukan kesalahannya sendiri ("kelas brownies" padahal artikelnya kelas baking).
- Cek tanggal dan hari di jadwal sebelum dipakai.
