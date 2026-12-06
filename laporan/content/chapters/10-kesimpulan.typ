// ============================================================
// Kesimpulan
// ============================================================

= Kesimpulan

+ Model JaamSim sudah terverifikasi bertahap (V0–V5 cocok dengan hitungan tangan) dan distribusi input lolos uji KS dan χ².
+ Baseline menghasilkan 372,78 gizmo/shift (371,11; 374,45), *di bawah target 390*.
+ Kendala utama: S1 sebagai bottleneck yang sering blocked, dan satu operator bersama S4/S5 (S4 menunggu operator 16,6% waktu).
+ *Rekomendasi: Sk3*, yaitu 2 operator S4/S5 dan rak (3,3,2,2,2). Throughput 399,13 gizmo/shift (397,21; 401,05), naik 26,35 dari baseline dan lolos target dengan tambahan rak paling sedikit. Rekomendasi ini sama dengan buku (hlm. 525–526).
+ Throughput baseline model sekitar 2% lebih tinggi dari buku (365,7 ± 1,14; hlm. 523), tetapi pola utilisasi sama dan kenaikan Sk3 sama-sama lolos ambang 25,5. Penyebab selisih paling mungkin adalah aturan operator S4/S5 dan definisi rak yang tidak dirinci buku; keduanya sudah diuji tanpa men-tuning model.

#figure(
  image("../../assets/figures/28-ss-ringkasan.png", width: 85%),
  caption: [Tab `Ringkasan` spreadsheet: semua hasil terambil otomatis dari tab lain.],
) <fig-ss-ringkasan>
