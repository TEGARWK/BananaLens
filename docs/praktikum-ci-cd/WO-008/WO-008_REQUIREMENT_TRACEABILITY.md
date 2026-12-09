# Matriks kebutuhan praktikum

Sumber pemetaan untuk CI/CD adalah baseline WO-008 §8 dan materi presentasi pada §23. Project Manager telah mempelajari instruksi dosen sebelumnya. Pemetaan langsung ke dokumen asli **pending review Project Manager pada Final QC-008**. Status tabel menilai baseline WO-008.

| ID | Kebutuhan | Sumber instruksi | Implementasi aktual | WO | Evidence path | Evidence URL | Status | Catatan |
|---|---|---|---|---|---|---|---|---|
| R01 | Build dan release Flutter | WO-008 §8 | Workflow mengemas APK signed dan ZIP portabel | 004 | [Bukti](BANANALENS_CI_CD_DOCUMENTATION.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) | COMPLETE | Sesuai baseline. |
| R02 | Konsep pembuatan keystore | WO-008 §8 | Contoh keytool aman dan pemakaian keystore owner | 002-R1 | [Bukti](BANANALENS_CI_CD_DOCUMENTATION.md) | — | COMPLETE WITH NOTES | Contoh interaktif; release memakai key existing. |
| R03 | Konfigurasi key.properties | WO-008 §8 | Template, guard release dan konfigurasi lokal ignored | 002 | [Bukti](../../../android/key.properties.example) | — | COMPLETE | Sesuai baseline. |
| R04 | Versi pubspec.yaml | WO-008 §8 | Versi final 1.0.1+2 | 007 | [Bukti](../../../pubspec.yaml) | [GitHub](https://github.com/TEGARWK/BananaLens/blob/v1.0.1/pubspec.yaml) | COMPLETE | Sesuai baseline. |
| R05 | Persiapan repository | WO-008 §8 | Repo publik dan ref tepercaya | 000/004 | [Bukti](BANANALENS_EVIDENCE_INDEX.md) | — | COMPLETE | Sesuai baseline. |
| R06 | Git ignore | WO-008 §8 | Aturan material signing dan konfigurasi privat | 002/003 | [Bukti](../../../.gitignore) | — | COMPLETE | Sesuai baseline. |
| R07 | GitHub Secrets | WO-008 §8 | Empat secret nama saja dan probe JAR sukses | 003 | [Bukti](../WO-003/WO-003_TEST_RESULTS.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48058832304) | COMPLETE | Sesuai baseline. |
| R08 | GitHub Actions Android | WO-008 §8 | Ubuntu, Java, build, signature dan upload | 004 | [Bukti](BANANALENS_CI_CD_DOCUMENTATION.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) | COMPLETE | Sesuai baseline. |
| R09 | GitHub Actions Windows | WO-008 §8 | MSVC, SQLite, TFLite, build dan ZIP | 004 | [Bukti](../WO-004/WO-004_PIPELINE_EVIDENCE.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) | COMPLETE | Sesuai baseline. |
| R10 | Quality otomatis | WO-008 §8 | Analyzer dan 171 tes pascamerge | 007 | [Bukti](../WO-007/WO-007_FINAL_TEST_RESULTS.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48278893545) | COMPLETE | Sesuai baseline. |
| R11 | Eksekusi workflow | WO-008 §8 | Distribusi manual dan quality otomatis | 004/007 | [Bukti](BANANALENS_CI_CD_DOCUMENTATION.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) | COMPLETE | Sesuai baseline. |
| R12 | Troubleshooting build | WO-008 §8 | Recovery Windows, signing Android dan concurrency | 001–007 | [Bukti](BANANALENS_TROUBLESHOOTING.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/47808846398) | COMPLETE | Sesuai baseline. |
| R13 | Unduhan APK artifact | WO-008 §8 | Archive dan digest terverifikasi | 004/007 | [Bukti](../WO-007/WO-007_ARTIFACT_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) | COMPLETE | Sesuai baseline. |
| R14 | Unduhan Windows ZIP artifact | WO-008 §8 | ZIP, checksum dan manifest terverifikasi | 004/007 | [Bukti](../WO-007/WO-007_ARTIFACT_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) | COMPLETE WITH NOTES | GitHub Release menjadi jalur unduh stabil. |
| R15 | Pengujian APK | WO-008 §8 | Verifier signature dan 15 skenario owner | 005 | [Bukti](../WO-005/WO-005_ANDROID_ACCEPTANCE.md) | — | COMPLETE WITH NOTES | GitHub Release menjadi jalur unduh stabil. |
| R16 | Pengujian EXE | WO-008 §8 | Startup runner dan 10 skenario owner | 005 | [Bukti](../WO-005/WO-005_WINDOWS_ACCEPTANCE.md) | — | COMPLETE WITH NOTES | OAT owner; metadata fisik terbatas. |
| R17 | Rilis v1.0.0 | WO-008 §8 | Stable, empat aset dan tag pada commit build | 006 | [Bukti](../WO-006/WO-006_RELEASE_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) | COMPLETE | Sesuai baseline. |
| R18 | Version bump v1.0.1 | WO-008 §8 | 1.0.0+1 → 1.0.1+2 | 007 | [Bukti](../WO-007/WO-007_VERSION_COMPARISON.md) | [GitHub](https://github.com/TEGARWK/BananaLens/commit/63fc6de0a35b46360de66d574c393007b0b35593) | COMPLETE | Sesuai baseline. |
| R19 | Rilis v1.0.1 | WO-008 §8 | Latest stable; empat unduhan publik lulus | 007 | [Bukti](../WO-007/WO-007_RELEASE_MANIFEST.md) | [GitHub](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1) | COMPLETE | Sesuai baseline. |
| R20 | Update tanpa uninstall | WO-008 §8 | Owner melaporkan A01–A02 lulus | 007 | [Bukti](../WO-007/WO-007_STAGE-B_REPORT.md) | — | COMPLETE WITH NOTES | OAT owner; metadata fisik terbatas. |
| R21 | Persistensi data | WO-008 §8 | Fixture schema 5 dan OAT setelah restart | 007 | [Bukti](BANANALENS_FINAL_TEST_REPORT.md) | — | COMPLETE WITH NOTES | OAT owner; metadata fisik terbatas. |
| R22 | Bukti praktikum | WO-008 §8 | Indeks, laporan, metadata, dan run aktual | 008 | [Bukti](BANANALENS_EVIDENCE_INDEX.md) | — | COMPLETE | Sesuai baseline. |
| R23 | Presentasi 12 slide dan Code Flow | WO-008 §23 | Konten Markdown, narasi dan diagram khusus slide 09 | 008 | [Bukti](BANANALENS_PRESENTATION_CONTENT.md) | — | COMPLETE WITH NOTES | Rubrik asli pending review. |
