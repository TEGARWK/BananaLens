# Versi, instalasi, dan rilis

Flutter membaca `versionName+buildNumber` dari `pubspec.yaml`. Android menggunakan versionName dan versionCode. Resource Windows menampilkan format empat bagian. Kenaikan patch `1.0.0 → 1.0.1` mendemonstrasikan maintenance update dan persistensi, dengan penyesuaian label versi dan dukungan ref distribusi. Annotated tag menunjuk commit build masing-masing. GitHub Release menyimpan biner yang telah diuji beserta checksum.

| Aspek | v1.0.0 | v1.0.1 |
|---|---|---|
| Versi aplikasi / build | 1.0.0+1 / 1 | 1.0.1+2 / 2 |
| Publikasi WIB / release ID | 8 Des 2026 20:32:52 / 473780162 | 9 Des 2026 17:20:29 / 474999806 |
| Android application ID | com.fruitlens.fruitlens | com.fruitlens.fruitlens |
| Sertifikat signing SHA-256 | `ED09BC61D7DAF2ABD8E9862E912737D99DAE01306765F0B3FD23AFEDC39BC6FD` | Sama |
| SQLite | Schema 5 | Schema 5 |
| Direktori data pengguna | Android sandbox package; Windows `%APPDATA%\TEGARWK\BananaLens` | Sama |
| EXE FileVersion dan ProductVersion | 1.0.0.1 | 1.0.1.2 |
| Tested source | `4e58fc77801493ededaadc1068738ac232733a3d` | `63fc6de0a35b46360de66d574c393007b0b35593` |
| SHA-256 APK | `b127c8786643d4d56a29362bc370f61cd6db751a046eec337b2e03bf78a714b0` | `ad54e16b719485e9ed0bbdf93ae1eab3b21f6f04c7948f44dc16c1edc721b7da` |
| SHA-256 ZIP | `218015c8445f0d2eab23721976532030c2cdffba1228995e41d28b577a187ce4` | `0f67e124443fc379a82c7363bfc310f4569ca6336a28ff5918b6ad89c80c8480` |
| Status | Previous Stable Release | Latest Stable Release |

**Android.** Unduh APK resmi dan cocokkan SHA-256 dengan file checksum. Pada pemasangan awal, izinkan instalasi untuk sumber unduhan tersebut bila diminta. Untuk update, pasang v1.0.1 di atas v1.0.0 tanpa menghapus aplikasi atau clear data. Buka kembali dan periksa sesi, riwayat dan foto.

**Windows.** Tutup versi lama. Verifikasi ZIP, lalu ekstrak seluruh file ke folder aplikasi baru. Jalankan `BananaLens.exe` dengan akun Windows yang sama agar data aplikasi dapat digunakan kembali. Pertahankan DLL dan folder data bersama EXE. Jika diminta, gunakan Visual C++ Redistributable x64 resmi. EXE Authenticode `NotSigned` dapat memunculkan SmartScreen. [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist)

Di PowerShell, gunakan `Get-FileHash -Algorithm SHA256 -LiteralPath <file>`. Ambil hasil yang sama dengan manifest resmi. Aset GitHub Releases berbeda dari kontainer Actions yang punya masa retensi.

[Rilis v1.0.0](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) · [Rilis v1.0.1](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1) · [Manifest v1.0.0](../WO-006/WO-006_RELEASE_MANIFEST.md) · [Manifest v1.0.1](../WO-007/WO-007_RELEASE_MANIFEST.md)
