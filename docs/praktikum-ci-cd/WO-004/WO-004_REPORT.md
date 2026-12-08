# WO-004 — Pipeline otomatis Android dan Windows

**COMPLETED WITH NOTES. P0 22/22 PASS, P1 7/7 PASS.** Satu run cloud pada `4e58fc7` membangun kedua platform. Artefak berhasil diunggah, diunduh ulang, dan diverifikasi secara teknis. [Run distribusi](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642)

**Final QC-004 PASS WITH NOTES / APPROVED, 29/29 diterima.** Setelah verifikasi teknis di atas, Project Owner melaporkan OAT fisik Android 15/15 dan Windows 10/10, menerima Windows Authenticode `NotSigned`, dan mengonfirmasi billed amount Actions pasca-WO-004 **$0**. Feature Freeze **ACTIVE**. [Final QC-005](../WO-005/WO-005_FINAL_QC.md)

## Baseline dan Git

Final QC-003 **PASS / APPROVED, 22/22** berdasarkan persetujuan Project Owner. Audit pra-merge lulus dan WO-003 digabung secara non-destruktif ke `main` di `eafba19`. Branch `feature/automated-ci-cd` berasal dari commit tersebut. **Feature Freeze ACTIVE**. Package, Flutter, Dart, versi, sertifikat, source aplikasi, dan konfigurasi Firebase mengikuti baseline yang disetujui.

## Pipeline

- Quality checks otomatis untuk push dan PR menuju `main`, serta reusable call untuk distribusi manual. Quality memakai lockfile, analyzer, dan tes tanpa signing secrets. Concurrency membatalkan quality checks otomatis yang kedaluwarsa serta tidak membatalkan dispatch distribusi.
- Distribusi memakai workflow manual yang sudah terdaftar. Android dan Windows berjalan paralel sesudah quality lulus. Android memakai Ubuntu 24.04, Java 17, konfigurasi signing existing, verifikasi APK dan cleanup. Windows memakai runner `windows-2025-vs2026`, workaround native existing, SQLite FFI, probe TFLite dan startup dari ZIP.
- Upload menggunakan daftar file terverifikasi dan retensi tiga hari. Probe lama WO-003 tetap tersedia dan tidak dijalankan untuk distribusi WO-004. [Workflow dan bukti presentasi](WO-004_PIPELINE_EVIDENCE.md)

## Anggaran

Repo publik, runner standar, dan plan Firebase Spark mengikuti baseline yang disetujui. Pemeriksaan awal owner pada 8 Desember mencatat billed amount $0, dengan gross usage $0,73 pada 7 Desember dan kurang dari $0,01 pada 8 Desember. Penyimpanan artefak aktif naik dari 103.600.327 menjadi 205.456.490 byte. Kedua kontainer WO-004 memiliki retensi tiga hari. Owner mengonfirmasi ulang **billed amount $0** setelah run WO-004. [GitHub Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions)

## Acceptance

| ID | Kriteria | Status |
|---|---|---|
| P0-01 | Penutupan Final QC-003 | PASS |
| P0-02 | Audit dan merge WO-003 | PASS |
| P0-03 | Branch berasal dari `main` terbaru | PASS |
| P0-04 | Quality workflow otomatis | PASS |
| P0-05 | 0 analyzer issues | PASS |
| P0-06 | Minimal 170 tes lulus | PASS 170/170 |
| P0-07 | Build Android GitHub Actions | PASS |
| P0-08 | Sertifikat APK release existing | PASS |
| P0-09 | ID dan versi APK | PASS |
| P0-10 | Upload Android | PASS |
| P0-11 | Build Windows GitHub Actions | PASS |
| P0-12 | Kelengkapan ZIP | PASS |
| P0-13 | Startup dari hasil ekstraksi ZIP | PASS |
| P0-14 | Upload Windows | PASS |
| P0-15 | SHA-256 cocok setelah download | PASS untuk APK dan ZIP |
| P0-16 | Artefak lolos audit kredensial | PASS untuk APK dan ZIP |
| P0-17 | Cleanup signing terverifikasi | PASS |
| P0-18 | Signing fail-closed | PASS, uji negatif lokal |
| P0-19 | Isolasi signing secrets dari PR dan Windows | PASS |
| P0-20 | Firebase dan Feature Freeze dipertahankan | PASS |
| P0-21 | Tidak ada layanan berbayar baru | PASS |
| P0-22 | Bukti cloud dan metadata artefak | PASS |
| P1-01 | Validasi workflow | PASS |
| P1-02 | Build paralel Android dan Windows | PASS |
| P1-03 | Concurrency dan retensi artefak | PASS |
| P1-04 | Build dan verification summary | PASS |
| P1-05 | Petunjuk unduh dan verifikasi WO-005 | PASS |
| P1-06 | Review billing dengan keterbatasan data | PASS |
| P1-07 | Bukti praktikum CI/CD | PASS |

[Hasil tes](WO-004_TEST_RESULTS.md) · [Audit keamanan](WO-004_SECURITY_REPORT.md) · [Manifest artefak](WO-004_ARTIFACT_MANIFEST.md) · [Tindakan owner](WO-004_OWNER_ACTIONS.md)
