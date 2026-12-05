// ============================================================
// BAB 1 — Deskripsi Kasus
// ============================================================

= Deskripsi Kasus

Lini perakitan gizmo terdiri dari 6 stasiun seri (S1–S6) dan berjalan 3 shift \@ 8 jam per hari. Target desain *390 gizmo per shift*. S1, S2, S3, S6 dikerjakan operator masing-masing. S4 dan S5 adalah mesin otomatis yang berbagi *satu operator* untuk load, unload, dan repair. Rak di antara stasiun terbatas; kalau rak hilir penuh, gizmo tertahan di stasiun (blocking).

#figure(
  {
  show table: set text(size: 10pt)
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    align: (left, left, center, center, left, left, center),
    table.header(
      [*Stasiun*], [*Jenis*], [*Proses (s)*], [*Rak sebelum*], [*Resupply parts*], [*MTTF / MTTR (menit)*], [*Operator*],
    ),
    [S1], [Manual], [40 ± 2], [4], [10 s tiap 15; 15 s tiap 10], [36 / 4 ± 1], [1],
    [S2], [Manual], [38 ± 2], [2], [20 s tiap 8; 15 s tiap 14], [4,5 / 0,5 ± 0,1], [1],
    [S3], [Manual], [38 ± 2], [2], [30 s tiap 25], [27 / 3 ± 1], [1],
    [S4], [Otomatis], [35], [2], [–], [9 / 1 ± 0,5], table.cell(rowspan: 2, align: horizon)[1 (bersama)],
    [S5], [Otomatis], [35], [1], [–], [18 / 2 ± 1],
    [S6], [Manual], [40 ± 2], [2], [30 s tiap 32], [tidak rusak], [1],
  )
  },
  caption: [Parameter sistem (Banks dkk., DESS 5e, Sec. 13.5)],
) <tab-parameter>

Semua stasiun: load 10 s, unload 5 s. Proses manual Uniform ±2 s, proses mesin konstan. TTF Exponential dihitung dari waktu sibuk, TTR Uniform. Lunch 30 menit per shift untuk semua operator; mesin S4/S5 tetap memproses saat lunch. Rak sebelum S1 selalu penuh.

#figure(
  image("../../assets/figures/01-parameter-tab.png", width: 100%),
  caption: [Tab `Parameter` di spreadsheet: parameter buku dan kapasitas awal tiap stasiun.],
) <fig-parameter>
