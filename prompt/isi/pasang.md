kata: PASANG
judul: Pasang Ponytail + Humanizer dari nol
ket: 2 plugin Claude Code, diuji ulang dari folder kosong.
kelompok: jago
alat: Claude Code
tayang: 15 Des 2026
urut: 66
---
Sudah aku uji ulang 6 Des 2026 dari folder kosong. Syaratnya: Claude Code sudah terpasang.

Buka terminal di folder kerjamu, ketik `claude`, lalu ketik perintah ini satu per satu.

## 1. Ponytail

[github.com/DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) · MIT

```perintah
/plugin marketplace add DietrichGebert/ponytail
/plugin install ponytail@ponytail
```

Aktif otomatis tiap sesi baru. Matikan dengan ketik "stop ponytail".

## 2. Humanizer

[github.com/blader/humanizer](https://github.com/blader/humanizer) · MIT

```perintah
/plugin marketplace add blader/humanizer
/plugin install humanizer@humanizer
```

Cara pakai: ketik `/humanizer`, lalu tempel caption atau tulisanmu.

## Lebih suka dari terminal biasa?

```perintah
claude plugin marketplace add DietrichGebert/ponytail --scope local
claude plugin install ponytail@ponytail --scope local -y
claude plugin marketplace add blader/humanizer --scope local
claude plugin install humanizer@humanizer --scope local -y
```

Dengan `--scope local`, plugin hanya aktif di folder itu.

> **Hati-hati repo tiruan** (nama mirip, akhiran -lite, atau versi terjemahan). Pastikan nama pemiliknya persis **DietrichGebert** dan **blader**, dan baca isi repo dulu sebelum install.
