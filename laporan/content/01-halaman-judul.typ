// ============================================================
// Halaman judul dalam (putih), data dari data.yaml
// Pakai Lambang ITS (berwarna) + stripe biru di bawah logo
// ============================================================

#import "../template/lib.typ": *
#import "00-cover.typ": tabel-anggota

#let its-blue = rgb(0, 103, 171)

#let _logo-lambang() = image("../assets/brand/Lambang-ITS-2.png", height: 2.65cm)

#let halaman-judul(data) = {
  set page(
    paper: "a4",
    margin: 0cm,
    fill: white,
    header: none,
    footer: none,
    numbering: none,
  )
  set text(font: "Trebuchet MS")
  set par(first-line-indent: 0pt, justify: false, leading: 0.85em)

  // Blok atas: lambang ITS di kiri
  block(
    width: 100%,
    height: 4cm,
    inset: (left: 2cm, right: 3cm, top: 1cm, bottom: 2cm),
    _logo-lambang(),
  )

  // Stripe biru horizontal
  block(fill: its-blue, width: 100%, height: 0.85cm)

  // Konten di bawah stripe
  pad(left: 3cm, right: 3cm, top: 0.4cm, bottom: 0cm)[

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
