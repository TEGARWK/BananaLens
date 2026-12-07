# WO-002-R1 — Verifikasi release signing

## Identitas keystore dan Firebase Android

Keystore owner `bananalens-release.jks` ditemukan di luar repo. `keytool` membaca sertifikat publik untuk alias `bananalens-release`. Pemeriksaan awal membaca informasi publik tanpa password dan tidak memverifikasi integritas keystore. Verifikasi integritas dan kepemilikan private key membutuhkan build dan pemeriksaan signer APK.

- SHA-1 sertifikat `23:0D:E9:F0:94:06:61:78:98:25:35:BD:31:C4:8D:4A:6D:40:E5:12`
- SHA-256 sertifikat `ED:09:BC:61:D7:DA:F2:AB:D8:E9:86:2E:91:27:37:D9:9D:AE:01:30:67:65:F0:B3:FD:23:AF:ED:C3:9B:C6:FD`

Konfigurasi Firebase terlampir memakai project `fruitlens-447e4`, Android application ID `com.fruitlens.fruitlens` dan Firebase app ID yang sama dengan versi sebelumnya. Perubahan file menambah satu OAuth client Android. SHA-1 pada entri ini cocok dengan sertifikat di keystore. Key konfigurasi Firebase client tetap sama. Penambahan SHA-256 ke console berdasarkan konfirmasi owner, karena JSON OAuth Android hanya memuat SHA-1.

`android/key.properties` dan ekstensi keystore diabaikan Git. `flutter build apk --release --no-pub` memakai konfigurasi signing owner dan berhasil dalam 144,2 detik.

## APK release

- `apksigner verify --verbose --print-certs` lulus. Ada satu signer dengan APK Signature Scheme v2. SHA-1 dan SHA-256 signer cocok dengan sertifikat yang ditampilkan di atas. Signer Android Debug tidak ditemukan.
- `zipalign -c -P 16 4` lulus. `aapt dump badging` mengonfirmasi `com.fruitlens.fruitlens`, versionName `1.0.0`, dan versionCode `1`.
- SHA-256 APK `B2ED2F32D4A3AFED065DA897B3C7F3CC7CF98A10581BE5C0F5F5F205B6D4509C`. Ukuran 133.194.696 byte.
- Pemeriksaan 585 entri APK tidak menemukan file `.env`, properti atau berkas signing, pola kredensial privat, maupun kecocokan key Gemini lokal. Nilai Firebase client yang dikenali tetap merupakan bagian konfigurasi aplikasi Android.

[Bukti pemeriksaan APK](evidence/release-apk-verification.json) · [Panduan Android signing](https://docs.flutter.dev/deployment/android#sign-the-app) · [Google Sign-In Firebase](https://firebase.google.com/docs/auth/android/google-signin)
