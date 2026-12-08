# Audit keamanan WO-003

## Git dan penyimpanan lokal

Audit pra-merge mencakup 44 commit yang dapat dijangkau dari `main` dan `feature/firebase-ai-logic`, 737 blob teks, dan pemeriksaan nama file pada 129 blob biner. Pencocokan lokal mencakup nilai key Gemini lama, kedua password signing saat ini, nama file privat, private-key block, token GitHub, literal signing/debug, dan service account. Tidak ada temuan dalam cakupan tersebut. Konfigurasi Firebase client yang dikenali ada dalam pengecualian berbasis file dan nilai. Blob biner aplikasi diperiksa melalui audit artefak terpisah.

`.env`, `android/key.properties`, ekstensi keystore dan nama file Firebase service account diuji terhadap `.gitignore`. Tidak ada perubahan owner yang disertakan dari ZIP dan direktori untracked. Diff finalisasi QC dan diff WO-003 diperiksa sebelum staging/push.

## Signing dan GitHub

Owner mengonfirmasi pencabutan key Gemini lama, rotasi password keystore dan private key, pembaruan `key.properties`, serta backup keystore aman. Keystore JKS existing, alias `bananalens-release`, kedua password, dan sertifikat diverifikasi lokal. Repo `TEGARWK/BananaLens` publik, sesi `gh` aktif sebagai `TEGARWK` dengan izin ADMIN. Keempat secret didaftarkan via stdin `gh secret set` dari konfigurasi lokal yang owner isi. Encoding keystore berlangsung dalam memori.

Probe menggunakan `permissions: {}`, ref dan repo yang ditentukan, event manual, standard runner Ubuntu, dan timeout 5 menit. Tidak menggunakan checkout, cache, atau upload. Material sementara berada di direktori unik `RUNNER_TEMP` dengan `umask 077`. Trap membersihkannya saat exit dan pada sinyal yang ditangani shell. Tahap signing menerima password dari environment dan menekan detail diagnostik eksternal. [Hasil probe dan audit log](WO-003_TEST_RESULTS.md)
