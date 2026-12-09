# Laporan pengujian akhir

| Tujuan | Metode dan sumber | Hasil yang diharapkan | Hasil aktual dan bukti |
|---|---|---|---|
| Kualitas kode | Analyze dan tes Flutter, lokal Codex dan GitHub Actions pada kandidat | Analyzer bersih dan suite lulus | **0 issues, 171/171 PASS**. [Stage A](../WO-007/WO-007_TEST_RESULTS.md) |
| Regresi terarah | Codex lokal, subset metadata versi, auth, penyimpanan dan fallback | Jalur inti lulus | **36/36 PASS**, subset sehingga tidak dijumlah dengan 171. [Stage A](../WO-007/WO-007_TEST_RESULTS.md) |
| Kompatibilitas schema | Fixture SQLite v5 dan foto sintetis dibuat dengan kode tag v1.0.0 dan dibaca oleh kandidat | Riwayat dan file yang sama terbaca | **PASS**. Bukti sintetis terpisah dari OAT. [Matriks](../WO-007/WO-007_VERSION_COMPARISON.md) |
| Build dan startup | Runner GitHub Windows dan Ubuntu, verifikasi native dan signing | Kedua paket terverifikasi | **PASS**. Startup dari ZIP, SQLite FFI, dua probe TFLite dan APK signed. [Run v1.0.1](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) |
| OAT awal | Pengujian perangkat dilaporkan owner | Fitur baseline dapat dipakai | Android **15/15**, Windows **10/10**, **25/25 PASS**. [WO-005](../WO-005/WO-005_REPORT.md) |
| Update dan persistensi | Pengujian perangkat dilaporkan owner, update Android tanpa uninstall | Sesi, foto, riwayat lama dan pemindaian baru tersedia setelah restart | Android **15/15**, Windows **10/10**, **25/25 PASS**. [Stage B](../WO-007/WO-007_STAGE-B_REPORT.md) |
| Quality pascamerge | Quality pada push main, percobaan 2 setelah cancellation concurrency | 171 lulus dan analyzer 0 | **PASS**. [Run main](https://github.com/TEGARWK/BananaLens/actions/runs/48278893545) |
| Distribusi publik | Unduh anonim, cocokkan ukuran/digest dan inspeksi ulang APK/ZIP | Empat aset cocok, rilis lama tersedia | **PASS** untuk v1.0.1 dan preservasi v1.0.0. [Bukti final](../WO-007/WO-007_FINAL_TEST_RESULTS.md) |

Final QC-006 **29/29 PASS WITH NOTES**. Final QC-007 **78/78 PASS WITH NOTES / APPROVED**, terdiri dari Stage A 22, Stage B 25, dan Stage C 24 P0 + 7 P1. Angka ini menghitung kriteria penerimaan, berbeda dari jumlah automated test dan OAT. Stage A yang memuat **NOT RUN** merekam kondisi sebelum OAT. Model perangkat, versi OS, waktu uji fisik dan tangkapan layar per skenario **NOT PROVIDED**. WO-008 menggunakan bukti yang sudah ada. [Final QC-007](../WO-007/WO-007_FINAL_QC.md)
