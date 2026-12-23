kata: GAME
judul: Bikin peta game 3D tanpa klik modeling
ket: 3 prompt Blender: bangun peta, bikin lebih seru, lalu suruh AI cek sendiri.
kelompok: jago
alat: Claude Code + Blender
urut: 69
tayang: 9 Des 2026
---
Yang perlu disiapkan:

- Blender (gratis, blender.org).
- AI agent yang bisa menjalankan perintah di laptop, misalnya Claude Code.
- Satu folder kosong khusus proyek ini.

```prompt Prompt 1: bangun peta
Buat skrip Python Blender (peta_dunia.py) yang membangun peta dunia 3D bergaya game petualangan. Ukuran peta 32×18 unit. Ada [jumlah] pulau: [nama + ciri tiap pulau, misalnya: pulau kota pelabuhan, pulau es, pulau hutan bakau]. Pulau timbul seperti diorama: tebal, bertebing, berteras. Laut toska, dangkal lebih terang. Tiap pulau punya satu landmark besar (mercusuar, kastel, kuil, pagoda). Tambahkan rute kapal putus-putus, bingkai kayu, judul peta, dan kamera miring 34°. Jalankan dengan Blender mode latar, render ke peta.png, lalu lihat hasilnya.
```

```prompt Prompt 2: biar lebih seru
Buat petanya lebih menegangkan: cahaya lilin, kabut di wilayah yang belum dijelajahi, monster laut sebagai tanda bahaya, badai di satu wilayah. Render lagi dan cek.
```

```prompt Prompt 3: minta dia cek sendiri
Lihat hasil render. Ada label yang ketutup atau objek yang aneh? Perbaiki, render ulang, ulangi sampai rapi.
```

## Tips

- Minta satu perubahan per giliran, lalu minta dia render dan lihat hasilnya.
- Simpan setiap versi (minta dia commit ke git), biar bisa balik kalau hasilnya jelek.
- Render pertama bisa beberapa menit, tunggu saja.
