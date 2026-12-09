# WO-006 — Rilis resmi BananaLens v1.0.0

**COMPLETED WITH NOTES. P0 22/22 PASS, P1 7/7 PASS.** GitHub menampilkan `v1.0.0` sebagai Latest Release. Halaman dan empat unduhan publik lulus verifikasi anonim. Catatan penerimaan mencakup EXE Windows `NotSigned` dan metadata perangkat OAT yang belum diberikan. Tidak ada blocker publikasi. [Release resmi](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0)

**Final QC-006 PASS WITH NOTES / APPROVED, 29/29 diterima.** Project Owner menerima BananaLens v1.0.0 sebagai rilis stable resmi dan mengotorisasi persiapan kandidat WO-007. Feature Freeze **ACTIVE**.

Final QC-004 **PASS WITH NOTES / APPROVED (29/29)**. Final QC-005 **PASS / APPROVED (25/25)** berdasarkan OAT Project Owner pada artefak WO-004. Android **15/15**, Windows **10/10**, 0 gagal, 0 belum diuji. Windows `NotSigned` diterima owner untuk praktikum. Feature Freeze **ACTIVE**. [Final QC-004](../WO-004/WO-004_REPORT.md) · [Final QC-005](../WO-005/WO-005_FINAL_QC.md)

## Integrasi dan provenance

Audit pra-merge lulus. WO-004 masuk ke `main` melalui merge `64c13cf` dan quality check otomatis lulus. Tag annotated `v1.0.0` menunjuk langsung ke source build `4e58fc77801493ededaadc1068738ac232733a3d`, yang berada dalam history `main`. Perbandingan build inputs terhadap merge menghasilkan selisih kosong. Seluruh aset menggunakan salinan asli yang disetujui. [Quality main](https://github.com/TEGARWK/BananaLens/actions/runs/48070789947) · [Build asli](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642)

## Publikasi dan anggaran

Release `473780162` dipublikasikan sebagai stable `v1.0.0` pada 8 Desember 2026 pukul 20:32:52 WIB. Ukuran dan digest empat aset draft telah dicocokkan sebelum publikasi. Project Owner mengonfirmasi billed amount Actions pasca-WO-004 **$0**. Repository publik memakai runner standar dan plan Firebase Spark. Rilis memakai ulang aset yang diuji sehingga tidak memerlukan build cloud baru. Push `main` memicu quality checks tanpa build distribusi. Aset Release berada di bawah batas per file GitHub. [Release resmi](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) · [Ketentuan GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)

## Acceptance

| ID | Kriteria | Status |
|---|---|---|
| P0-01 | Final QC-004 dan owner approval | PASS |
| P0-02 | Final QC-005 dan OAT 25/25 | PASS |
| P0-03 | Audit keamanan repo | PASS |
| P0-04 | Integrasi WO-004 ke main | PASS |
| P0-05 | APK asli dan checksum | PASS |
| P0-06 | ZIP asli dan checksum | PASS |
| P0-07 | Signature Android release owner | PASS |
| P0-08 | Package dan versi APK | PASS |
| P0-09 | Manifest 60 file Windows | PASS |
| P0-10 | Audit kredensial package dan staging | PASS |
| P0-11 | Source provenance dan tag | PASS |
| P0-12 | Anggaran Rp0 | PASS berdasarkan konfirmasi owner |
| P0-13 | Annotated tag pada commit yang benar | PASS |
| P0-14 | Release notes | PASS |
| P0-15 | Empat aset release | PASS |
| P0-16 | Stable release dipublikasikan | PASS |
| P0-17 | Android dapat diunduh publik | PASS |
| P0-18 | Windows dapat diunduh publik | PASS |
| P0-19 | SHA-256 unduhan publik cocok | PASS |
| P0-20 | Feature Freeze dan konfigurasi Firebase | PASS |
| P0-21 | Tidak ada layanan berbayar baru | PASS |
| P0-22 | Bukti praktikum dan metadata release | PASS |
| P1-01 | Status Authenticode didokumentasikan | PASS |
| P1-02 | Panduan instalasi kedua platform | PASS |
| P1-03 | Keterbatasan Gemini dan App Check | PASS |
| P1-04 | Rencana update WO-007 | PASS |
| P1-05 | Metadata perangkat sesuai bukti yang tersedia | PASS, detail perangkat NOT PROVIDED |
| P1-06 | Build cloud tambahan tidak diperlukan | PASS |
| P1-07 | Jalur publik mandiri dari retensi Actions | PASS |

[Manifest](WO-006_RELEASE_MANIFEST.md) · [Verifikasi](WO-006_TEST_RESULTS.md) · [Audit keamanan](WO-006_SECURITY_REPORT.md) · [Bukti praktikum](WO-006_PRACTICUM_EVIDENCE.md) · [Tindakan owner](WO-006_OWNER_ACTIONS.md)
