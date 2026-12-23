kata: FILM
judul: Bikin video AI di komputer sendiri
ket: Panduan Wan 2.2 lewat ComfyUI, tanpa langganan. Cek dulu GPU-mu kuat atau nggak.
kelompok: jago
alat: ComfyUI + Wan 2.2
tayang: 23 Des 2026
urut: 71
---
> **Jujur dulu ya.** Langkah di bawah aku rangkum dari dokumentasi resmi ComfyUI, belum aku coba sendiri. Kalau ada yang mentok, kabari aku.

## Cocok nggak buat kamu?

- **GPU:** README resminya minta 24 GB VRAM, misalnya RTX 4090. ComfyUI bilang 8 GB bisa jalan, tapi siap-siap lambat atau gagal.
- **Mac:** ComfyUI-nya jalan, tapi menurut dokumentasinya model seperti ini terlalu lambat di GPU Apple.
- **Ruang kosong:** ±18 GB buat model, plus ruang buat ComfyUI.

## 1. Pasang ComfyUI

Download dari [comfy.org](https://www.comfy.org), lalu buka aplikasinya.

## 2. Ambil Wan 2.2

Buka Template Library, cari "Wan2.2 5B", lalu pilih "Wan 2.2 5B Video Generation". Download tiga berkas yang diminta: model, text encoder, dan VAE.

## 3. Tulis adeganmu, lalu Run

```prompt contoh-adegan
kapal pinisi berlayar pas senja, kamera mendekat pelan
```

Hasilnya klip ±5 detik, 720p, tanpa suara.

## 4. Sambungin ke Claude

Opsional, dan masih beta. Ikuti [halaman resmi ComfyUI](https://docs.comfy.org/agent-tools/mcp). Setelah tersambung, kamu cukup cerita ke Claude dan dia yang menjalankan ComfyUI.

## Catatan jujur

- Di RTX 4090, satu klip 5 detik hampir 9 menit (angka resmi).
- Wan 2.2 itu versi terbuka terakhir. Wan 2.5 sampai 3.0 cuma lewat API berbayar.
- Lisensinya Apache 2.0: boleh komersial, dan Alibaba tidak mengklaim hak atas hasil videomu.

Sumber: [repo Wan 2.2](https://github.com/Wan-Video/Wan2.2), [tutorial ComfyUI](https://docs.comfy.org/tutorials/video/wan/wan2_2).
