kata: INTERIOR
judul: Foto ruangan jadi desain interior toko
ket: 7 prompt: tata letak, denah SVG, palet warna, daftar belanja, sampai pesan untuk tukang.
kelompok: usaha
alat: Claude
tayang: 16 Des 2026
urut: 38
---
Pakai foto ruanganmu sendiri. Kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
[lampirkan foto ruangan] Ukurannya kira-kira [P x L] meter, tinggi plafon [..] m. Rencananya untuk [jenis usaha + jumlah kursi]. Sebutkan dulu semua yang kamu lihat di foto (pintu, jendela, colokan, tiang, lantai, cahaya) dan apa yang TIDAK bisa kamu pastikan dari foto. Jangan menebak ukuran yang tidak terlihat; tulis sebagai pertanyaan.
```

```prompt Prompt 2 dari 7
[Jawab pertanyaannya: ukuran, posisi pintu/rolling door, sumber air, daya listrik, tiang boleh dibongkar atau tidak.] Buat rencana tata letak: area kasir, area kerja/mesin, kursi, jalur pembeli. Jelaskan alasan tiap penempatan dan sebutkan konflik yang perlu aku cek di lokasi.
```

```prompt Prompt 3 dari 7
Buat denah tampak atas dari rencana tadi sebagai satu file SVG utuh (skala 1 m = 100 px, beri label dan ukuran). Tulis kode SVG-nya saja di dalam satu blok kode.
```

```prompt Prompt 4 dari 7
Buat 1 palet warna yang cocok untuk ruangan ini (sempit/cahaya alami terbatas): 5 warna dengan kode HEX, dipakai di mana (dinding, aksen, furnitur, lantai/lampu), dan alasan singkatnya.
```

```prompt Prompt 5 dari 7
Buat daftar belanja furnitur dan perlengkapan interior dalam tabel: barang, jumlah, ukuran, perkiraan harga satuan (rentang), subtotal. Tandai jelas bahwa ini PERKIRAAN, bukan harga pasti, dan beri tahu apa yang harus aku cek di toko lokal. Kasih total rentang.
```

```prompt Prompt 6 dari 7
Claude tidak bisa membuat gambar, jadi tulis 3 prompt bahasa Inggris untuk alat pembuat gambar supaya aku bisa melihat visualnya dari sudut kamera yang sama dengan foto: versi siang, versi malam, dan close-up area kasir. Sebut ukuran, posisi pintu, jendela, tiang, dan palet tadi supaya hasilnya tidak mengarang ruangan baru.
```

```prompt Prompt 7 dari 7
Ringkas semuanya jadi pesan WhatsApp untuk tukang (maks. 12 baris): pekerjaan, urutan, dan hal yang wajib diukur ulang di lokasi sebelum mulai. Jangan cantumkan harga.
```

## Berkas contoh

@berkas contoh-ruangan-ilustrasi.png | Contoh ruangan (ilustrasi)
@berkas contoh-denah-kedai-kopi.svg | Denah hasil ujiku

## Catatan dari ujiku

- Cara buka denah: salin kode SVG ke file teks, simpan sebagai `denah.svg`, lalu buka di browser.
- Harga di prompt 5 cuma perkiraan. Cek ke toko atau tukang di kotamu.
- Prompt 6 belum aku coba di alat gambar. Cek posisi tiang dan pintu di hasilnya.
- Tetap ukur ulang di lokasi.
