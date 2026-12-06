// ============================================================
// BAB — Validasi terhadap Buku
// Sumber buku: Banks dkk., DESS 5e, Sec. 13.5 (nomor halaman cetak)
// ============================================================

= Validasi terhadap Buku <bab-validasi>

Model dibandingkan dengan hasil buku pada tiga hal: throughput baseline, kenaikan throughput konfigurasi terpilih, dan utilisasi stasiun. Angka model diambil dari file `.dat` JaamSim dan spreadsheet.

== Throughput baseline

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (left, left, right, left),
    table.header([*Sumber*], [*Setting run*], [*Rata-rata*], [*95% CI*]),
    [Model], [10 replikasi, warm-up 2 jam, 7 × 24 jam], [372,78 ± 1,67], [(371,11; 374,45)],
    [Model], [10 replikasi, warm-up 2 jam, 5 × 24 jam], [372,52 ± 1,87], [(370,65; 374,39)],
    [Buku (hlm. 523)], [10 replikasi, warm-up 2 jam, 5 × 24 jam], [365,7 ± 1,14], [(364,5; 366,8)],
  ),
  caption: [Throughput baseline model vs buku (gizmo/shift)],
) <tab-validasi>

CI model tidak overlap dengan buku; rata-rata model sekitar 7 gizmo/shift (2%) lebih tinggi.

Buku menjalankan 5 hari, laporan ini 7 hari. Lama run hanya memengaruhi lebar CI, bukan rata-ratanya: dengan setting yang sama persis seperti buku (5 hari), rata-rata model 372,52, hanya 0,26 dari run 7 hari, dan half-width-nya 1,87 (lebih lebar dari 1,67). Jadi durasi run tidak menjelaskan selisih 7 gizmo pada rata-rata.

== Kenaikan throughput konfigurasi terpilih

Buku menguji 64 konfigurasi (640 run, 18 stream bilangan acak untuk CRN; hlm. 524) dan memakai ambang kenaikan 390 − 364,5 = *25,5* gizmo/shift (hlm. 525). Konfigurasi yang dipilih buku sama dengan Sk3: 2 operator S4/S5 dan rak (3,3,2,2,2), konfigurasi ke-5 Table 7 (hlm. 525–526).

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (left, right, left, center),
    table.header([*Sumber*], [*Kenaikan vs baseline*], [*95% CI*], [*CI bawah > 25,5?*]),
    [Model (Sk3, selisih berpasangan)], [+26,35], [(25,65; 27,05)], [ya],
    [Buku (Table 7, hlm. 525–526)], [+29,7], [(28,1; 31,3)], [ya],
  ),
  caption: [Kenaikan throughput 2 operator + rak (3,3,2,2,2), gizmo/shift],
) <tab-validasi-selisih>

Perbandingan berbasis selisih ini tidak terpengaruh selisih baseline. Kenaikan model sekitar 3 gizmo/shift lebih kecil dari buku, tetapi keduanya lolos ambang 25,5, sehingga keputusan yang dihasilkan sama.

== Utilisasi stasiun

#figure(
  {
    set text(size: 10pt)
    table(
      columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto),
      align: (center, right, center, right, center, right, center, right, center),
      table.header(
        table.cell(rowspan: 2, align: horizon)[*Stasiun*],
        table.cell(colspan: 2, align: center)[*% Down*],
        table.cell(colspan: 2, align: center)[*% Blocked*],
        table.cell(colspan: 2, align: center)[*% Starved*],
        table.cell(colspan: 2, align: center)[*% Wait-op*],
        [Model], [Buku], [Model], [Buku], [Model], [Buku], [Model], [Buku],
      ),
      [S1], [8,4], [8,8–9,6], [12,7], [11,4–12,5], [0,0], [0,0–0,0], [0,0], [0,0–0,0],
      [S2], [8,2], [8,2–8,4], [8,8], [8,0–8,8], [4,9], [4,9–5,6], [0,0], [0,0–0,0],
      [S3], [8,0], [7,9–8,6], [10,4], [9,9–10,4], [6,8], [6,1–6,9], [0,0], [0,0–0,0],
      [S4], [8,0], [8,9–9,6], [0,8], [2,0–2,8], [7,7], [7,5–8,2], [16,6], [13,1–14,4],
      [S5], [7,6], [8,3–9,0], [0,0], [0,0–0,2], [19,2], [19,4–20,4], [5,6], [3,9–4,7],
    )
  },
  caption: [Utilisasi baseline (%): rata-rata model (tab `Utilisasi`, half-width 95% semuanya ≤ 0,6 poin) vs CI 95% Table 6 buku (hlm. 524)],
) <tab-validasi-util>

Table 6 buku hanya memuat S1–S5, jadi S6 tidak dibandingkan.

- Pola bottleneck sama: S1 paling sering blocked dan tidak pernah starved, S4 paling lama menunggu operator, S5 paling sering starved. Blocked lebih besar dari starved di S1–S3, sama seperti kesimpulan buku (hlm. 524).
- S2, S3, dan starved S4/S5 hampir sama dengan buku.
- Beda terbesar ada di S4: wait-op lebih tinggi (16,6% vs 13,1–14,4%) dan blocked lebih rendah (0,8% vs 2,0–2,8%). Keduanya diatur oleh dua asumsi yang tidak dirinci buku dan terbukti sensitif (subbab berikut): aturan alokasi operator S4/S5 dan definisi slot rak.
- % down model di S1, S4, S5 sekitar 0,5–1 poin lebih rendah dari buku.

== Sensitivitas asumsi

Dua asumsi di atas diuji tanpa mengubah model (`model/sensitivitas/`, ringkasan di `output/VALIDASI.md`). Model tidak di-tuning supaya cocok dengan buku.

#figure(
  table(
    columns: (auto, auto, auto),
    align: (left, left, right),
    table.header([*Kode*], [*Asumsi*], [*Throughput*]),
    [OP1 / SL1], [baseline: operator S4/S5 FIFO; slot rak lepas saat stasiun hilir mulai load], [372,78 ± 1,67],
    [OP2], [operator langsung kembali me-load S4 (perilaku bawaan JaamSim)], [384,06 ± 2,09],
    [SL2], [slot rak baru lepas setelah gizmo selesai di stasiun hilir], [349,45 ± 2,05],
  ),
  caption: [Sensitivitas asumsi (gizmo/shift, rata-rata ± half-width 95%, CRN)],
) <tab-sensitivitas>

- Aturan operator mengubah hasil sekitar 11 gizmo/shift, lebih besar dari selisih dengan buku. OP2 malah menjauh dari buku, jadi FIFO dipertahankan.
- Prioritas antrian (unload dulu, S4 dulu, atau S5 dulu) juga diuji dan hasilnya identik dengan basisnya: dengan dua mesin dan satu operator, hampir tidak pernah ada dua permintaan yang menunggu bersamaan.
- SL2 terlalu rendah, jadi definisi rak baseline (SL1) lebih masuk akal.
- Selisih 7 gizmo/shift dengan buku masih di dalam rentang pengaruh kedua asumsi ini, dan arah keputusan (2 operator + rak (3,3,2,2,2)) sama dengan buku.
