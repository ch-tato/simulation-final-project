// ============================================================
// BAB 4 — Setting Eksperimen
// ============================================================

= Setting Eksperimen

#figure(
  image("../../assets/figures/11-key-inputs.png", width: 100%),
  caption: [Input Editor `Simulation`, tab Key Inputs.],
) <fig-key-inputs>

#figure(
  table(
    columns: (auto, auto, auto),
    align: left,
    table.header([*Keyword*], [*Nilai*], [*Keterangan*]),
    [`InitializationDuration`], [2 h], [warm-up, statistik di-reset setelahnya],
    [`RunDuration`], [168 h], [7 hari = 21 shift pengukuran],
    [`NumberOfReplications`], [10], [replikasi independen],
    [`RunOutputList`], [–], [jumlah gizmo keluar + fraksi state tiap stasiun],
  ),
  caption: [Setting run],
) <tab-setting>

Sistem _non-terminating_ (jalan terus 24 jam), jadi dipakai warm-up dan replikasi. Throughput per shift = `[Shipped].NumberAdded` setelah warm-up ÷ 21. Tiap distribusi punya seed sendiri, jadi hasil bisa diulang persis dan skenario memakai bilangan acak yang sama (CRN). Angka hasil diambil dari run batch JaamSim (file `.dat`), lalu diolah di spreadsheet.
