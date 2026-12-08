# Audit keamanan WO-004

## Integrasi dan cakupan audit

Sebelum merge WO-003, audit menghitung 48 commit, 750 blob teks, dan 129 blob biner. Pemeriksaan mencakup nama file privat, pola kredensial, keystore existing, Base64 keystore, kedua password signing saat ini, serta key Gemini lama. Konfigurasi Firebase client sah diberi pengecualian sempit pada file yang diketahui. Tidak ada temuan dalam cakupan pemeriksaan. Staging WO-004 diperiksa ulang sebelum push. `.env`, `android/key.properties`, dan file keystore tetap diabaikan Git.

## Ref, izin, dan signing

- Distribution memakai `workflow_dispatch` yang mensyaratkan repo `TEGARWK/BananaLens` dan ref `main` atau `feature/automated-ci-cd`. Quality checks untuk PR, push, dan pemanggilan distribusi berjalan tanpa signing secret. Kedua platform menunggu hasil quality. Workflow tidak memakai `pull_request_target` atau `contents: write`.
- Checkout memakai `contents: read` dan `persist-credentials: false`. Empat secret signing yang sudah ada diteruskan melalui environment satu step Android. Windows, quality checks, dan tahap upload tidak menerima keempat secret tersebut.
- Script Android menolak input kosong dan Base64 invalid sebelum build, memakai `umask 077`, serta menaruh keystore di direktori unik dalam `RUNNER_TEMP`. Gradle memakai konfigurasi release fail-closed. Trap menangani sukses, gagal, dan sinyal yang dapat ditangani. Uji negatif lokal membuktikan kode keluar gagal dan direktori kosong setelah decode invalid.
- Upload memakai daftar path eksplisit dan `if-no-files-found: error`. Direktori signing tidak menjadi path upload atau cache. Pemeriksaan isi arsip menolak file privat, pola kredensial, dan key Google yang berada di luar konfigurasi client yang diizinkan. APK juga diperiksa terhadap material signing yang tersedia selama step tersebut.

## Bukti run

Log cloud menyatakan temporary signing files dihapus sebelum upload Android. Audit log membandingkan kedua password signing, Base64 keystore dan key Gemini lama secara in-memory. Hasil **PASS**. [Run GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) · [Ringkasan audit](evidence/checks-48063771642.json)

Audit arsip setelah download mencocokkan nilai key Gemini lama, file keystore existing, kedua password dan pola kredensial. Hasil **PASS** pada 586 entri APK dan 60 entri ZIP. Tidak ada file signing, `.env` privat, atau service account dalam kedua kontainer. [Manifest dan bukti checksum](WO-004_ARTIFACT_MANIFEST.md)
