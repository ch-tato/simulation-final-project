// ============================================================
// BAB 6 — Validasi terhadap Buku
// ============================================================

= Validasi terhadap Buku

#figure(
  [
    #table(
      columns: (auto, auto, auto),
      align: (left, right, left),
      table.header([*Sumber*], [*Rata-rata*], [*95% CI*]),
      [Model, run 7 hari], [372,78 ± 1,67], [(371,11; 374,45)],
      [Model, run 5 hari], [372,52 ± 1,87], [(370,65; 374,39)],
      [Buku], [–], [(364,5; 366,8)#super[\*]],
    )
    #v(-0.4em)
    #text(size: 9pt)[#super[\*]CI buku belum dicek langsung ke halaman buku.]
  ],
  caption: [Baseline vs buku (gizmo/shift)],
  kind: table,
) <tab-validasi>

CI model tidak overlap dengan buku; model sekitar 7 gizmo/shift lebih tinggi. Lama run bukan penyebabnya. Kemungkinan terbesar adalah aturan operator S4/S5 yang tidak dijelaskan di buku. Model memakai FIFO (permintaan pertama dilayani dulu). Kalau operator dibiarkan kembali ke S4 (perilaku bawaan JaamSim), hasilnya 384,06 (381,97; 386,16). Model tidak diubah supaya cocok dengan buku.
