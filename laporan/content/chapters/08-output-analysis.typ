// ============================================================
// Output Analysis
// ============================================================

#let gbr(file, cap) = figure(
  image("../../assets/figures/" + file, width: 100%),
  caption: cap,
)

= Output Analysis <bab-output>

== Warm-up (metode Welch)

Model dijalankan tanpa warm-up selama 24 jam, 10 replikasi (`model/eksperimen/welch.cfg`). Jumlah gizmo keluar dicatat tiap 30 menit dengan `ExpressionLogger`.

#gbr("24-ss-welch.png")[Tab `Warmup_Welch`: gizmo per interval tiap replikasi, rata-rata antar replikasi, dan moving average (w = 3).] <fig-ss-welch>

Interval pertama rata-rata 19,7 gizmo karena sistem mulai kosong. Mulai interval ke-2 nilainya sudah 24–25 gizmo per 30 menit. Penurunan ke 0 di interval 9, 25, dan 41 adalah jam lunch, bukan transien. Warm-up dipilih *2 jam* (4 interval), cukup aman di atas titik stabil.

== Throughput baseline

#gbr("25-ss-throughput.png")[Tab `Throughput`: total gizmo per replikasi (sesudah warm-up 2 jam, run 168 jam) dan CI 95%.] <fig-ss-throughput>

- Rata-rata *372,78 gizmo/shift*, CI 95% (371,11; 374,45), presisi relatif 0,45%.
- Target 390 *tidak tercapai* secara signifikan (batas atas CI < 390).
- CI tidak overlap dengan buku (364,5; 366,8; Banks dkk. hlm. 523); dibahas di Bab Validasi.
- Sheet menyarankan 29 replikasi untuk half-width 1,0. Dengan 10 replikasi half-width-nya 1,67, sudah cukup untuk keputusan: jarak ke target 17 gizmo/shift, dan perbandingan skenario memakai selisih berpasangan yang half-width-nya hanya 0,4–0,7.

== Utilisasi stasiun

#gbr("26-ss-utilisasi.png")[Tab `Utilisasi`: rata-rata fraksi waktu tiap state (10 replikasi) dan half-width CI 95%.] <fig-ss-utilisasi>

- *S1 adalah bottleneck*: paling sibuk (busy + down 82,4%), tidak pernah starved, dan blocked 12,7% karena rak hilir penuh.
- *S4 menunggu operator 16,6%*, S5 5,6%. Operator bersama S4/S5 adalah kendala kedua.
- S5 dan S6 sering starved (19,2% dan 22,7%): kapasitas hilir tidak terpakai karena aliran dari hulu tertahan.
