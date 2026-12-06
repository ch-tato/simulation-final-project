// ============================================================
// Asumsi Model (bagian dari pembahasan model)
// ============================================================

= Asumsi Model

Hal yang tidak dirinci di buku ditetapkan sebagai berikut:

+ Rak sebelum S1 selalu penuh; `Shipped` tidak terbatas.
+ Setelah proses, stasiun memesan slot di rak hilir. Kalau penuh, gizmo dan operator/mesin tertahan (blocking). Gizmo dianggap keluar rak saat stasiun hilir mulai load.
+ TTF hanya berjalan saat stasiun sibuk (load, proses, unload). Blocked, starved, menunggu operator, lunch, dan resupply tidak mengurangi TTF.
+ Repair dikerjakan operator. Di S4/S5, kerusakan saat proses memanggil operator bersama; waktu menunggu operator dihitung sebagai down.
+ Lunch pada jam ke-4,0–4,5 tiap shift. Load, proses manual, unload, resupply, dan repair berhenti lalu dilanjutkan; mesin S4/S5 tetap memproses.
+ Resupply dikerjakan operator setelah unload. Kalau dua part habis bersamaan, waktunya dijumlah.
+ Operator S4/S5 melayani permintaan berdasarkan urutan waktu (FIFO).
+ Tidak ada waktu jalan operator, setup, atau absen selain lunch.

Asumsi 2 dan 7 paling berpengaruh ke hasil; pengaruhnya diuji di Bab Validasi.
