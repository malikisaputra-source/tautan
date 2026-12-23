#!/usr/bin/env python3
"""Isi kata kunci komentar (prompt/isi/*.md) → data/kata.js (dibaca panel beranda) + prompt/<kata>.html (link DM).
Link DM: malikisaputra.biz.id/prompt/<kata> → langsung membuka panel /#p/<alamat>.
Pakai: python3 buat_kata.py

Kepala isi/<alamat>.md: kata (boleh lebih dari satu, pisah koma), judul, ket, urut; daftar: tidak = hanya bisa dibuka lewat link.
Isi: paragraf, ## judul, - / 1. daftar, > catatan, tabel |, **tebal**, `kode`, [teks](url),
```prompt nama``` / ```teks nama``` (editor + salin), ```perintah``` (salin per baris), @berkas nama | keterangan"""
import html, json, pathlib, re

AKAR = pathlib.Path(__file__).resolve().parent
PROMPT = AKAR / "prompt"
SITUS = "https://malikisaputra.biz.id/"
# kata kunci yang tujuannya bagian lain di situs, bukan prompt
BAGIAN = {"studio": ("Studio Maliki", "#unduh-studio"), "web": ("Maliki Web", "#unduh-web"), "webbuilder": ("Maliki Web", "#unduh-web"),
          "agenthp": ("Maliki Agent", "#unduh-agen")}
esc = html.escape


