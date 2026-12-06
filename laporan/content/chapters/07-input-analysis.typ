// ============================================================
// Input Analysis
// ============================================================

#let gbr(file, cap) = figure(
  image("../../assets/figures/" + file, width: 100%),
  caption: cap,
)

= Input Analysis <bab-input>

Buku hanya memberi parameter distribusi, tanpa data mentah. Karena itu sampel diambil dari bilangan acak yang benar-benar dibangkitkan model (replikasi 1, `model/eksperimen/sampel_input.cfg`, dicatat dengan `ExpressionLogger`). Uji ini memastikan distribusi di JaamSim sesuai parameter buku. Parameter tidak diestimasi dari data, jadi KS memakai nilai kritis Stephens untuk parameter diketahui dan χ² memakai df = k − 1 (s = 0).

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: left,
    table.header([*Data*], [*Hipotesis*], [*Statistik*], [*Kritis*], [*Keputusan*]),
    [TTF S1 (menit sibuk)], [Exponential(36)], [D = 0,1155], [0,1340], [gagal tolak H#sub[0]],
    [TTR S1 (menit)], [Uniform(3; 5)], [χ² = 1,30 (p = 0,861)], [9,49], [gagal tolak H#sub[0]],
  ),
  caption: [Hasil uji goodness-of-fit (α = 0,05; n = 100)],
) <tab-gof>

#gbr("22-ss-ks.png")[Tab `KS_Test`: 100 sampel TTF S1 (kolom kuning) dan hasil uji KS.] <fig-ss-ks>

#gbr("23-ss-chisq.png")[Tab `ChiSq_Test`: TTR S1 dibagi 5 kelas selebar 0,4 menit, ekspektasi 20 per kelas.] <fig-ss-chisq>

TTF dicatat dalam menit _waktu sibuk_ karena jam kerusakan hanya berjalan saat stasiun bekerja. Dua sampel TTF pertama ditarik bersamaan di t = 0 (jam `Down1W` dan `Down1U`), jadi dipakai sampel ke-3 sampai ke-102.
