// ============================================================
// BAB 3 — Model di JaamSim
// ============================================================

// Rujukan "Subbab x.y" (tanpa titik di belakang nomor)
#let subbab(lbl) = context {
  let n = counter(heading).at(locate(lbl))
  link(lbl)[Subbab #n.map(str).join(".")]
}

#let gbr(file, cap) = figure(
  image("../../assets/figures/" + file, width: 100%),
  caption: cap,
)

= Model di JaamSim

== Tampilan JaamSim

#gbr("02-jaamsim-window.png")[Jendela JaamSim saat model dibuka.] <fig-jaamsim>

JaamSim punya lima jendela utama (@fig-jaamsim):

- *Control Panel* (atas): menu, toolbar, dan tombol Run/Pause.
- *Model Builder* (kiri atas): palet objek, ditarik ke View untuk membuat objek baru.
- *Object Selector* (kiri bawah): daftar semua objek di model.
- *View* (tengah): tata letak model dan animasi entitas.
- *Input Editor* (bawah) dan *Output Viewer* (kanan bawah): keyword dan output objek yang sedang dipilih.

Model disimpan sebagai teks (`model/gizmo.cfg`). Setiap baris berbentuk `<objek> <keyword> { nilai }`, sama dengan yang terlihat di Input Editor.

== Seluruh model

#gbr("03-seluruh-model.png")[View seluruh model. Baris atas S1–S3, baris bawah S4–S6 (alur dari kanan ke kiri). Panah biru = alur entitas.] <fig-seluruh-model>

#figure(
  table(
    columns: (auto, auto, auto),
    align: left,
    table.header([*Ikon*], [*Objek JaamSim*], [*Fungsi di model*]),
    [lingkaran gelap], [SimEntity], [entitas (`Gizmo`)],
    [lingkaran hijau "+"], [EntityGenerator], [membuat gizmo (`GizmoSupply`)],
    [segitiga abu-abu], [Queue], [antrian / rak (`B1`–`B6`, `Block1`, ...)],
    [roda gigi], [Server], [aktivitas berdurasi (load, proses, unload, resupply)],
    [bintang], [Resource], [operator, mesin, slot rak (`Op1`, `Mach4`, `Slot2`)],
    [bintang + / bintang −], [Seize / Release], [ambil / lepas resource],
    ["A=B"], [Assign], [hitung gizmo dan lama resupply (`Count1`)],
    [tanda seru + kunci], [DowntimeEntity], [kerusakan dan repair (`Down1W`, ...)],
    [kurva di atas ubin], [Distribution], [distribusi acak (`P1`, `TTF1`, `TTR1`, ...)],
    [kotak hijau], [Threshold], [syarat jalan (`Supply`, `Lunch`)],
    [lingkaran merah "−"], [EntitySink], [gizmo keluar (`Shipped`)],
  ),
  caption: [Arti ikon di View],
) <tab-ikon>

== Kedatangan gizmo dan lunch

#gbr("04-kedatangan-lunch.png")[Generator gizmo, threshold `Supply`, dan objek lunch.] <fig-kedatangan>

