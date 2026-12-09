# Evidence index

Bukti authoritative menetapkan status terbaru. Bukti historis dipertahankan untuk menelusuri perubahan; status sementara di dalamnya mencerminkan tanggal dan tahap masing-masing.

| ID | Evidence title | Requirement | WO | File path | Public URL | Tipe | Status | Catatan |
|---|---|---|---|---|---|---|---|---|
| E01 | Audit kesiapan awal | Repository dan toolchain | 000 | — | — | Laporan lokal | Historical | WO-000_REPORT.md tersedia di folder lokal WO-000 yang belum terlacak; referensi archival melalui WO-001. |
| E02 | Feasibility Windows | Build, SQLite, fallback | 001 | [Bukti](../WO-001/WO-001_REPORT.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/47788616557) | Laporan dan run | Historical | Run awal gagal; recovery tercatat. |
| E03 | Native runtime dan CMake | TFLite, MSVC, packaging | 001-R1/R2 | [Bukti](../WO-001-R2/WO-001-R2_REPORT.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/47813615167) | Laporan dan log | Historical | Startup runner bukan OAT fisik. |
| E04 | Android signing | APK signed dan fingerprint | 002/R1 | [Bukti](../WO-002-R1/WO-002-R1_SIGNING_VERIFICATION.md) | — | Metadata APK | Existing PASS | Keystore privat dikecualikan. |
| E05 | Firebase AI dan App Check | Integrasi Gemini Android | 002A | [Bukti](../WO-002A/WO-002A_PRESENTATION_EVIDENCE.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/47843952632) | Laporan dan fixture | Existing PASS | Bukti layanan live berasal dari owner. |
| E06 | GitHub Secrets dan probe | Signing CI aman | 003 | [Bukti](../WO-003/WO-003_TEST_RESULTS.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48058832304) | Workflow dan hasil | Existing PASS | Empat nama saja. |
| E07 | Build baseline | Android/Windows dan retensi | 004 | [Bukti](../WO-004/WO-004_ARTIFACT_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) | Manifest dan run | Existing PASS | Retensi Actions terbatas. |
| E08 | OAT awal | 15 Android + 10 Windows | 005 | [Bukti](../WO-005/WO-005_REPORT.md) | — | Pengujian owner | Authoritative PASS | Metadata perangkat NOT PROVIDED. |
| E09 | Rilis v1.0.0 | Aset publik dan checksum | 006 | [Bukti](../WO-006/WO-006_RELEASE_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) | Manifest dan release | Authoritative PASS | Previous stable, tag pada tested commit. |
| E10 | Kandidat update | Version bump, signature, SQLite | 007-A | [Bukti](../WO-007/WO-007_ARTIFACT_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) | Manifest dan run | Historical stage PASS | Snapshot NOT RUN mendahului OAT. |
| E11 | OAT update | Data lama/baru setelah restart | 007-B | [Bukti](../WO-007/WO-007_STAGE-B_REPORT.md) | — | Laporan owner | Authoritative PASS | 25/25 dan billed amount pasca-WO-007 $0. |
| E12 | Matriks versi dan data | Identitas, versi dan schema | 007 | [Bukti](../WO-007/WO-007_VERSION_COMPARISON.md) | [GitHub](https://github.com/TEGARWK/BananaLens/commit/63fc6de0a35b46360de66d574c393007b0b35593) | Matriks dan fixture | Existing PASS | Bukti teknis pendukung. |
| E13 | Quality main | 171 tes, analyzer 0 | 007-C | [Bukti](../WO-007/evidence/stage-c/main-quality.json) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48278893545) | Log GitHub | Authoritative PASS | Percobaan kedua setelah concurrency. |
| E14 | Audit release | Secret, provenance, cleanup | 007-C | [Bukti](../WO-007/WO-007_FINAL_SECURITY_REPORT.md) | — | Laporan audit | Authoritative PASS | Pemindaian sesuai cakupan laporan. |
| E15 | Rilis v1.0.1 | Empat unduhan dan checksum | 007-C | [Bukti](../WO-007/WO-007_RELEASE_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1) | Manifest dan release | Authoritative PASS | Latest stable. |
| E16 | Unduhan publik dan preservasi | HTTP 200, ukuran dan hash | 007-C | [Bukti](../WO-007/evidence/stage-c/public-downloads.json) | — | JSON verifikasi | Authoritative PASS | Bukti unduhan anonim. |
| E17 | Keputusan Final QC | 78/78 dan approval owner | 007 | [Bukti](../WO-007/WO-007_FINAL_QC.md) | — | Laporan QC | Authoritative PASS | Stage A/B/C terkonsolidasi. |
| E18 | Rubrik asli, bukti visual OAT | Verifikasi akademik dan metadata perangkat | 008 | — | — | Review Project Manager | Pending / NOT PROVIDED | Gunakan baseline WO-008. Bukti visual dan device metadata owner belum diberikan. |
