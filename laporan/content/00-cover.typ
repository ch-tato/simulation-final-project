// ============================================================
// Halaman sampul luar (biru), data dari data.yaml
// ============================================================

#import "../template/lib.typ": *

#let its-blue = rgb(0, 103, 171)
#let its-white = white

#let _logo-full() = image("../assets/brand/Logo-ITS-Biru.png", height: 2.7cm)

// Tabel anggota kelompok (dipakai juga di halaman judul)
#let tabel-anggota(data, size: 13pt) = {
  set text(size: size)
  grid(
    columns: (auto, auto),
    column-gutter: 1.2cm,
    row-gutter: 0.55em,
    text(weight: "bold")[Nama], text(weight: "bold")[NRP],
    ..data.anggota.map(a => (a.nama, a.nrp)).flatten(),
  )
}

#let halaman-cover(data) = {
  set page(
    paper: "a4",
    margin: 0cm,
    fill: its-blue,
    header: none,
    footer: none,
    numbering: none,
  )

  // Band putih atas dengan logo
  block(
    fill: its-white,
    width: 100%,
    height: 4.6cm,
    inset: (left: 2cm, right: 3cm, top: 1cm, bottom: 2cm),
    _logo-full(),
  )

  // Konten biru di bawah band
  pad(left: 3cm, right: 3cm, top: 0.6cm, bottom: 0cm)[
    #set text(fill: its-white, font: "Trebuchet MS")
    #set par(first-line-indent: 0pt, justify: false, leading: 0.85em)

    // Jenis laporan dan mata kuliah
    #text(size: 14pt, weight: "bold")[#data.tipe – #upper(data.mata-kuliah)]
    #v(1cm)

    // Judul
    #text(size: 22pt, weight: "bold")[#upper(data.judul)] \
    #text(size: 14pt)[#data.subjudul]
    #v(2cm)

    // Kelompok
    #text(size: 14pt, weight: "bold")[#upper(data.kelompok)]
    #v(0.4cm)
    #tabel-anggota(data)
    #v(1.2cm)

    #text(size: 12pt)[#data.catatan]

    #v(2.6cm)

    // Institusi
    #text(size: 14pt, weight: "bold")[#data.institusi.departemen] \
    #text(size: 12pt)[#data.institusi.fakultas] \
    #text(size: 12pt)[#data.institusi.nama] \
    #text(size: 12pt)[#data.institusi.kota] \
    #text(size: 12pt)[#data.tahun]
  ]
}
