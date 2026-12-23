kata: N8N
judul: Pasang n8n 24 jam di VPS
ket: Perintah pasang di Ubuntu 24.04 + file alur rangkuman berita tiap pagi.
kelompok: jago
alat: n8n
tayang: 4 Des 2026
urut: 72
---
```perintah
ssh root@IP-VPS-KAMU
apt update && apt install -y docker.io
docker volume create n8n_data
docker run -d --name n8n --restart unless-stopped -p 5678:5678 -e GENERIC_TIMEZONE=Asia/Jakarta -v n8n_data:/home/node/.n8n docker.n8n.io/n8nio/n8n
```

1. Jalankan perintah di atas satu per satu. Ganti `IP-VPS-KAMU` dengan alamat VPS-mu.
2. Buka lewat HTTPS (disarankan): pasang Caddy, lalu arahkan domain atau subdomain ke `127.0.0.1:5678`. Tanpa HTTPS, login n8n bisa ditolak.
3. Buka alamatnya, lalu buat akun pemilik.
4. Impor file alur di bawah: menu ⋯ → Import from file.
5. Isi kredensial Gemini (kunci gratis di aistudio.google.com/apikey) dan bot Telegram (@BotFather), lalu ganti `ISI_CHAT_ID`.

@berkas alur-rangkuman-pagi.json | File alur: rangkuman berita tiap pagi

> **#ad, kolaborasi berbayar dengan Dewabiz.** VPS yang aku pakai: Dewabiz VPS Super Compute XS. Diskon 30% dengan kode DEPLOY30, 6–31 Des 2026, minimal 3 bulan, belum termasuk PPN: [dewabiz.com](https://dewabiz.com)
