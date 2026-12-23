kata: AGENT
judul: Ide mentah jadi video lewat 4 agent
ket: 7 prompt: brief, riset hook, naskah, shot list, QC, lalu jadikan agent Claude Code.
kelompok: jualan
alat: Claude
urut: 17
daftar: tidak
---
Tulis ide videomu apa adanya, boleh berantakan. Kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ide mentahku: "[tulis idemu]". Jangan langsung bikin apa-apa. Ajukan maksimal 5 pertanyaan paling penting yang harus aku jawab supaya video ini jelas arahnya.
```

```prompt Prompt 2 dari 7
Jawabanku: [jawab 5 pertanyaan]. Sekarang buat BRIEF KREATIF 1 halaman: tujuan, penonton, pesan utama 1 kalimat, ajakan (CTA), batasan, fakta yang BOLEH disebut, dan yang TIDAK boleh dijanjikan.
```

```prompt Prompt 3 dari 7
Rancang 4 agent untuk mengubah brief ini jadi video: (1) Agent Riset hook, (2) Agent Naskah, (3) Agent Shot List/Visual, (4) Agent Editor/QC. Untuk tiap agent tulis: peran, input yang diterima, output yang harus diserahkan, dan 3 aturan wajib. Output agent satu jadi input agent berikutnya.
```

```prompt Prompt 4 dari 7
Jalankan Agent 1 (Riset hook) dan Agent 2 (Naskah) sekarang, berurutan, persis sesuai aturan masing-masing. Naskah [durasi] detik: tulis per detik apa yang diucapkan (VO) dan teks di layar.
```

```prompt Prompt 5 dari 7
Jalankan Agent 3 (Shot List/Visual): ubah naskah jadi daftar shot yang bisa aku rekam sendiri pakai HP [tanpa wajah]. Tiap shot: detik, apa yang direkam, sudut kamera, durasi, dan tips cahaya. Tambahkan langkah edit sederhana di CapCut.
```

```prompt Prompt 6 dari 7
Jalankan Agent 4 (Editor/QC): periksa naskah dan shot list terhadap brief. Hitung durasi dan jumlah kata VO benar-benar (patokan ±2,5 kata per detik). Tandai fakta yang tidak ada di brief, janji yang dilarang, dan shot yang mustahil. Jujur kalau agent sebelumnya (kamu sendiri) salah, lalu beri versi perbaikan.
```

```prompt Prompt 7 dari 7
Terakhir, ubah 4 agent tadi jadi 4 file subagent Claude Code (format .claude/agents/nama.md dengan frontmatter name, description, tools) supaya minggu depan ide baru cukup aku ketik sekali dan keempatnya jalan berurutan. Singkat, maksimal 120 kata per file.
```

## Berkas contoh

@berkas agent-video.zip | 4 agent siap pakai + perintah /video

## Catatan dari ujiku

- Di ujiku Agent QC menemukan 7 kesalahan agent sebelumnya: promo terlalu padat, shot yang bisa memantulkan wajah, info penutup terlalu cepat.
- Prompt 1–6 jalan di chat Claude biasa. File agent (prompt 7) hanya untuk Claude Code.
- Hasilnya naskah + shot list. Videonya tetap kamu rekam dan edit sendiri. Cek ulang harga/promo sebelum unggah.
