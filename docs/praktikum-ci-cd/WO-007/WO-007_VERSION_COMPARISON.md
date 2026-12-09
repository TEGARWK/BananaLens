# Perbandingan v1.0.0 dan kandidat v1.0.1

## Penyimpanan dan identitas

| Aspek | v1.0.0 | v1.0.1 |
|---|---|---|
| Android package | `com.fruitlens.fruitlens` | `com.fruitlens.fruitlens` |
| Versi sumber | `1.0.0+1` | `1.0.1+2` |
| Firebase project | `fruitlens-447e4` · Spark | `fruitlens-447e4` · Spark |
| SQLite schema | `fruitlens.db`, schema 5 | `fruitlens.db`, schema 5 |
| SQLite Android | Direktori database privat package dari `getDatabasesPath()` | Direktori yang sama |
| Foto Android | Direktori dokumen privat aplikasi `app_flutter/scans`, dengan path tersimpan di riwayat | Direktori dan mapping yang sama |
| Sesi, konfigurasi, sinkronisasi Android | Firebase Authentication dan SharedPreferences, profil serta scan disinkronkan per UID melalui Firestore | Mekanisme dan project yang sama |
| Direktori data Windows | `%APPDATA%\TEGARWK\BananaLens`, berdasarkan CompanyName dan ProductName pada resource EXE | Identitas resource yang sama, independen dari folder ekstraksi ZIP |
| Data Windows | `fruitlens.db` lewat SQLite FFI, foto di `scans`, akun lokal/sesi dan konfigurasi di SharedPreferences pada data aplikasi | Layout dan provider yang sama |
| Arsitektur Windows | PE x64 | PE x64 |
| FileVersion dan ProductVersion EXE | `1.0.0.1` | `1.0.1.2` |
| SHA-1 sertifikat Android | `230DE9F094066178982535BD31C48D4A6D40E512` | `230DE9F094066178982535BD31C48D4A6D40E512` |
| SHA-256 sertifikat Android | `ED09BC61D7DAF2ABD8E9862E912737D99DAE01306765F0B3FD23AFEDC39BC6FD` | `ED09BC61D7DAF2ABD8E9862E912737D99DAE01306765F0B3FD23AFEDC39BC6FD` |
| SHA-256 APK | `b127c8786643d4d56a29362bc370f61cd6db751a046eec337b2e03bf78a714b0` | `ad54e16b719485e9ed0bbdf93ae1eab3b21f6f04c7948f44dc16c1edc721b7da` |
| SHA-256 ZIP | `218015c8445f0d2eab23721976532030c2cdffba1228995e41d28b577a187ce4` | `0f67e124443fc379a82c7363bfc310f4569ca6336a28ff5918b6ad89c80c8480` |

`AppDatabase` memilih database factory per platform, mengaktifkan foreign keys dan memakai `onUpgrade` untuk versi schema lama. Update 5 → 5 tidak memasuki migrasi. Source database, repositori, autentikasi, gambar, Firebase dan lockfile identik terhadap tag v1.0.0. Fixture sintetis membuka ulang database dan foto yang dibuat oleh implementasi dari tag itu. Persistensi perangkat fisik masih **NOT RUN**.

Resource kedua EXE diverifikasi dari bundel masing-masing. `CompanyName=TEGARWK` dan `ProductName=BananaLens` cocok. Plugin `path_provider_windows` menggunakan dua field itu untuk subdirektori di RoamingAppData. [Bukti perbandingan resource](evidence/windows-pe-comparison.json)

[Artefak v1.0.0](../WO-006/WO-006_RELEASE_MANIFEST.md) · [Metadata artefak kandidat](WO-007_ARTIFACT_MANIFEST.md)
