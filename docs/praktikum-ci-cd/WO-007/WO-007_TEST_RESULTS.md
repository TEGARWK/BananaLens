# Hasil verifikasi Stage A

| Pemeriksaan lokal | Hasil |
|---|---|
| `flutter pub get --enforce-lockfile` | PASS. Lockfile identik dengan baseline. |
| `flutter analyze --no-pub` | PASS, 0 masalah. |
| `flutter test --no-pub --reporter expanded --concurrency=2` | PASS 171/171. Suite mencakup SQLite FFI, riwayat, scan, akun lokal, layanan Firebase, adapter platform, fallback resep, serta uji versi Profil dan resource Windows terhadap pubspec. |
| Tes regresi terarah | PASS 36/36. Metadata, schema SQLite, riwayat dan foto, autentikasi lokal dan Firebase, adapter Windows, serta fallback resep. |
| Fixture baseline sintetis | PASS. Test terpisah membuat SQLite v5 dengan implementasi `AppDatabase` dari tag `v1.0.0`, menutupnya, lalu membuka ulang melalui implementasi kandidat. Satu riwayat, detail klasifikasi, path dan byte file foto sintetis masih terbaca. |
| Preflight distribusi | PASS. Validasi YAML, Bash, PowerShell, permission, guard, tahap upload, penolakan signing kosong dan Base64 invalid, serta cleanup. |

## Cloud

Run WO-007 membangun commit `63fc6de0a35b46360de66d574c393007b0b35593` dengan quality gate sebelum job Android dan Windows. [Run distribusi](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532)

Quality gate cloud **PASS**. Analyzer 0 masalah dan **171/171** tes lulus. Rilis stable v1.0.0 dapat dibaca tanpa autentikasi dan digest empat aset cocok dengan bukti WO-006. [Job quality](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532/job/148187905303)

Windows **PASS** dalam 7 menit 32 detik. SQLite FFI, dua inferensi model melalui isolate, build native, dan startup dari hasil ekstraksi lulus. Metadata EXE PE x64 dan versi `1.0.1.2` sesuai. [Job Windows](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532/job/148189103786)

Android **PASS** dalam 9 menit 9 detik. Verifikasi cloud cocok dengan package, version code 2 dan fingerprint release v1.0.0. Alignment, audit 586 entri, cleanup file signing dan upload lulus. [Job Android](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532/job/148189104084)

Kedua paket unduhan **PASS**. SHA-256 cocok dengan file checksum dan ringkasan cloud. APK lulus inspeksi ulang dan ZIP cocok dengan 60 hash manifest. Metadata resource kedua EXE membuktikan identitas data Windows tetap sama. [Bukti kedua unduhan](WO-007_ARTIFACT_MANIFEST.md)

**Stage B NOT RUN.** Uji fixture dan startup runner menyediakan verifikasi teknis. Pengujian update atas instalasi fisik v1.0.0 memerlukan data QA Project Owner. [Checklist Stage B](WO-007_OWNER_ACTIONS.md)
