# WO-007 Stage C — Rilis resmi BananaLens v1.0.1

**COMPLETED WITH NOTES. P0 24/24 PASS dan P1 7/7 PASS.** v1.0.1 adalah Latest Stable Release, ID `474999806`, dipublikasikan 9 Desember 2026 pukul 17:20:29 WIB. Keempat aset lolos unduhan anonim dan pencocokan SHA-256. v1.0.0 tetap tersedia dan tidak berubah. Tidak ada blocker publikasi. Final QC keseluruhan menunggu review Project Manager dan persetujuan owner. [Rilis resmi](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1)

Stage A **22/22 PASS / APPROVED**. Stage B **25/25 PASS / APPROVED** berdasarkan OAT Project Owner, Android 15/15 dan Windows 10/10. Owner mengonfirmasi billed amount Actions pasca-WO-007 **$0**. Feature Freeze **ACTIVE**. [Stage A](WO-007_REPORT.md) · [Stage B](WO-007_STAGE-B_REPORT.md)

## Integrasi dan provenance

Kandidat dari `feature/update-v1.0.1` diintegrasikan non-destruktif ke `main` pada `6a7a686`. Build inputs dari `63fc6de0a35b46360de66d574c393007b0b35593` identik dengan merge. Kandidat asli dari run `48270808532` digunakan kembali. Dua biner dan checksum telah diverifikasi sebelum staging. Tidak ada cloud distribution build tambahan. [Run distribusi asli](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) · [Audit keamanan](WO-007_FINAL_SECURITY_REPORT.md)

## Anggaran

Repo tetap publik dan quality check pascamerge menggunakan runner standar. Akun owner mengonfirmasi $0 pasca-build WO-007, dan data billing setelah publikasi belum dikonfirmasi. Penyebaran memakai GitHub Releases dan paket berada di bawah batas ukuran per aset. Firebase Spark dan konfigurasi biaya yang ada dipertahankan. [GitHub Actions billing](https://docs.github.com/en/actions/concepts/billing-and-usage) · [GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)

## Kriteria penerimaan Stage C

| ID | Kriteria | Status |
|---|---|---|
| P0-01 | Persetujuan Stage A 22/22 | PASS |
| P0-02 | Persetujuan Stage B 25/25 | PASS |
| P0-03 | Owner mengonfirmasi billed amount $0 | PASS |
| P0-04 | APK asli dan checksum cocok | PASS |
| P0-05 | ZIP asli dan checksum cocok | PASS |
| P0-06 | Sertifikat APK sama dengan v1.0.0 | PASS |
| P0-07 | Application ID dan versi 1.0.1+2 | PASS |
| P0-08 | Metadata EXE dan manifest Windows | PASS |
| P0-09 | Audit repo dan arsip | PASS |
| P0-10 | Integrasi kandidat ke main | PASS |
| P0-11 | Quality check main | PASS, 171/171 setelah satu rerun |
| P0-12 | Provenance build inputs | PASS |
| P0-13 | Annotated tag pada tested commit | PASS |
| P0-14 | Release notes final | PASS |
| P0-15 | Empat aset rilis | PASS |
| P0-16 | Rilis stable v1.0.1 | PASS |
| P0-17 | Unduhan Android anonim | PASS |
| P0-18 | Unduhan Windows anonim | PASS |
| P0-19 | Kedua checksum dapat diunduh anonim | PASS |
| P0-20 | SHA-256 aset publik cocok | PASS |
| P0-21 | Rilis v1.0.0 tetap tersedia dan sama | PASS |
| P0-22 | v1.0.1 sebagai Latest Stable | PASS |
| P0-23 | Feature Freeze dan tanpa layanan berbayar baru | PASS |
| P0-24 | Bukti praktikum dan metadata publikasi | PASS |
| P1-01 | Panduan update Android | PASS |
| P1-02 | Panduan update Windows | PASS |
| P1-03 | Known limitations | PASS |
| P1-04 | Metadata perangkat sesuai informasi owner | PASS, detail NOT PROVIDED |
| P1-05 | Build cloud distribusi tambahan dihindari | PASS |
| P1-06 | Perbandingan sebelum dan sesudah | PASS |
| P1-07 | Kesiapan dokumentasi WO-008 | PASS |

[Manifest rilis](WO-007_RELEASE_MANIFEST.md) · [Catatan rilis](WO-007_RELEASE_NOTES_FINAL.md) · [Verifikasi akhir](WO-007_FINAL_TEST_RESULTS.md) · [Final QC](WO-007_FINAL_QC.md)
