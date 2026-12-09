# Bukti praktikum WO-007

- Baseline stable `v1.0.0` memakai versi `1.0.0+1`. Kandidat `63fc6de` memuat perubahan ke `1.0.1+2`, dua label versi Profil, fallback resource Windows, dan penambahan satu ref distribusi tepercaya. [Rilis v1.0.0](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) · [Diff kandidat](https://github.com/TEGARWK/BananaLens/compare/85f0ef8...63fc6de)
- Quality gate menjalankan analyzer dan automated tests sebelum build kandidat paralel Android serta Windows. [Run distribusi](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532)
- Gunakan matriks untuk menunjukkan versi, schema SQLite, direktori data, ID package, fingerprint serta checksum kandidat. [Matriks sebelum/sesudah](WO-007_VERSION_COMPARISON.md) · [Manifest kandidat](WO-007_ARTIFACT_MANIFEST.md)
- Simpan bukti fisik dengan akun QA dalam laporan OAT Stage B: versi sebelum dan sesudah, riwayat dan foto lama, update Android tanpa uninstall, scan baru, serta EXE dan data lama Windows setelah restart. Tangkapan layar fisik belum tersedia. [Checklist dan catatan Stage B](WO-007_OWNER_ACTIONS.md)
