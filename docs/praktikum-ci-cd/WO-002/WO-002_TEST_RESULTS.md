# WO-002 — Hasil verifikasi

| Pemeriksaan | Status | Bukti |
|---|---|---|
| `flutter pub get --enforce-lockfile` | PASS | Satu dependency dilepas, yaitu `flutter_dotenv`. |
| Format Dart | PASS | 173 file Dart source dan tes sesuai format. Menjalankan formatter dari root sempat menemui path cache Gradle lama, jadi pengecekan diarahkan ke file Dart yang dilacak. |
| `flutter analyze --no-pub` | PASS | 0 isu. |
| `flutter test --no-pub` | PASS | **165/165**, termasuk provider mode publik dan akademik dan kasus error chat yang tidak memaparkan detail privat. |
| Gradle release tanpa signing | PASS sebagai uji guard | `verifyReleaseSigning` berhenti dengan pesan empat input hilang. Dry-run `packageRelease` memuat guard. |
| APK release dan apksigner release | BLOCKED | Keystore release belum dibuat. |
| APK debug, apksigner, dan zipalign | PASS | ID `com.fruitlens.fruitlens`, versionName 1.0.0, versionCode 1, minSdk 26, sertifikat Android Debug. `zipalign -c -P 16 4` keluar dengan status 0. Diperiksa terpisah dari release. |
| Startup APK debug | PASS | APK terpasang pada emulator QA x64 dengan mode read-only. Percobaan awal terhalang dialog System UI. Uji ulang menampilkan layar masuk BananaLens dengan tombol Google. Login belum dijalankan. [Bukti layar masuk](evidence/android-debug-startup.png) |
| Inspeksi paket Android debug | PASS | Tidak ada `.env`, file signing atau kecocokan nilai Gemini privat lokal. Dua model dan dataset resep ada. |
| Inspeksi AOT Android release | PASS | 35 file antara kompilasi untuk arm64-v8a, armeabi-v7a, x86_64 tidak memuat aset `.env` atau kecocokan nilai Gemini lokal. Pemeriksaan ini dilakukan tanpa menghasilkan APK release. [Ringkasan AOT](evidence/android-release-aot-summary.json) |
| Manifest gabungan release | PASS | Cleartext false. Empat izin gabungan yang ditargetkan tidak ada. |
| Android release runtime dan Firebase | BLOCKED | Memerlukan APK bertanda tangan release dan, untuk layanan daring, konfigurasi serta akun QA. |
| Windows resource | PASS | Kompilasi resource lokal menghasilkan metadata 1.0.0.1 dan fixture update 1.0.1.2. |
| Chat Gemini akademik | PASS | Satu request nyata dari probe privat mengembalikan jawaban untuk dua tips menyimpan pisang matang. Key hanya ada di environment proses anak. |
| Resep Gemini akademik | FAIL | Permintaan awal menghasilkan HTTP 404. Peninjauan persetujuan otomatis menolak retry yang meneruskan key lokal ke request eksternal. Owner memilih melewati retry. |

## Regresi Windows

[Run kandidat WO-002](https://github.com/TEGARWK/BananaLens/actions/runs/47819396009) · `3dee7eb` · **PASS** pada satu dispatch manual. SQLite FFI, ekspor TensorFlow Lite C 2.21.0, inferensi kedua model dari EXE probe, build release, keamanan paket, dan startup dari ZIP yang diekstrak lulus. Cavendish menghasilkan `ripe` pada confidence 99,78%, empat fixture historis dan foto non-pisang menghasilkan `uncertain`, JPEG rusak ditangani. Klik fisik dialog file dan uji akun Windows pada EXE WO-002 belum dijalankan.

[ZIP feasibility Windows kandidat](https://github.com/TEGARWK/BananaLens/actions/runs/47819396009/artifacts/16058404648) · SHA-256 ZIP internal `FE945000C68F0CF387437EC35CCF438428878E250AC43C107113810A0455647C`.

Salinan unduhan memiliki 60 berkas yang cocok dengan manifest. Pencarian pola kredensial dan pencarian persis key Gemini lokal lulus. EXE unduhan melaporkan FileVersion dan ProductVersion **1.0.0.1**, nama `BananaLens.exe`, dan vendor TEGARWK. Hash runtime TFLite sama dengan WO-001-R2. [Metadata EXE](evidence/windows-metadata-summary.json) · [Verifikasi ZIP](evidence/windows-zip-summary.json) · [Bukti inferensi](evidence/windows-native-inference.json)

## Bukti

SHA-256 APK debug lokal `DCF42F6E77865E02A6D28029B3AE1641ECDEE5052B2D19B76FD898E5BCD2FA4F`. APK tidak dipublikasikan. [Inspeksi APK debug](evidence/android-debug-summary.json) · [Manifest release](evidence/release-manifest-summary.json) · [Panduan verifikasi release](WO-002_OWNER_ACTIONS.md)
