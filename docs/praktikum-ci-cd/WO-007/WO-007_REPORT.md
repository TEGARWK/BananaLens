# WO-007 — Kandidat update BananaLens v1.0.1

**READY FOR OWNER UPDATE TEST. Stage A 22/22 PASS.** Quality gate dan kedua build cloud selesai. APK dan ZIP telah diunduh dan diverifikasi ulang. Tidak ada blocker Stage A. Stage B menunggu pengujian fisik owner pada instalasi v1.0.0 dengan data QA.

**Final QC-006 PASS WITH NOTES / APPROVED, 29/29.** Owner menerima v1.0.0 sebagai rilis stable. Feature Freeze **ACTIVE**. Branch `feature/update-v1.0.1` berasal dari `main` sinkron di `85f0ef8`. Kandidat `63fc6de` mengubah versi `1.0.0+1` menjadi `1.0.1+2`, menyesuaikan label versi Profil dan fallback resource Windows, serta menambahkan guard ref eksplisit ke workflow WO-004. Nama paket artefak dan pemeriksaan metadata mengikuti `pubspec.yaml`. [QC-006](../WO-006/WO-006_REPORT.md) · [Rilis v1.0.0](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) · [Run kandidat](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532)

## Anggaran dan tahapan

Repo publik menggunakan runner standar Ubuntu dan Windows dengan retensi kandidat tiga hari. Penyimpanan aktif berubah dari lima kontainer, 205.456.490 byte, menjadi tujuh kontainer, 307.313.120 byte. Billed amount terakhir yang dikonfirmasi owner **$0** setelah WO-004. Nominal pasca-WO-007 menunggu data akun. Satu distribusi kandidat dijalankan. Stage B **NOT RUN** dan Stage C menunggu QC-007. [GitHub-hosted runners](https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job) · [Checklist owner](WO-007_OWNER_ACTIONS.md)

## Acceptance Stage A

| ID | Kriteria | Status |
|---|---|---|
| P0-01 | Final QC-006 dan persetujuan owner | PASS |
| P0-02 | Branch berasal dari main terverifikasi | PASS |
| P0-03 | Rilis v1.0.0 tetap tersedia dengan tag dan aset asli | PASS |
| P0-04 | Versi 1.0.1+2 | PASS |
| P0-05 | Application ID tetap | PASS |
| P0-06 | Sertifikat Android tetap | PASS |
| P0-07 | Android version code 2 | PASS |
| P0-08 | Kompatibilitas database teknis | PASS |
| P0-09 | Lokasi data pengguna kompatibel | PASS, audit source dan plugin |
| P0-10 | Analyzer 0 masalah | PASS |
| P0-11 | Minimum 170 automated tests | PASS, 171 lokal dan cloud |
| P0-12 | Android cloud build | PASS |
| P0-13 | Windows cloud build | PASS |
| P0-14 | Signature, ID dan versi APK | PASS |
| P0-15 | ZIP lengkap dan startup smoke | PASS |
| P0-16 | Kedua paket diunduh dan checksum cocok | PASS |
| P0-17 | Audit keamanan kedua artefak | PASS |
| P0-18 | Feature Freeze | PASS |
| P0-19 | Tanpa layanan berbayar baru | PASS |
| P0-20 | Matriks kompatibilitas | PASS |
| P0-21 | Checklist update fisik | PASS |
| P0-22 | Draft release notes | PASS |

[Hasil pengujian](WO-007_TEST_RESULTS.md) · [Matriks](WO-007_VERSION_COMPARISON.md) · [Audit keamanan](WO-007_SECURITY_REPORT.md) · [Manifest](WO-007_ARTIFACT_MANIFEST.md) · [Draft rilis](WO-007_RELEASE_NOTES_DRAFT.md) · [Bukti praktikum](WO-007_PRACTICUM_EVIDENCE.md)
