# WO-003 — GitHub Secrets dan kesiapan CI/CD BananaLens

**Final QC-003 PASS / APPROVED, 22/22 diterima.** Project Owner menyetujui integrasi branch `feature/secure-ci-cd`. Screenshot billing yang dilaporkan owner pada 8 Desember 2026 memperlihatkan **billed amount $0**, gross usage **$0,73** pada 7 Desember dan **kurang dari $0,01** pada 8 Desember. Data billing dapat terlambat. Feature Freeze **ACTIVE**. Final QC-002A tetap tercatat **PASS / APPROVED, 22/22** dan integrasinya berada di `da17de8`.

## Hasil implementasi

- Audit Git pra-merge lulus. Owner mengonfirmasi pencabutan key Gemini lama, rotasi kedua password, pembaruan konfigurasi lokal, dan backup keystore. Fingerprint signing lama tetap sama. [Audit keamanan](WO-003_SECURITY_REPORT.md)
- GitHub CLI tersedia dengan izin ADMIN. Keempat signing secrets terverifikasi berdasarkan nama dan satu probe cloud membuktikan kredensial menghasilkan signature dengan sertifikat release yang sama. [Hasil verifikasi](WO-003_TEST_RESULTS.md)
- Probe reusable memakai ID workflow Windows manual yang sudah terdaftar di default branch. Pada ref `feature/secure-ci-cd`, job Android saja yang berjalan. Tidak ada perubahan workflow di `main` untuk WO-003. Checkout, cache, dan upload tidak diperlukan oleh probe. [Run GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/48058832304)
- Gradle release memakai keystore owner atau konfigurasi lingkungan CI yang lengkap. Prasyarat Android dan Windows, packaging, versi, checksum dan strategi update ada di rancangan WO-004. [Rancangan pipeline](WO-004_PIPELINE_READINESS.md)
- Firebase Spark, konfigurasi client, package, versi, Flutter SDK dan fitur aplikasi mengikuti baseline yang disetujui. Probe memakai standard runner repo publik dan menghasilkan nol artefak. Saat pemeriksaan awal, repo memiliki tiga artefak aktif dengan total 103.600.327 byte. API billing akun tidak dapat diakses dengan scope saat ini. Tidak ada billing atau layanan berbayar baru. [GitHub Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions)

## Acceptance

| ID | Status | Bukti |
|---|---|---|
| P0-01 | PASS | Final QC-002A dan Feature Freeze tercatat. |
| P0-02 | PASS | Audit riwayat, staging, pola/token dan nama file privat sebelum merge. |
| P0-03 | PASS | Merge `da17de8` sinkron lokal/GitHub. |
| P0-04 | PASS | Branch `feature/secure-ci-cd` berasal dari merge yang disetujui. |
| P0-05 | PASS | Keystore, alias, kedua password, dan kedua fingerprint terverifikasi. |
| P0-06 | PASS | CLI autentikasi admin dan Actions aktif. |
| P0-07 | PASS | Empat nama secret terdaftar. |
| P0-08 | PASS | JAR ditandatangani dan kedua fingerprint cocok pada runner. |
| P0-09 | PASS | Audit Git, log, APK lokal, dan konfigurasi output job. Tidak ada artifact cloud. |
| P0-10 | PASS | Signing gagal tertutup, konfigurasi release Gradle tanpa fallback debug. |
| P0-11 | PASS | Rancangan Android pipeline terdokumentasi. |
| P0-12 | PASS | Rancangan Windows pipeline terdokumentasi. |
| P0-13 | PASS | Firebase config tervalidasi dari Git, managed proxy dan Play Integrity. |
| P0-14 | PASS | Signing certificate, application ID, dan versi dipertahankan. |
| P0-15 | PASS | Analyzer, 170 tes, dan signed build lokal lulus. |
| P0-16 | PASS | Runner standar repo publik, satu dispatch, nol artefak baru. |
| P0-17 | PASS | Tiga tindakan keamanan utama dikonfirmasi owner. |
| P1-01 | PASS | Parser YAML, kontrak workflow, dan syntax Bash. |
| P1-02 | PASS | Tanpa izin GITHUB_TOKEN pada job probe. |
| P1-03 | PASS | Cleanup terbukti pada sukses cloud dan gagal decode lokal. |
| P1-04 | PASS | Rencana `1.0.1+2` dan instalasi update terdokumentasi. |
| P1-05 | PASS dengan catatan | Riwayat run, visibilitas repo, kelayakan runner gratis, dan artefak diperiksa. Rincian billing akun belum tersedia. |

[Tindakan owner yang tersisa](WO-003_OWNER_ACTIONS.md)
