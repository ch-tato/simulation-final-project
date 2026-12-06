// ============================================================
// Decision Policy
// ============================================================

= Decision Policy <bab-decision>

Usulan perbaikan diarahkan ke dua kendala di Bab Output Analysis: operator S4/S5 dan rak. Tiap skenario dijalankan 10 replikasi dengan seed yang sama dengan baseline (CRN), lalu dibandingkan berpasangan per replikasi (`model/eksperimen/skenario_sk*.cfg`).

#figure(
  image("../../assets/figures/27-ss-skenario.png", width: 100%),
  caption: [Tab `Skenario`: definisi, hasil per skenario, CI selisih berpasangan, dan rekomendasi.],
) <fig-ss-skenario>

#figure(
  {
    set text(size: 10pt)
    table(
      columns: (auto, 1fr, auto, auto, auto, auto),
      align: (left, left, right, center, right, center),
      table.header([*Kode*], [*Perubahan*], [*Rata-rata*], [*CI 95%*], [*Selisih*], [*≥ 390?*]),
      [Baseline], [1 operator, rak (2,2,2,1,2)], [372,78], [(371,11; 374,45)], [–], [tidak],
      [Sk1], [2 operator], [387,79], [(385,73; 389,85)], [+15,01 ± 0,70], [tidak],
      [Sk2], [1 operator, semua rak +1], [384,73], [(382,96; 386,51)], [+11,95 ± 0,41], [tidak],
      [*Sk3*], [*2 operator, rak (3,3,2,2,2)*], [*399,13*], [*(397,21; 401,05)*], [*+26,35 ± 0,70*], [*ya*],
      [Sk4], [2 operator, semua rak +1], [400,47], [(398,60; 402,34)], [+27,69 ± 0,70], [ya],
    )
  },
  caption: [Hasil skenario (gizmo/shift). Selisih = rata-rata selisih berpasangan vs baseline ± half-width 95%; "≥ 390?" = CI bawah ≥ target.],
) <tab-skenario>

Kriteria: CI bawah ≥ 390 dan total rak paling sedikit. Semua selisih signifikan (CI selisih tidak memuat 0). Sk3 dan Sk4 lolos target; *Sk3 dipilih* karena butuh 12 slot rak, Sk4 butuh 14, dengan beda throughput hanya sekitar 1,3 gizmo/shift. Menambah operator saja (Sk1) atau rak saja (Sk2) belum cukup; keduanya perlu digabung. Buku tidak memberi biaya operator dan rak, jadi pilihan tidak memperhitungkan biaya. Pilihan ini sama dengan rekomendasi buku: konfigurasi ke-5 Table 7, kenaikan +29,7 (28,1; 31,3) gizmo/shift (hlm. 525–526).

Cek ketahanan (`output/VALIDASI.md`):

- Dengan 2 operator, aturan alokasi operator tidak berpengaruh (Sk3 tetap 399,13).
- Jika rak didefinisikan ikut menghitung gizmo yang sedang diproses (SL2), Sk3 turun ke 384,22 ± 2,02 dan Sk4 ke 388,09 ± 2,08. Rekomendasi ini bergantung pada asumsi definisi rak.
