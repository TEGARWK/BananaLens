# WO-002-R1 — Hasil verifikasi

| Pemeriksaan | Status | Bukti |
|---|---|---|
| Flutter / Dart | PASS | Baseline Flutter 3.41.9 dan Dart 3.11.5. |
| `flutter pub get --enforce-lockfile` | PASS | Lockfile tetap. |
| `flutter analyze --no-pub` | PASS | 0 isu. |
| `flutter test --no-pub` | PASS | 165/165. |
| Konfigurasi OAuth Android | PASS | Satu client Android cocok dengan package dan SHA-1 sertifikat publik. |
| Gradle Google Services release | PASS | `:app:processReleaseGoogleServices` menghasilkan resource OAuth web default. |
| SHA-256 Firebase Console | Konfirmasi owner | Console tidak diubah atau diinspeksi pada putaran ini. |
| Windows | PASS dari WO-002 | Implementasi Windows tidak berubah pada putaran ini. [Regresi Windows WO-002](https://github.com/TEGARWK/BananaLens/actions/runs/47819396009) |
| Firebase AI Logic | AUDIT | Kompatibilitas berdasarkan metadata. [Audit kesiapan](FIREBASE_AI_LOGIC_READINESS.md) |
| Build APK release | PASS | `flutter build apk --release --no-pub`, 144,2 detik. |
| Identitas, signature dan alignment | PASS | SHA-1 dan SHA-256 signer cocok dengan sertifikat owner. ID tetap, versionName 1.0.0 dan versionCode 1. APK v2 valid dan alignment 16 KiB lulus. |
| Inspeksi isi APK | PASS | 585 entri diperiksa. Tidak ada aset `.env`, file signing, atau kecocokan nilai Gemini privat yang dikenal. |
| Instalasi dan startup APK release | PASS | Emulator QA sebelumnya menolak update karena sertifikat paket lama berbeda. Emulator QA baru menerima APK, melaporkan cold launch dan menampilkan layar masuk. Data emulator lama tetap utuh. |
| Restart dan persistensi | PASS untuk preferensi onboarding | Setelah onboarding dilewati dan proses dihentikan, aplikasi kembali ke layar masuk saat dibuka ulang. Riwayat dan sesi login terpisah belum diuji. |
| Registrasi, login Firebase, Google Sign-In, dan Firestore | NOT RUN | Layar login dan tombol Google terlihat. Uji dengan akun berizin masih pending. |
| Kamera, galeri, klasifikasi, riwayat, resep lokal, chat demo | NOT RUN pada APK release | Alur memerlukan autentikasi. Cakupan automated tests dan hasil Windows tetap tercatat terpisah. |

[Bukti build](evidence/android-release-build.txt) · [Bukti pemeriksaan APK](evidence/release-apk-verification.json) · [Ringkasan emulator QA](evidence/signed-runtime-summary.json) · [Tangkapan layar release](evidence/signed-startup.png)
