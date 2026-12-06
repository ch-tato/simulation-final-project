// ============================================================
// Entry point utama — Laporan Final Project Simulasi Assembly Line Gizmo
// Compile: typst compile main.typ
// ============================================================

#import "template/lib.typ": *
#import "template/template.typ": template
#import "content/00-cover.typ": halaman-cover
#import "content/01-halaman-judul.typ": halaman-judul

// Load metadata dari data.yaml
#let data = yaml("data.yaml")

// Document metadata
#set document(
  title: data.judul,
  author: data.anggota.map(a => a.nama),
)

// Wrap semua konten dalam template
#show: template

// Isi tabel rata kiri (tidak justify) agar spasi antarkata tidak melebar
#show table: set par(justify: false)

// ============================================================
// HALAMAN SAMPUL (tanpa nomor halaman)
// ============================================================
#set page(numbering: none)

#halaman-cover(data)
#halaman-judul(data)

// ============================================================
// FRONT MATTER — penomoran romawi
// ============================================================
#set page(numbering: "i")
#counter(page).update(1)

#include "content/07-daftar-isi.typ"

// ============================================================
// MAIN MATTER — penomoran arab
// ============================================================
#set page(numbering: "1")
#counter(page).update(1)
#counter(heading).update(0)

#include "content/chapters/01-deskripsi-kasus.typ"
#include "content/chapters/02-diagram-alur.typ"
#include "content/chapters/03-model-jaamsim.typ"
#include "content/chapters/03b-asumsi.typ"
#include "content/chapters/07-input-analysis.typ"
#include "content/chapters/04-setting-eksperimen.typ"
#include "content/chapters/08-output-analysis.typ"
#include "content/chapters/05-verifikasi.typ"
#include "content/chapters/06-validasi.typ"
#include "content/chapters/09-decision-policy.typ"
#include "content/chapters/10-kesimpulan.typ"
