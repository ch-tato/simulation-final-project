// ============================================================
// BAB 5 — Verifikasi
// ============================================================

= Verifikasi

Fitur ditambahkan satu per satu. Tiap tahap adalah file `.cfg` kecil yang meng-include `gizmo.cfg` lalu mematikan fitur tertentu (`audit/runs/V0.cfg` ... `V5.cfg`).

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (left, left, right, left),
    table.header([*Kode*], [*Tambahan fitur*], [*Throughput*], [*Cek / 95% CI*]),
    [V0], [deterministik, tanpa gangguan, rak tak terbatas], [523,62], [8 × 3600/55 = 523,6],
    [V1], [\+ lunch], [490,90], [7,5 × 3600/55 = 490,9],
    [V2], [\+ rak terbatas], [490,90], [sama (tidak ada blocking)],
    [V3], [\+ variasi proses + resupply], [472,28], [(472,19; 472,37)],
    [V4], [\+ downtime], [387,79], [(385,73; 389,85)],
    [V5], [\+ 1 operator S4/S5 (baseline)], [*372,78*], [*(371,11; 374,45)*],
  ),
  caption: [Verifikasi bertahap (gizmo/shift; 10 replikasi untuk V3–V5)],
) <tab-verifikasi>

- V0, V1: bottleneck S1/S6 = 10 + 40 + 5 = 55 s per gizmo. Hasil JaamSim sama dengan hitungan tangan.
- V2: tanpa variasi, stasiun hilir tidak lebih lambat dari S1, jadi rak tidak pernah penuh.
- V3: resupply S1 menambah rata-rata 2,17 s per gizmo: 27000/57,17 = 472,3.
- V4: penurunan terbesar. Kerusakan menyebabkan blocking ke hulu dan starved ke hilir.
- V5: S4/S5 sering menunggu satu operator.

Cek tambahan: jumlah kerusakan sesuai harapan (waktu sibuk ÷ MTTF; replikasi 1 S1 216 vs 196,8, S4 720 vs 715,4), dan statistik benar-benar di-reset setelah warm-up.
