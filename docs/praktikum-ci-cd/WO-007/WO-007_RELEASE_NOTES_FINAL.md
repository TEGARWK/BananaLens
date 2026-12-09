# BananaLens v1.0.1 — Maintenance Update

Versi aplikasi naik dari **1.0.0+1** ke **1.0.1+2** dan label versi di Profil menampilkan versi baru. Kandidat Android dan Windows dibuat melalui GitHub Actions. Update mempertahankan fitur, application ID Android `com.fruitlens.fruitlens`, sertifikat signing release, dan kompatibilitas database SQLite schema 5.

## Hasil uji update

Project Owner memperbarui Android tanpa uninstall. Sesi, riwayat, foto, dan detail klasifikasi lama tetap tersedia. Pemindaian baru berhasil ditambahkan, dan data lama serta baru tetap tersedia setelah restart. Pada Windows, owner dapat menggunakan kembali akun dan data lokal, menyimpan pemindaian baru, dan membukanya kembali setelah restart.

## Update Android

1. Unduh APK resmi dan cocokkan SHA-256 dengan file `.apk.sha256`.
2. Instal APK v1.0.1 di atas v1.0.0. Pertahankan instalasi lama dan data aplikasi selama proses update.
3. Buka BananaLens dan periksa sesi, riwayat serta foto yang sudah tersimpan.

## Update Windows x64

1. Tutup BananaLens v1.0.0. Bila perlu, cadangkan data pengguna di `%APPDATA%\TEGARWK\BananaLens`.
2. Unduh ZIP v1.0.1 dan cocokkan SHA-256 dengan file `.zip.sha256`. Ekstrak seluruh isi ZIP ke folder aplikasi baru.
3. Jalankan `BananaLens.exe` dengan akun Windows yang sama dan pertahankan direktori data pengguna.

## Keterbatasan

- EXE Windows berstatus Authenticode `NotSigned`. SmartScreen dapat menampilkan peringatan. Windows memakai resep lokal dan chat demo berlabel.
- Gemini live pada Android memerlukan internet, layanan Firebase, kuota model, dan App Check yang valid.
- Pengujian fisik mencakup perangkat Project Owner. Metadata perangkat belum diberikan.

## Verifikasi

Technical acceptance **22/22**, Android OAT **15/15**, dan Windows OAT **10/10**. Analyzer menemukan **0 masalah**, automated tests **171/171**, dan regresi terarah **36/36** lulus. Source commit `63fc6de0a35b46360de66d574c393007b0b35593`. [Run distribusi](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532)

- SHA-256 APK `ad54e16b719485e9ed0bbdf93ae1eab3b21f6f04c7948f44dc16c1edc721b7da`
- SHA-256 ZIP `0f67e124443fc379a82c7363bfc310f4569ca6336a28ff5918b6ad89c80c8480`
