# Hasil verifikasi WO-006

| Pemeriksaan | Hasil |
|---|---|
| Android OAT | 15/15 PASS, dilaporkan Project Owner. |
| Windows OAT | 10/10 PASS, dilaporkan Project Owner. |
| APK asli dan staging | PASS. SHA-256 cocok, `apksigner` valid, sertifikat release owner, alignment 16 KiB, ID dan versi sesuai. 586 entri diperiksa. |
| ZIP asli dan staging | PASS. SHA-256 cocok, manifest 60 file, ZIP dapat diekstrak, PE x64, FileVersion/ProductVersion `1.0.0.1`, dan Authenticode `NotSigned`. |
| Catatan rilis dan aset draft | Empat nama, ukuran, dan digest GitHub cocok dengan file staging. |
| Quality check otomatis di `main` | PASS, analyzer 0 masalah dan 170/170 tes pada `64c13cf`. |
| Rilis publik | PASS, halaman release dan REST API dapat dibuka tanpa autentikasi. Status stable dan Latest Release. |
| Unduhan publik | PASS, empat file HTTP 200 setelah satu redirect per file tanpa autentikasi. Ukuran dan SHA-256 cocok dengan staging. |
| APK unduhan publik | PASS, signature, sertifikat, alignment, ID, versi, dan audit 586 entri. |
| ZIP unduhan publik | PASS, manifest 60 entri, PE x64, dan audit isi ZIP. |

OAT fisik berasal dari laporan Project Owner. Pemeriksaan teknis di atas dijalankan Codex. Build asli berasal dari WO-004. [OAT](../WO-005/WO-005_REPORT.md) · [Manifest](WO-006_RELEASE_MANIFEST.md)

[Job quality `main`](https://github.com/TEGARWK/BananaLens/actions/runs/48070789947) · [Verifikasi APK unduhan publik](evidence/public-android-verification.json) · [Verifikasi ZIP unduhan publik](evidence/public-windows-verification.json)
