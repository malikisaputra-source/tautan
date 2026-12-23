kata: EDIT
judul: Subtitle mentah jadi 2 klip siap posting
ket: 7 prompt: rapikan SRT, buang kata pengisi, pilih potongan, sampai hook dan caption.
kelompok: jualan
alat: Claude
tayang: 13 Des 2026
urut: 16
---
Tempel isi file .srt videomu (dari Studio Maliki atau editor lain), lalu kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ini subtitle (SRT) hasil transkrip otomatis videoku. Perbaiki salah dengar & salah ketik (nama merek: [merek]), ejaan & tanda baca. JANGAN ubah nomor dan timestamp. Tampilkan SRT-nya + daftar kata yang diganti.
```

```prompt Prompt 2 dari 7
Hapus kata pengisi (eee, jadi gitu, gitu deh). Segmen yang isinya cuma pengisi tandai BUANG. Tabel: nomor, timestamp, BUANG/SIMPAN, teks baru.
```

```prompt Prompt 3 dari 7
Pecah subtitle supaya enak dibaca di HP: maks. 2 baris, maks. 32 karakter per baris, maks. 4 detik per subtitle. Keluarkan SRT lengkap yang valid.
```

```prompt Prompt 4 dari 7
Pilih 2 potongan siap posting, masing-masing 15–35 detik, mulai & selesai di kalimat utuh, tanpa bagian BUANG. Tabel: judul, mulai, selesai, durasi, alasan.
```

```prompt Prompt 5 dari 7
Buat perintah ffmpeg untuk memotong 2 potongan itu dari [video].mp4, plus file SRT tiap potongan yang waktunya digeser mulai 00:00:00,000.
```

```prompt Prompt 6 dari 7
Untuk tiap potongan tulis 1 teks hook di layar (maks. 6 kata) dan 1 caption (maks. 3 kalimat + 3 hashtag). Jangan menambah klaim yang tidak diucapkan di video.
```

```prompt Prompt 7 dari 7
Cek ulang semua SRT yang kamu buat: nomor urut, waktu tumpang tindih atau mundur, baris > 32 karakter, subtitle > 4 detik. Tabel temuan, perbaiki kalau ada.
```

## Berkas contoh

@berkas contoh-subtitle-fiktif.srt | Contoh file subtitle (fiktif)

## Catatan dari ujiku

- Nggak pakai ffmpeg? Cukup pakai tabel dari prompt 4 untuk memotong di CapCut atau editor lain.
- Suara "eee" di video tetap harus dipotong manual.
- Baca ulang caption: pastikan isinya memang diucapkan di potongan itu.
