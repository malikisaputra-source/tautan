kata: SKILL
judul: Cara nyalain Skills di Claude
ket: Claude jadi bisa bikin Excel, Word, PowerPoint, dan PDF. Ada di semua paket, termasuk Free.
kelompok: jago
alat: Claude
tayang: 7 Des 2026
urut: 62
---
Per 3 Des 2026, Skills ada di semua paket Claude: Free, Pro, Max, Team, dan Enterprise.

1. Buka Settings → Capabilities, lalu nyalakan "Create and edit files".
2. Buka Customize → Skills untuk menyalakan atau mematikan skill.
3. Langsung minta. Skill bawaan (Excel, Word, PowerPoint, PDF) dipakai otomatis, tanpa dipanggil.

```prompt coba-skill-excel
Buatkan laporan penjualan bulan ini dalam Excel.
```

## Pasang skill buatan sendiri

Customize → Skills → + → Create skill → Upload a skill, lalu pilih file ZIP folder skill-nya. Periksa dulu skill dari sumber yang belum kamu percaya sebelum diaktifkan.

Akun Team/Enterprise diatur admin di Organization settings.

## Pakai Claude Code?

Pasang skill dokumen resmi. Ketik satu per satu di Claude Code:

```perintah
/plugin marketplace add anthropics/skills
/plugin install document-skills@anthropic-agent-skills
```

## Minta Claude memandu pemasangannya

Prompt ini dari Tutor AI #05. Claude akan memandu sesuai versi aplikasi yang kamu pakai.

```prompt pasang-skill
<tugas>
Aku baru mulai pakai Claude. Jelaskan cara memasang dan memakai skill "xlsx" dan "frontend-design" dari repo github.com/anthropics/skills, langkah demi langkah untuk pemula, di Claude.ai (web/HP) dan Claude Code.
</tugas>
<format>
Daftar bernomor, satu langkah per baris, sebutkan nama menu persis seperti di aplikasi. Akhiri dengan satu contoh permintaan untuk masing-masing skill.
</format>
<uji>
Kalau kamu tidak yakin nama menunya di versi terbaru, bilang terus terang dan sarankan cara mengeceknya.
</uji>
```

Sumber: [Using Skills in Claude](https://support.claude.com/en/articles/12512180-using-skills-in-claude).
