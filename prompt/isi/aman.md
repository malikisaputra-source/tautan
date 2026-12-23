kata: AMAN
judul: 5 data yang wajib disensor sebelum pakai AI
ket: Checklist sensor data pelanggan + contoh prompt yang sudah disamarkan.
kelompok: aman
tayang: 3 Des 2026
urut: 50
---
Sebelum menempel data ke ChatGPT, Claude, atau Gemini, ganti dulu yang ini:

| Data | Ganti jadi |
|---|---|
| KTP, NIK, KK | [NIK] |
| Rekening & kartu | [REK A] |
| Nomor HP & alamat pelanggan | [HP-01] |
| Kontrak & harga klien | Klien A, Rp X |
| Password, API key, kode OTP | Jangan pernah ditempel |

```prompt data-sudah-disamarkan
Rapikan data berikut jadi tabel. Data sudah aku samarkan: [NAMA-01], [HP-01], [NIK]. Jangan menebak data aslinya, cukup rapikan formatnya.
```

## Cek setelannya juga

- **ChatGPT:** Settings → Data controls → Improve the model for everyone
- **Claude:** Settings → Privacy → setelan model training
- **Gemini:** Settings → History

Nama menu per 3 Des 2026, bisa berubah.

@berkas ceklis-aman.pdf | Versi PDF (8 halaman)
