# Manifest artefak WO-004

Run distribusi `48063771642` memakai `refs/heads/feature/automated-ci-cd` dan commit `4e58fc77801493ededaadc1068738ac232733a3d`. Versi sumber `1.0.0+1`. File biner disimpan di direktori QA lokal yang diabaikan Git. Owner kemudian melaporkan runtime perangkat fisik **25/25 PASS** melalui WO-005. [GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) · [Hasil OAT](../WO-005/WO-005_REPORT.md)

## Android

| Properti | Nilai |
|---|---|
| Kontainer dan ID | `BananaLens-1.0.0-android` · `16168469903` |
| File | `BananaLens-1.0.0-android.apk`, `.apk.sha256` |
| Ukuran APK | 133.817.780 byte |
| Ukuran kontainer GitHub | 67.309.755 byte |
| SHA-256 APK | `b127c8786643d4d56a29362bc370f61cd6db751a046eec337b2e03bf78a714b0` |
| Package dan versi | `com.fruitlens.fruitlens` · `1.0.0+1` |
| SHA-1 sertifikat | `230DE9F094066178982535BD31C48D4A6D40E512` |
| SHA-256 sertifikat | `ED09BC61D7DAF2ABD8E9862E912737D99DAE01306765F0B3FD23AFEDC39BC6FD` |
| Verifikasi runner | PASS · signature release owner, alignment 16 KiB dan 586 entri lolos pemeriksaan |
| Verifikasi setelah unduh | PASS · SHA-256 APK, signature release owner, alignment, package, versi dan scan 586 entri |
| Waktu verifikasi | 8 Desember 2026, 20:01:40 WIB |
| Kedaluwarsa kontainer | 11 Desember 2026, 20:01:40 WIB |
| Lokasi lokal | `.dart_tool/wo004/downloads/android/` |

[Unduh kontainer Android](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/artifacts/16168469903) · [Bukti verifikasi APK](evidence/android-download-verified.json)

## Windows x64

| Properti | Nilai |
|---|---|
| Kontainer dan ID | `BananaLens-1.0.0-windows-x64` · `16169503687` |
| File | `BananaLens-1.0.0-windows-x64.zip`, `.zip.sha256`, `bundle-files.sha256` |
| Ukuran ZIP | 34.638.486 byte |
| Ukuran kontainer GitHub | 34.546.408 byte |
| SHA-256 ZIP | `218015c8445f0d2eab23721976532030c2cdffba1228995e41d28b577a187ce4` |
| Metadata EXE | PE x64, `1.0.0.1`, Authenticode `NotSigned` |
| Verifikasi runner | PASS · startup dari hasil ekstraksi dan 60 file lolos pemeriksaan |
| Verifikasi setelah unduh | PASS · SHA-256 ZIP, manifest lengkap, PE x64, runtime dan scan 60 file |
| Waktu verifikasi | 8 Desember 2026, 20:00:13 WIB |
| Kedaluwarsa kontainer | 11 Desember 2026, 20:00:13 WIB |
| Lokasi lokal | `.dart_tool/wo004/downloads/windows/` |

[Unduh kontainer Windows](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/artifacts/16169503687) · [Bukti verifikasi ZIP](evidence/windows-download-verified.json)