`GizmoSupply` membuat gizmo ke rak `B1` selama `Supply` terbuka (`[B1].QueueLength < 4`), jadi rak S1 selalu penuh. Di bawahnya ada objek lunch: `LunchSchedule`, `Lunch`, dan `LunchClock` (#subbab(<sec-lunch>)).

#gbr("12-ie-generator.png")[Input Editor `GizmoSupply`: gizmo dibuat tiap 0,01 s, tetapi generator hanya jalan selama threshold `Supply` terbuka.] <fig-ie-generator>

== Stasiun manual (contoh S1)

#gbr("05-stasiun-s1.png")[Objek stasiun S1.] <fig-stasiun-s1>

Alur S1: `SeizeOp1` (ambil operator) → `Work1` (load + proses, `10[s] + [P1].Value`) → `SeizeSlot2` (pesan tempat di rak B2) → `Unload1` (5 s) → resupply bila perlu → `RelOp1` (lepas operator). S2, S3, S6 sama polanya.

#gbr("13-ie-work1.png")[Input Editor `Work1`: tab Key Inputs (`ServiceTime`), Thresholds (`Lunch`), dan Maintenance (`Down1W`).] <fig-ie-work1>

== Rak terbatas dan blocking

#gbr("06-blocking.png")[Antrian blocked `Block1`, rak `B2`, dan resource `Slot2`.] <fig-blocking>

Queue JaamSim tidak punya kapasitas, jadi kapasitas rak dibuat dengan Resource `Slot2`–`Slot6` (kapasitas 2, 2, 2, 1, 2). Kalau slot habis, gizmo menunggu di `Block1` sambil tetap memegang operator S1: S1 _blocked_. Slot dilepas saat stasiun hilir mulai load.

#gbr("14-ie-seizeslot2.png")[Input Editor `SeizeSlot2`: menunggu di `Block1` sampai `Slot2` tersedia.] <fig-ie-seizeslot2>

== Resupply parts

#gbr("07-resupply.png")[Rantai resupply S1: `Count1`, `ResupCheck1`, `Resup1`.] <fig-resupply>

`Count1` menghitung gizmo selesai. Pada kelipatan 15 (10 s) dan kelipatan 10 (15 s) atribut `rs` diisi lama resupply. Kalau `rs` > 0, operator mengerjakan `Resup1` dulu sebelum dilepas, sementara gizmo lanjut ke rak berikutnya.

#gbr("15-ie-count1.png")[Input Editor `Count1`: rumus penghitung gizmo dan lama resupply (`this.n % 15`, `this.n % 10`).] <fig-ie-count1>

== Downtime

#gbr("08-downtime.png")[Distribusi `TTF1`, `TTR1` dan DowntimeEntity `Down1W`, `Down1U`.] <fig-downtime>

`IntervalWorkingEntity` = `Work1`, jadi TTF hanya berkurang saat `Work1` bekerja (waktu sibuk). `Duration` = `TTR1`. `DurationWorkingEntity` = `LunchClock` membuat repair ikut berhenti saat lunch. Unload punya DowntimeEntity sendiri (`Down1U`) dengan TTF yang sama.

#gbr("16-ie-down1w.png")[Input Editor `Down1W`: TTF dari `TTF1` dihitung saat `Work1` bekerja, repair `TTR1` berhenti saat lunch.] <fig-ie-down1w>

== Lunch <sec-lunch>

`LunchSchedule` bernilai 0 pada jam ke-4,0–4,5 tiap siklus 8 jam. `Lunch` (TimeSeriesThreshold) tertutup selama nilainya 0. Server yang dikerjakan operator memasang `Lunch` di `ImmediateThresholdList`: pekerjaan berhenti, lalu dilanjutkan dari sisa waktunya.

#gbr("17-ie-lunchschedule.png")[Input Editor `LunchSchedule`: bernilai 0 pada jam ke-4 sampai 4,5, siklus 8 jam.] <fig-ie-lunch>

== Mesin S4/S5 dan operator bersama

#gbr("09-s4-s5.png")[S5 (kiri) dan S4 (kanan), operator bersama `Op45` di tengah atas.] <fig-s4-s5>

`Op45` (kapasitas 1) dipakai untuk load (`SeizeOpL4`), unload (`SeizeOpU4`), dan repair saat mesin rusak di tengah proses (`Down4P`, `ResourceList` = `Op45`). `Proc4` (35 s) tidak memakai threshold lunch, jadi mesin tetap jalan saat lunch. `Handover4` dan `Settle4` (0 s) memastikan permintaan operator dari S4 dan S5 dilayani berurutan (FIFO).

#gbr("18-ie-down4p-op45.png")[Input Editor `Down4P` (repair saat proses memakai `Op45`) dan `Op45` (kapasitas 1).] <fig-ie-down4p>

== S6 dan Shipped

#gbr("10-s6-shipped.png")[Stasiun S6 dan sink `Shipped`.] <fig-s6>

S6 tidak pernah rusak. Gizmo selesai masuk `Shipped`; `[Shipped].NumberAdded` adalah dasar throughput per shift.

== Model saat dijalankan

#gbr("20-run-view.png")[View saat run (replikasi 1, jam ke-26). Lingkaran gelap adalah gizmo yang sedang diproses atau menunggu di rak. Label throughput di tengah adalah nilai sementara replikasi yang sedang berjalan.] <fig-run-view>

#gbr("21-output-viewer-shipped.png")[Output Viewer `Shipped` pada saat yang sama. `NumberAdded` = 1102 gizmo dalam 24 jam setelah warm-up (3 shift), sama dengan label 367,3 gizmo/shift di View.] <fig-output-viewer>

Untuk eksperimen, model tidak dijalankan lewat GUI tetapi dalam mode batch (`java -jar JaamSim.jar <cfg> -b -h`). Hasil tiap replikasi ditulis ke file `.dat` sesuai `RunOutputList`, lalu ditempel ke spreadsheet.
