# simulation-final-project — Simulasi Assembly Line Gizmo

Laporan Sementara Final Project **Pemodelan dan Simulasi Kelas C** (Kelompok 3), ditulis dengan [Typst](https://typst.app) berdasarkan template buku TA ITS.

Kasus: lini perakitan gizmo 6 stasiun (Banks dkk., *Discrete-Event System Simulation* 5e, Sec. 13.5), dimodelkan di JaamSim 2026-08 dan dianalisis di spreadsheet.

| Nama | NRP |
|---|---|
| Muhammad Quthbi Danish Abqori | 5025241036 |
| Nathanael Oliver Amadhika Yuswana | 5025241109 |
| Ida Bagus Gde Dimas Sutha Maha | 5025241218 |

## Compile

Butuh Typst ≥ 0.13. Package `@preview/cetz` diunduh otomatis saat compile pertama.

```bash
cd laporan
typst compile main.typ laporan.pdf
# atau mode live:
typst watch main.typ laporan.pdf
```

Font yang dipakai: **Times New Roman** (isi) dan **Trebuchet MS** (sampul). Jika belum terpasang, Typst memakai font pengganti.

## Struktur

```
laporan/
├── main.typ                  # Entry point
├── data.yaml                 # Metadata sampul (judul, kelompok, anggota)
├── template/                 # Engine template (page setup, heading, dll.)
├── content/
│   ├── 00-cover.typ          # Sampul biru
│   ├── 01-halaman-judul.typ  # Halaman judul putih
│   ├── 07-daftar-isi.typ     # Daftar isi
│   ├── figures/
│   │   └── diagram-alur.typ  # Diagram alur (CeTZ)
│   └── chapters/             # BAB 1–6
└── assets/
    ├── brand/                # Logo ITS
    └── figures/              # Screenshot JaamSim & spreadsheet
```

## Isi

1. Deskripsi Kasus
2. Diagram Alur
3. Model di JaamSim
4. Setting Eksperimen
5. Verifikasi
6. Validasi terhadap Buku

## Lisensi

Template berlisensi MIT (lihat `laporan/LICENSE`).
