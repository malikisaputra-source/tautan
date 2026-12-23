kata: MCP, SAMBUNG
judul: 3 MCP untuk Claude Code, tanpa API key
ket: Playwright, Memory, dan Context7: perintah pasang dan batas amannya.
kelompok: jago
alat: Claude Code
tayang: 17 Des 2026
urut: 67
---
Semua aku uji 6 Des 2026 di Claude Code, tanpa login dan tanpa API key. Jalankan di terminal, di folder proyekmu.

## 1. Playwright

AI mencoba web atau form sendiri, lalu kasih screenshot. Buatan Microsoft, Apache-2.0.

```perintah
claude mcp add --scope local playwright -- npx @playwright/mcp@0.0.86 --headless --isolated --output-dir ./bukti
```

> Pakai `--isolated`: profil browsernya baru tiap sesi dan tidak membawa login atau cookie-mu. Jangan suruh membuka halaman yang sudah login (bank, marketplace, admin), dan jangan biarkan mengisi form sungguhan.

## 2. Memory

Info toko diingat di proyek mana pun. Dari repo resmi MCP.

```perintah
claude mcp add --scope local memory -e MEMORY_FILE_PATH=/path/lengkap/memori-toko.json -- npx -y @modelcontextprotocol/server-memory@2.2.3
```

Ganti `/path/lengkap/` dengan folder pilihanmu. Isinya teks biasa, jadi jangan simpan KTP, nomor rekening, atau data sensitif pelanggan.

## 3. Context7

Baca dokumentasi resmi terbaru sebelum menulis kode. Buatan Upstash, MIT.

```perintah
claude mcp add --scope local context7 -- npx -y @upstash/context7-mcp@4.9.6
```

> Setiap pertanyaan (nama library + isinya) dikirim ke context7.com. Jangan masukkan rahasia atau kode privat. Jujur: di ujiku bedanya tipis, dan biayanya hampir 2x.

## Cek dan hapus

```perintah
claude mcp list
claude mcp remove playwright -s local
```

Hasil cek harus `✔ Connected`. Untuk menghapus yang lain, ganti `playwright` dengan namanya.

## Gmail atau Google Drive?

Jangan pakai MCP pihak ketiga. Pakai konektor resmi Claude: Settings → Connectors → Gmail / Google Drive.