def baris_teks(t):
    hasil = []
    for i, p in enumerate(re.split(r"`([^`]+)`", t)):
        if i % 2: hasil.append(f"<code>{esc(p)}</code>"); continue
        p = esc(p, quote=False)
        p = re.sub(r"\[([^\]]+)\]\(([^)\s]+)\)", r'<a href="\2">\1</a>', p)
        p = re.sub(r'(?<!["\w/>])(https?://[^\s<)]*[^\s<).,;:])', r'<a href="\1">\1</a>', p)
        hasil.append(re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", p))
    return "".join(hasil).replace('<a href="http', '<a target="_blank" rel="noopener" href="http')


def isi_html(md):
    keluar, blok, b, i = [], [], md.split("\n"), 0
    def ambil(pola):
        nonlocal i
        kumpul = []
        while i < len(b) and re.match(pola, b[i]): kumpul.append(re.sub(pola, "", b[i], count=1)); i += 1
        return kumpul
    while i < len(b):
        t = b[i]
        if not t.strip(): i += 1
        elif m := re.match(r"```(prompt|teks|perintah) ?(.*)", t):
            akhir = b.index("```", i); teks = b[i + 1:akhir]; i = akhir + 1; gabung = "\n".join(teks)
            if m[1] == "perintah":
                keluar.append('<div class="perintah">' + "".join(f'<div><code data-teks="{esc(x)}">{esc(x)}</code><button class="salin" type="button">Salin</button></div>' for x in teks) + "</div>")
            else:
                blok.append(gabung)
                keluar.append(f'<div class="editor"><div class="editor-atas"><span>{esc(m[2])}</span><button class="salin" type="button">Salin {m[1]}</button></div><pre data-teks="{esc(gabung)}"></pre></div>')
        elif t.startswith("## "): keluar.append(f"<h3>{baris_teks(t[3:])}</h3>"); i += 1
        elif t.startswith("- "): keluar.append("<ul>" + "".join(f"<li>{baris_teks(x)}</li>" for x in ambil(r"- ")) + "</ul>")
        elif re.match(r"\d+\. ", t): keluar.append("<ol>" + "".join(f"<li>{baris_teks(x)}</li>" for x in ambil(r"\d+\. ")) + "</ol>")
        elif t.startswith("> "): keluar.append('<div class="catatan">' + "".join(f"<p>{baris_teks(x)}</p>" for x in ambil(r"> ")) + "</div>")
        elif t.startswith("|"):
            sel = [[baris_teks(c.strip()) for c in r.strip("|").split("|")] for r in ambil(r"\|") if not re.match(r"^[\s|:-]+$", r)]
            assert all(len(r) == len(sel[0]) for r in sel), f"jumlah kolom tabel tidak sama: {sel[0]}"
            keluar.append('<div class="tabel" tabindex="0" role="region" aria-label="Tabel"><table><thead><tr>' + "".join(f'<th scope="col">{c}</th>' for c in sel[0]) + "</tr></thead><tbody>"
                          + "".join("<tr>" + "".join(f"<td>{c}</td>" for c in r) + "</tr>" for r in sel[1:]) + "</tbody></table></div>")
        elif t.startswith("@berkas "):
            unduh = ""
            for x in ambil(r"@berkas "):
                nama, ket = [y.strip() for y in x.split("|")]
                assert (PROMPT / "berkas" / nama).is_file(), nama
                unduh += f'<a href="prompt/berkas/{esc(nama)}" download>{esc(ket)} <small>{esc(nama)}</small></a>'
            keluar.append(f'<div class="berkas">{unduh}<p>Berkas contoh memakai <a href="prompt/berkas/LISENSI.txt">Lisensi Nonkomersial Maliki Studio 1.0</a>.</p></div>')
        else: keluar.append(f"<p>{baris_teks(t)}</p>"); i += 1
    return "\n".join(keluar), "\n\n".join(blok)


def pengalih(kata, judul, ket, tujuan, sembunyi=False):
    (PROMPT / f"{kata}.html").write_text(f"""<!doctype html>
<html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(judul)}</title><meta name="description" content="{esc(ket)}">
<meta property="og:title" content="{esc(judul)}"><meta property="og:description" content="{esc(ket)}">
<meta property="og:image" content="{SITUS}foto.jpg"><meta property="og:url" content="{SITUS}prompt/{kata}">
{'<meta name="robots" content="noindex">' if sembunyi else ''}<style>body{{background:#020308;color:#eef1f7;font:16px system-ui;padding:24px}}a{{color:#22d3ee}}</style>
<script>location.replace("../{tujuan}")</script><meta http-equiv="refresh" content="1; url=../{tujuan}">
</head><body><a href="../{tujuan}">Buka {esc(judul)}</a></body></html>
""")


def main():
    data, dipakai = [], set()
    for f in sorted((PROMPT / "isi").glob("*.md")):
        kepala, _, isi = f.read_text().partition("\n---\n")
        p = dict(re.split(r":\s*", x, maxsplit=1) for x in kepala.strip().split("\n"))
        kata, badan = [k.strip() for k in p["kata"].split(",")], isi_html(isi.strip("\n"))
        sembunyi = p.get("daftar") == "tidak"
        for k in {f.stem, *(k.lower() for k in kata)}:
            assert k not in dipakai and k not in BAGIAN, f"kata dobel: {k}"
            dipakai.add(k); pengalih(k, p["judul"], p["ket"], f"#p/{f.stem}", sembunyi)
        data.append((int(p.get("urut", 99)), {"id": f.stem, "seri": "komen", "namaSeri": "Komen Kata Kunci", "kata": kata, "judul": p["judul"], "label": p["ket"],
                     "prompt": badan[1] or re.sub(r"[#>*`|]", "", isi).strip(), "isi": badan[0], "sembunyi": sembunyi}))
    lama = set(re.findall(r'^  "id": "([^"]+)"', (AKAR / "data/prompt.js").read_text(), re.M))
    assert not lama & dipakai, f"id bentrok dengan prompt.js: {lama & dipakai}"
    depan = (AKAR / "index.html").read_text()
    for k, (nama, tujuan) in BAGIAN.items():
        assert f'id="{tujuan[1:]}"' in depan, tujuan
        pengalih(k, nama, f"Unduh {nama} gratis.", tujuan)
    data = [d for _, d in sorted(data, key=lambda x: x[0])]
    (AKAR / "data/kata.js").write_text("window.KATA = " + json.dumps(data, ensure_ascii=False, indent=1) + ";\n")
    print(len(data), "bahasan,", len(dipakai) + len(BAGIAN), "link")


if __name__ == "__main__": main()
