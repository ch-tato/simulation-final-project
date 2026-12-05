// ============================================================
// Gambar 2.1 — Diagram alur assembly line gizmo (digambar dengan CeTZ)
// ============================================================

#import "@preview/cetz:0.3.4"

#let c-manual = rgb("#e0e0ff")
#let c-auto = rgb("#ffdfc0")
#let c-rak = rgb("#ececec")
#let c-ujung = rgb("#d5fdd5")
#let c-op = rgb("#ffffa8")
#let c-merah = rgb("#b20000")

#let diagram-alur = cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let kotak(name, cx, cy, w, h, fill, body, radius: 0, size: 9pt) = {
    rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2),
      fill: fill, stroke: 0.6pt, radius: radius, name: name)
    content(name, align(center, text(size: size, body)))
  }
  let stasiun(name, cx, cy, w, fill, body) = kotak(name, cx, cy, w, 1.2, fill, body, radius: 0.15)
  let rak(name, cx, cy, body) = kotak(name, cx, cy, 0.9, 0.85, c-rak, body, size: 8pt)
  let panah(a, b) = line(a, b, stroke: 0.8pt, mark: (end: "stealth", fill: black, scale: 0.8))
  let merah(pos, body, anchor: "center") = content(pos, text(size: 8pt, fill: c-merah, body), anchor: anchor)

  // ---- Baris atas: Supply → S3 ----
  let y1 = 0
  kotak("supply", 1.0, y1, 2.0, 1.0, c-ujung, [Supply \ (selalu ada)])
  rak("b1", 3.0, y1, [B1 \ (4)])
  stasiun("s1", 4.95, y1, 1.9, c-manual, [S1 \ assembly])
  rak("b2", 6.9, y1, [B2 \ (2)])
  stasiun("s2", 8.85, y1, 1.9, c-manual, [S2 \ assembly])
  rak("b3", 10.8, y1, [B3 \ (2)])
  stasiun("s3", 12.75, y1, 1.9, c-manual, [S3 \ assembly])

  panah("supply.east", "b1.west")
  panah("b1.east", "s1.west")
  panah("s1.east", "b2.west")
  panah("b2.east", "s2.west")
  panah("s2.east", "b3.west")
  panah("b3.east", "s3.west")

  merah((4.95, y1 + 0.9), [TTF 36, TTR 4±1])
  merah((8.85, y1 + 0.9), [TTF 4,5, TTR 0,5±0,1])
  merah((12.75, y1 + 0.9), [TTF 27, TTR 3±1])
  content((-0.3, y1 + 1.6), anchor: "west",
    text(size: 8pt)[#text(fill: c-merah)[merah]: downtime (menit; TTF dihitung dari waktu sibuk)])

  // ---- Baris bawah: B4 → Shipped (kanan ke kiri) ----
  let y2 = -2.6
  rak("b4", 12.75, y2, [B4 \ (2)])
  stasiun("s4", 10.65, y2, 2.3, c-auto, [S4 \ auto assembly])
  rak("b5", 8.55, y2, [B5 \ (1)])
  stasiun("s5", 6.5, y2, 2.2, c-auto, [S5 \ auto testing])
  rak("b6", 4.45, y2, [B6 \ (2)])
  stasiun("s6", 2.55, y2, 1.9, c-manual, [S6 \ packing])
  kotak("shipped", 0.4, y2, 1.4, 0.9, c-ujung, [Shipped])

  panah("s3.south", "b4.north")
  panah("b4.west", "s4.east")
  panah("s4.west", "b5.east")
  panah("b5.west", "s5.east")
  panah("s5.west", "b6.east")
  panah("b6.west", "s6.east")
  panah("s6.west", "shipped.east")

  merah((2.55, y2 - 0.85), [tidak rusak])
  merah((6.4, y2 - 0.75), [TTF 18, TTR 2±1], anchor: "north-east")
  merah((10.75, y2 - 0.75), [TTF 9, TTR 1±0,5], anchor: "north-west")

  // ---- Operator bersama S4/S5 ----
  circle((8.55, -4.75), radius: 0.65, fill: c-op, stroke: 0.6pt, name: "op")
  content("op", align(center, text(size: 9pt)[Op \ S4/S5]))
  line("s5.south", "op", stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  line("s4.south", "op", stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  content((9.35, -4.75), anchor: "west", text(size: 8pt)[load/unload/repair])

  // ---- Legenda ----
  let yl = -4.75
  kotak("lg1", 0.5, yl, 1.3, 0.6, c-manual, [manual], radius: 0.12, size: 8pt)
  kotak("lg2", 2.1, yl, 1.5, 0.6, c-auto, [otomatis], radius: 0.12, size: 8pt)
  kotak("lg3", 3.85, yl, 1.6, 0.7, c-rak, [rak (kap.)], size: 8pt)

  // ---- Catatan lunch ----
  content((14.0, -5.35), anchor: "north-east", box(
    width: 3.1cm, inset: 5pt,
    stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
    {
      set par(justify: false, leading: 0.45em)
      align(left, text(size: 8pt)[*Lunch* 30 menit/shift, semua operator serentak: load, proses manual, unload, resupply, repair berhenti lalu dilanjutkan. Mesin S4/S5 tetap proses.])
    },
  ))
})
