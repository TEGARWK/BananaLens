# CI/CD, signing, dan distribusi

| Workflow aktual | Trigger, runner, dan hasil |
|---|---|
| [quality.yml](../../../.github/workflows/quality.yml) | Push atau PR menuju `main`, juga reusable `workflow_call`. Ubuntu 24.04, Flutter 3.41.9, locked pub get, analyze, test dan summary. Concurrency membatalkan quality otomatis lama. |
| [wo001-windows-feasibility.yml](../../../.github/workflows/wo001-windows-feasibility.yml) | `BananaLens distribution`, manual `workflow_dispatch`. Ref tepercaya persis `main`, `feature/automated-ci-cd`, dan `feature/update-v1.0.1` di `TEGARWK/BananaLens`. Input platform memilih target dan job build menunggu quality. |
| [wo003-android-signing-smoke.yml](../../../.github/workflows/wo003-android-signing-smoke.yml) | Probe penandatanganan JAR disposable dari jalur dispatch WO-003 pada ref khusus `feature/secure-ci-cd`. Dipertahankan sebagai bukti historis. |

```mermaid
flowchart LR
  P[Push / PR ke main] --> Q[CI otomatis: lockfile analyze test]
  D[Dispatch manual pada ref tepercaya] --> Q
  Q -->|Distribusi dan quality lulus| A[Ubuntu Android signing dan APK]
  Q -->|Distribusi dan quality lulus| W[Windows native build dan ZIP]
  A --> H[Inspeksi + checksum + upload]
  W --> H
  H --> V[Unduh ulang + QA owner]
  V --> R[Tag + draft + publish manual via GH CLI]
  R --> U[Unduhan publik terverifikasi]
```

**CI** memeriksa perubahan. **Continuous Delivery** menghasilkan kandidat yang diverifikasi. Rilis publik membutuhkan persetujuan owner, tag, pemeriksaan digest draft, dan publikasi manual.

Android memakai Ubuntu 24.04 dan Java 17. Job membangun APK release, memeriksa `apksigner`, package, version code, alignment 16 KiB dan arsip. Windows memakai `windows-2025-vs2026`, memeriksa SQLite FFI, DLL TFLite dan fixture inferensi sebelum build release. ZIP memuat EXE, DLL, folder data, runtime dan manifest. Startup diuji dari folder ekstraksi. Keduanya menghasilkan file SHA-256 dan artefak Actions dengan retensi tiga hari. Guard dan status job mencegah upload hasil gagal. [Verifier Android](../../../tool/ci/verify_android_apk.py) · [Packaging Windows](../../../tool/package_windows_feasibility.ps1)

## Android signing

Keystore menyimpan private key dan sertifikat. Alias menunjuk entri penandatangan. Fingerprint sertifikat digunakan untuk membandingkan identitas signer dua APK. Untuk update in-place, package dan sertifikat harus kompatibel, dan version code kandidat harus lebih besar. SHA-256 file memeriksa byte unduhan terhadap paket resmi.

Untuk demonstrasi konsep saja, contoh berikut meminta password secara interaktif. Praktikum BananaLens memakai keystore owner yang sudah ada.

```text
keytool -genkeypair -keystore PATH_DI_LUAR_REPO -storetype JKS -alias ALIAS_CONTOH -keyalg RSA -keysize 2048 -validity 10000
```

Template `android/key.properties.example` mendokumentasikan `storeFile`, `storePassword`, `keyAlias`, dan `keyPassword`. Konfigurasi riil lokal serta keystore diabaikan Git. CI hanya meneruskan secret ke tahap signing Android.

| Nama secret | Fungsi |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | Menyediakan byte keystore dalam enkode Base64 |
| `ANDROID_KEYSTORE_PASSWORD` | Membuka kontainer keystore |
| `ANDROID_KEY_ALIAS` | Memilih key di keystore |
| `ANDROID_KEY_PASSWORD` | Membuka private key dari entri yang dipilih |

Script membuat lokasi temporer terbatas di `RUNNER_TEMP`, menolak input kosong atau invalid, build release gagal bila konfigurasi signing tidak sah, dan cleanup dipasang sebagai trap. Hasil upload dibatasi pada aset yang diverifikasi. Quality dan Windows tidak mendapat secret signing. [Gradle signing](../../../android/app/build.gradle.kts) · [Script release](../../../tool/ci/build_android_release.sh) · [Audit WO-007](../WO-007/WO-007_FINAL_SECURITY_REPORT.md)

Bukti yang dapat dipakai tanpa menjalankan job lagi. [Build v1.0.0](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) · [Build v1.0.1](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) · [Quality main pascamerge](https://github.com/TEGARWK/BananaLens/actions/runs/48278893545) · [Probe signing](https://github.com/TEGARWK/BananaLens/actions/runs/48058832304)
