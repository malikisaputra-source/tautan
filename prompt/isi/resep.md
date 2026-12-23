kata: RESEP
judul: Resep biar AI nggak gampang ngarang
ket: Satu prompt gabungan 3 cara: kutip dulu, boleh bilang nggak ada, lalu cek ulang.
kelompok: jago
alat: Claude
tayang: 23 Des 2026
urut: 1
daftar: tidak
---
Siapkan dokumen yang jadi sumber jawabannya (aturan toko, kontrak, catatan, laporan). Tempel dokumen dan pertanyaanmu di bagian yang disorot, lalu kirim.

```prompt resep-anti-ngarang
Jawab hanya dari dokumen di bawah.
1. Kutip dulu kalimat yang jadi dasar jawabanmu, persis seperti aslinya.
2. Kalau nggak ada di dokumen, bilang "nggak ada di dokumen". Jangan menebak.
3. Sebelum selesai, cek ulang tiap kalimat jawabanmu. Kalimat yang nggak punya kutipan, hapus.

Dokumen:
[tempel dokumenmu di sini]

Pertanyaan:
[tulis pertanyaanmu]
```

## Nggak punya dokumen?

Tambahkan ini di akhir permintaanmu:

```prompt tanpa-dokumen
Kalau nggak yakin, tulis "nggak tahu". Jangan menebak.
```

Siap-siap, jawabannya bisa "nggak tahu" semua. Itu tandanya kamu perlu kasih sumbernya dulu.

> **Catatan jujur.** Ini ngurangin, bukan ngilangin. Angka, nama, dan DOI tetap kamu cek sendiri.
> Aku ngetesnya di Claude (Haiku 5.5 dan Sonnet 5.5). Di AI lain hasilnya bisa beda.

Tiga caranya dari panduan resmi Anthropic, [Reduce hallucinations](https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/reduce-hallucinations).
