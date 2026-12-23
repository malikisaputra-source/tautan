kata: SROI
judul: Dashboard SROI dari tabel data
ket: 2 prompt: bikin dashboard dengan rumus yang jelas, lalu rapikan tampilannya.
kelompok: usaha
tayang: 29 Okt 2026
jangkar: t02
urut: 48
---
Prompt pertama membuat dashboard dengan rumus yang jelas dan uji angka. Prompt kedua merapikan tampilan untuk HP dan laptop.

```prompt 1-dashboard-sroi
<peran>
Kamu analis SROI (Social Return on Investment) yang mengikuti prinsip Social Value International, sekaligus front-end engineer.
</peran>

<data>
{{TABEL}}   // kolom: penerima | perubahan | jumlah | satuan | nilai per satuan (Rp) | sumber nilai
Investasi: Rp {{INVESTASI}}
</data>

<rumus>
Per baris:
  nilai kotor  = jumlah × nilai per satuan
  nilai bersih = nilai kotor × (1 − deadweight) × (1 − atribusi) × (1 − displacement)
Durasi manfaat {{TAHUN}} tahun, drop-off per tahun, diskonto {{DISKONTO}}% per tahun.
Rasio SROI = total nilai kini ÷ investasi.
</rumus>

<buat>
Satu berkas HTML + JavaScript, tanpa pustaka luar:
- tabel bisa diedit, semua angka dihitung ulang saat mengetik
- kartu rasio besar + rasio sebelum penyesuaian (selisihnya = nilai yang tidak kita klaim)
- grafik nilai per tahun
- slider sensitivitas untuk deadweight dan diskonto
- baris tanpa sumber diberi tanda peringatan
</buat>

<uji>
Sebelum selesai, hitung pakai data contoh. Dengan deadweight, atribusi, displacement 0%, durasi 1 tahun, dan investasi Rp 100.000.000, rasio kotornya HARUS 1,23. Kalau hasilmu beda, cari kesalahannya dulu, baru lapor.
</uji>
```

```prompt 2-rapikan-tampilan
<tugas>
Audit dashboard tadi di lebar 375 px (HP) dan 1440 px (laptop), mode terang dan gelap.
</tugas>

<uji>
- Tidak ada teks terpotong atau bertumpuk
- Semua teks lolos kontras WCAG AA (4,5 : 1)
- Angka rasio tetap sama setelah perbaikan
Perbaiki yang gagal, lalu laporkan daftar perubahannya.
</uji>
```
