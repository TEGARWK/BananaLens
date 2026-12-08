# Hasil pengujian WO-004

## Preflight lokal

| Pemeriksaan | Hasil |
|---|---|
| Syntax dan kontrak | PASS. YAML kedua workflow, dependency job, trigger, guard ref, scope secret, upload, Bash dan PowerShell. |
| Fail-closed | PASS. Input kosong dan Base64 invalid ditolak. Direktori signing kosong setelah uji gagal decode. |
| APK verifier | PASS pada APK baseline. Signature, SHA-1/SHA-256 sertifikat owner, alignment 16 KiB, package, versi, dan scan 586 entri. Pola token GitHub klasik dibatasi ke format tepat setelah byte model bawaan ML Kit memicu deteksi awal yang keliru. |
| Windows baseline | Metadata PE x64 dan FileVersion/ProductVersion `1.0.0.1` sesuai baseline yang digunakan untuk pemeriksaan. |
| Regresi lokal terarah | PASS 23/23. SQLite FFI, perilaku platform, Gemini chat, dan fallback resep. |
| Firebase | Konfigurasi tracked berisi project `fruitlens-447e4`, package `com.fruitlens.fruitlens`, dan OAuth web client. Tidak ada diff source aplikasi atau lockfile dari `main`. |

## Eksekusi cloud

Satu kandidat `4e58fc7` dipicu dari branch `feature/automated-ci-cd`. Runtime perangkat fisik tetap **NOT RUN**. [Run kandidat](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642)

Quality gate selesai **PASS** dalam 2 menit 1 detik. `flutter pub get --enforce-lockfile` lulus, `flutter analyze --no-pub` 0 masalah, dan `flutter test --no-pub` 170/170 lulus. Verifikasi event push dan PR mencakup kontrak YAML. Run kandidat menjalankan workflow yang sama melalui reusable call. [Job quality](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/job/147468336518)

Windows native release, SQLite FFI, dan kedua probe isolate TFLite **PASS**. Startup menampilkan window utama dari ZIP yang diekstrak ke direktori independen. Metadata EXE `1.0.0.1` dan PE x64 lulus. [Job Windows](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/job/147469571004)

Android cloud release **PASS** dengan Java 17 dan Flutter 3.41.9. APK ditandatangani sertifikat release owner dan tetap memakai `com.fruitlens.fruitlens` `1.0.0+1`. Alignment lulus dan 586 entri lolos audit. Log mengonfirmasi cleanup berhasil sebelum upload. [Job Android](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/job/147469570952)

Kedua kontainer diunduh melalui GitHub CLI. Hash APK dan ZIP cocok dengan file `.sha256` dan metadata job. APK kembali lulus `apksigner`, alignment, package dan versi. Semua 60 entri ZIP cocok dengan manifest, termasuk EXE, DLL SQLite dan Flutter, data, dan runtime TFLite. Kedua arsip lulus audit nilai key Gemini lama dan material signing. [Manifest dan bukti download](WO-004_ARTIFACT_MANIFEST.md)
