kata: BALAS
judul: Chat pelanggan jadi skrip balas DM
ket: 7 prompt: FAQ, balasan siap salin, komplain, balasan cepat WhatsApp Business, sampai aturan admin.
kelompok: usaha
alat: Claude
tayang: 14 Des 2026
urut: 30
---
Siapkan info tokomu (produk, harga, ongkir, cara bayar, jam buka, kebijakan keluhan) dan salinan DM pelanggan. Kirim berurutan di chat yang sama.

```prompt Prompt 1 dari 7
Ini info tokoku dan DM pelanggan minggu ini: [tempel info toko + DM]. Kelompokkan DM jadi daftar FAQ (pertanyaan yang sering muncul), urut dari yang paling sering. Untuk tiap FAQ, tulis jawabannya HANYA dari info toko. Kalau info toko tidak cukup untuk menjawab, JANGAN mengarang: taruh di daftar 'perlu ditanya ke pemilik' beserta alasannya.
```

```prompt Prompt 2 dari 7
Jawabanku: [jawab daftar 'perlu ditanya', contoh: "COD bisa, khusus dalam kota. Ukuran kecil tidak ada. Diskon tidak ada. Keluhan: ganti 1 baru setelah kirim foto."] Masukkan semua jawaban ini, lalu tampilkan FAQ final yang lengkap.
```

```prompt Prompt 3 dari 7
Sekarang buat skrip balasan untuk tiap DM, siap salin. Aturan: sapa 'Kak', maksimal 3 kalimat, ramah tapi tidak lebay, akhiri dengan ajakan pesan atau pertanyaan lanjutan. Jangan menjanjikan apa pun yang tidak ada di FAQ final.
```

```prompt Prompt 4 dari 7
Pelanggan [nomor DM] membalas dengan marah: '[tempel pesannya]'. Tulis 2 versi balasan (lebih tenang, maksimal 4 kalimat) yang tidak menjanjikan refund karena belum ada di kebijakan toko, lalu sebutkan apa yang harus aku putuskan.
```

```prompt Prompt 5 dari 7
Buat 8 balasan cepat (quick replies) untuk WhatsApp Business dari FAQ final. Format tiap baris: /shortcut | isi pesan (maks 2 kalimat). Shortcut maksimal 8 huruf, huruf kecil.
```

```prompt Prompt 6 dari 7
Periksa ulang semua skrip balasan (DM, versi keluhan, dan quick replies). Tandai kalimat yang menjanjikan sesuatu di luar FAQ final atau yang bisa disalahpahami pelanggan, lalu beri perbaikannya. Jujur saja kalau ada kesalahanmu sendiri.
```

```prompt Prompt 7 dari 7
Ringkas semua ini jadi 'Aturan Balas DM' untuk admin baru atau untuk ditempel di instruksi Claude Project: maksimal 10 poin, termasuk kapan harus berhenti dan menyerahkan ke aku.
```

## Berkas contoh

@berkas contoh-faq-dm-fiktif.txt | Contoh info toko + DM (fiktif)

## Catatan dari ujiku

- **Prompt 6 jangan dilewati.** Di ujiku Claude menemukan 4 kesalahan di skripnya sendiri. Misalnya, "ganti gratis" bisa dikira ongkir ikut gratis.
- Jangan tempel nomor rekening dan data pribadi pelanggan. Samarkan nama/nomor sebelum ditempel.
- Tetap baca ulang tiap balasan sebelum dikirim.
