# Hasil verifikasi WO-003

| Pemeriksaan | Hasil |
|---|---|
| Keystore lokal | PASS. JKS dan alias `bananalens-release` tersedia. Password keystore membuka store dan password private key berhasil membuka entri signing. |
| Fingerprint SHA-1 | `230DE9F094066178982535BD31C48D4A6D40E512` |
| Fingerprint SHA-256 | `ED09BC61D7DAF2ABD8E9862E912737D99DAE01306765F0B3FD23AFEDC39BC6FD` |
| APK signing release lokal | PASS. `flutter build apk --release --no-pub`, `apksigner`, alignment, package `com.fruitlens.fruitlens`, versi `1.0.0+1`, dan pemindaian 586 entri lulus. SHA-256 APK `1F7C92A09973389443ECFECE0487F13D1CE0287D36850A2CFBE4EFDB650CA646`. |
| Lockfile dan analyzer | PASS. `flutter pub get --enforce-lockfile` berhasil, `flutter analyze --no-pub` 0 masalah. |
| Tes otomatis | PASS. `flutter test --no-pub --reporter expanded --concurrency=2` 170/170. |
| Syntax dan kontrak workflow | PASS. Parser YAML Dart memvalidasi dua workflow, trigger, mapping nama secret, izin dan guard branch. `bash -n` lulus untuk script probe. |
| Fail-closed dan cleanup | PASS. Input kosong berhenti sebelum decode. Base64 invalid gagal dan direktori probe kosong setelah exit. Probe cloud lulus dan melaporkan penghapusan file sementara. |
| Firebase dan Windows | Konfigurasi Firebase cocok dengan package dan memuat OAuth web client. Source aplikasi dan konfigurasi build sama dengan baseline QC-002A. Tes layanan Windows lulus pada suite lokal. Build Windows native terakhir lulus pada WO-002A. |

## Smoke test GitHub-hosted

Satu dispatch pada commit `379cefa` selesai **SUCCESS** di `ubuntu-24.04`. Job Android menandatangani JAR uji dan memverifikasi signature serta dua fingerprint. Job Windows dilewati. GitHub melaporkan **0 artefak** untuk run. [Run 48058832304](https://github.com/TEGARWK/BananaLens/actions/runs/48058832304)

Audit log cloud, resolusi dependency, analyzer, tes, dan build APK lulus pencocokan nilai key Gemini lama, kedua password signing saat ini, dan Base64 keystore. Hanya status audit yang dikeluarkan.

| Repository Actions secret | Status |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | Ada · 8 Des 2026, 19:20 WIB |
| `ANDROID_KEYSTORE_PASSWORD` | Ada · 8 Des 2026, 19:20 WIB |
| `ANDROID_KEY_ALIAS` | Ada · 8 Des 2026, 19:20 WIB |
| `ANDROID_KEY_PASSWORD` | Ada · 8 Des 2026, 19:20 WIB |

Metadata nama dikonfirmasi melalui `gh secret list`. Keberhasilan penggunaan nilainya dibuktikan oleh probe signing GitHub-hosted.
