kata: TUTOR
judul: Papan skor beranimasi untuk Reels
ket: Untuk Claude Code dengan proyek Remotion. Isi tim, kompetisi, dan golnya.
kelompok: jualan
tayang: 27 Okt 2026
jangkar: t01
urut: 27
---
Untuk Claude Code dengan proyek Remotion. Isi tim, kompetisi, dan daftar gol.

```prompt papan-skor
<peran>
Kamu motion designer sekaligus engineer Remotion (React + TypeScript).
</peran>

<data>
Laga: {{TIM_A}} vs {{TIM_B}}, {{KOMPETISI}}
Gol: {{DAFTAR_GOL}}   // format: menit, tim, pencetak — contoh: 89', TIM_A, Mitkov
</data>

<buat>
Komposisi 1080×1920, 30 fps, 20 detik:
- papan skor dengan jam berjalan (menit laga dipetakan ke frame)
- saat gol: angka skor berganti dengan spring, kilat warna tim, nama pencetak tampil 2 detik
- logo dari berkas SVG yang aku berikan; kalau tidak ada, monogram 3 huruf
- semua warna dan font di satu berkas token
</buat>

<aturan>
- Tidak ada teks di 200 px teratas dan 250 px terbawah (area tombol Reels)
- Animasi hanya pakai spring/interpolate Remotion, tanpa CSS animation
</aturan>

<uji>
Render still di frame tiap gol + 1 detik. Pastikan skor sudah berganti dan tidak ada teks bertumpuk. Perbaiki dulu sebelum melapor.
</uji>
```
