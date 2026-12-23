kata: MENU, QR
judul: Foto menu jadi menu digital + QR
ket: 7 prompt: baca foto menu, bikin halaman menu dengan tombol pesan WA, sampai kartu QR meja.
kelompok: usaha
alat: Claude Code
tayang: 18 Des 2026
urut: 36
---
Siapkan foto menu yang jelas, lalu kirim berurutan di chat yang sama. Prompt 4–5 perlu membuat file dan menjalankan kode, jadi aku mengujinya di Claude Code (paket Pro).

```prompt Prompt 1 dari 7
Ini foto papan menu tokoku: [lampirkan foto]. Baca semua menu dan ubah jadi tabel (nama, kategori, harga). Tandai baris yang kamu ragu membacanya dan alasannya. Kalau harga tidak tertulis atau tidak jelas, JANGAN menebak: tulis 'tanya pemilik'.
```

```prompt Prompt 2 dari 7
Jawaban pemilik: [contoh: "kue sus naik jadi 40.000. Bolu gulung keju 50.000. Tulis 'Bronis' jadi 'Brownies'."] Simpan menu final ke menu.csv, lalu tampilkan isinya.
```

```prompt Prompt 3 dari 7
Tambahkan kolom deskripsi di menu.csv: maksimal 12 kata per menu, menggugah selera. JANGAN menulis klaim yang tidak ada di foto (contoh: premium, tanpa pengawet, best seller, halal). Tampilkan hasilnya.
```

```prompt Prompt 4 dari 7
Dari menu.csv, buat menu digital satu file menu.html: rapi di layar HP, bisa dibuka tanpa internet (tanpa CDN/font online), dikelompokkan per kategori, dan tiap menu punya tombol 'Pesan via WA' ke nomor [nomor WA toko] (format wa.me/62...) dengan teks pesan berisi nama menunya. Jangan ketik ulang harga manual, ambil dari CSV.
```

```prompt Prompt 5 dari 7
Buat QR code yang mengarah ke alamat menu nanti: [alamat menu]. Tulis kodenya sendiri dengan Python, simpan qr-menu.png, lalu buat kartu-meja.png (ukuran A6 tegak, 1240x1748 px) berisi nama toko, tulisan 'Scan untuk lihat menu', dan QR-nya. Kalau perlu library, pasang di venv di folder ini saja. Lalu buktikan QR-nya benar-benar bisa dipindai dan isinya sama persis. Kalau tidak bisa membuktikan, bilang jujur.
```

```prompt Prompt 6 dari 7
Periksa ulang semuanya terhadap foto menu asli: nama dan harga di menu.csv, menu.html, dan kartu-meja.png, link WA, dan semua jawabanmu sebelumnya. Tandai yang salah atau tidak konsisten. Jujur kalau ada kesalahanmu sendiri, lalu perbaiki.
```

```prompt Prompt 7 dari 7
Terakhir, tulis panduan singkat untuk pemilik (maks 10 langkah): cara meng-online-kan menu.html secara gratis supaya alamatnya bisa dipakai di QR, dan cara update harga nanti tanpa harus cetak ulang QR. Sebutkan juga apa yang TIDAK bisa kamu kerjakan dari sini (misalnya daftar akun, beli domain).
```

## Berkas contoh

@berkas contoh-foto-menu-fiktif.jpg | Contoh foto menu (fiktif)

## Sebelum cetak QR

1. Online-kan menu.html dulu. Di ujiku Claude menyarankan GitHub Pages (gratis): buat akun → repository baru "menu" (Public) → upload menu.html → Settings → Pages → Deploy from a branch, main, / (root) → tunggu 1–5 menit.
2. Buka alamatnya di HP (bentuknya kira-kira `namakamu.github.io/menu/menu.html`), lalu cek tombol WA-nya jalan.
3. Pakai alamat asli itu di prompt 5, dan buat ulang QR-nya.
4. Pindai kartunya pakai 2 HP. Baru dicetak.
5. Jangan ganti nama akun, repository, atau nama file setelah QR dicetak, nanti QR-nya mati. Update harga cukup upload ulang menu.html dengan nama yang sama.

Langkah GitHub Pages ini saran dari Claude waktu uji, belum aku online-kan sungguhan.

## Catatan dari ujiku

- **Prompt 6 wajib.** Di ujiku Claude sempat bilang nama toko "tidak ada di foto", padahal jelas tertulis di judul papan.
- Jangan tempel nomor rekening di menu.
