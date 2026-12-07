# WO-002 — Android Signing, Versioning & Security

**Baseline integrasi** `8676615` · **Kandidat teruji** `3dee7eb` · **Branch** `feature/ci-cd-signing-security`

**Status PARTIALLY COMPLETED** · 15/18 P0 dan 2/6 P1 lulus. Keystore owner, APK release bertanda tangan, dan uji Android release masih terblokir. Windows lulus satu dispatch. Resep Gemini akademik mendapat HTTP 404.

## Integrasi Git dan identitas

PR #2 mengintegrasikan branch Windows `2d06517` ke `main` dari `9e0c79a`. Run Windows yang disetujui membangun `c9e8a5a`, leluhur branch. Hanya ada satu konflik add/add pada workflow. Isi workflow dipilih dari branch terverifikasi, dan tree merge cocok persis dengan tree branch Windows. Pre-merge strict lockfile, audit diff, dan enam tes Windows lulus. Branch WO-002 dibuat dari commit merge. Owner melaporkan OAT Windows 12/12 PASS pada Final QC-001. [PR #2](https://github.com/TEGARWK/BananaLens/pull/2) · [Build Windows QC-001](https://github.com/TEGARWK/BananaLens/actions/runs/47813615167)

| Platform | Nama dan versi awal | Kontrak update WO-007 |
|---|---|---|
| Flutter | `1.0.0+1` · Flutter 3.41.9, Dart 3.11.5 | `1.0.1+2` |
| Android | `com.fruitlens.fruitlens`, versionName `1.0.0`, versionCode `1`, minSdk 26 | versionName `1.0.1`, versionCode `2`, sertifikat release sama |
| Windows | `BananaLens.exe`, ProductName BananaLens, CompanyName TEGARWK, FileVersion dan ProductVersion `1.0.0.1` | `1.0.1.2`, identitas dan path data stabil |

Resource Windows memakai empat komponen versi Flutter. Uji resource mencakup format awal dan update tanpa mengubah `pubspec.yaml`. Data Windows tetap berada di application support per pengguna, di Roaming AppData `TEGARWK\BananaLens`. APK debug lama dapat gagal ditimpa oleh APK release dengan package sama karena sertifikat berbeda.

## Android dan mode aplikasi

`android/app/build.gradle.kts` memakai signing release eksplisit dari properti lokal atau environment CI. Task verifikasi wajib pada task packaging release. Gradle menolak input kosong atau alias Android Debug, dan APK debug tetap dapat dibangun. Owner mengonfirmasi keystore release belum dibuat.

Mode distribusi memakai model on-device, riwayat, resep lokal, dan chat **DEMO OFFLINE**. Android tetap memuat Firebase client. Windows memakai akun lokal dan fallback cloud. `GOOGLE_WEB_CLIENT_ID` opsional dapat dipasok sebagai konfigurasi publik, dengan nilai default dari konfigurasi plugin saat tersedia. File Android Firebase memiliki satu client yang cocok dengan application ID, satu OAuth client web, dan belum memiliki entry OAuth Android. Fingerprint release, email/password, Google Sign-In, serta Firestore release menunggu owner dan keystore.

Pemeriksaan lokal menemukan key Gemini privat di APK release yang dibuat sebelum WO-002. Paket lama harus ditahan dari distribusi. Owner perlu memeriksa apakah paket pernah dibagikan dan merotasi atau mencabut key. Nilainya tidak ditemukan pada APK debug kandidat atau dalam 39 commit yang diperiksa. [Lokasi dan hash APK lama](WO-002_SECURITY_REPORT.md#temuan-pada-apk-lama)

## Sesi presentasi akademik lokal

Pada mesin Windows dengan Visual Studio C++ dan toolchain Flutter, siapkan runtime sebelumnya atau gunakan skrip repositori. Bangun debug dengan flag boolean. Jalankan EXE privat melalui PowerShell 7.4+ dan masukkan key hanya saat prompt. Jika prompt kosong, mode tetap demo. Gunakan foto pisang matang dari bahan QA dan buka Resep setelah scan untuk menguji permintaan resep.

```powershell
./tool/fetch_windows_tflite.ps1
flutter build windows --debug --dart-define=BANANALENS_ACADEMIC=true
if ($LASTEXITCODE -ne 0) { throw 'Build Windows debug gagal.' }
$inputKey = Read-Host 'Gemini API key untuk sesi ini' -AsSecureString
$buffer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($inputKey)
try {
    $processKey = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($buffer)
    Start-Process -FilePath 'build/windows/x64/runner/Debug/BananaLens.exe' `
        -Environment @{ GEMINI_API_KEY = $processKey }
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($buffer)
    Remove-Variable processKey -ErrorAction SilentlyContinue
    $inputKey.Dispose()
}
```

Status chat **GEMINI AI · MODE AKADEMIK** menunjukkan provider live aktif. Resep tetap menampilkan asal hasil aktual apabila layanan memakai fallback lokal. Simpan sesi dan EXE debug secara privat. [Strategi keamanan](WO-002_SECURITY_REPORT.md)

## Matriks penerimaan

| Prioritas | Kriteria | Status |
|---|---|---|
| P0 | Branch Windows terintegrasi aman | PASS |
| P0 | Main memiliki baseline Android dan Windows | PASS |
| P0 | Branch implementasi tersedia | PASS |
| P0 | Konfigurasi signing release tersedia | PASS |
| P0 | Keystore release dikelola owner | BLOCKED |
| P0 | APK ditandatangani sertifikat release | BLOCKED |
| P0 | Application ID sama | PASS |
| P0 | Versioning tetap 1.0.0+1 | PASS |
| P0 | Gemini privat dikecualikan dari paket publik | PASS pada mekanisme distribusi dan paket yang diuji |
| P0 | Mode publik tersedia | PASS |
| P0 | Dataset resep lokal tersedia | PASS |
| P0 | Chat demo berlabel | PASS |
| P0 | File secret dan signing terlindungi Git | PASS |
| P0 | Resolusi dependency | PASS |
| P0 | Analyzer 0 isu | PASS |
| P0 | Automated tests | PASS |
| P0 | Regresi runtime Android release | BLOCKED |
| P0 | Regresi Windows utama | PASS · build EXE, SQLite FFI, inferensi, startup dari ZIP dan packaging. Verifikasi interaksi tambahan oleh owner tetap terpisah. |
| P1 | Fingerprint Firebase release | BLOCKED · panduan tersedia |
| P1 | Firebase Auth release | NOT RUN |
| P1 | Google Sign-In release | NOT RUN |
| P1 | Permission dan cleartext | PASS |
| P1 | Demonstrasi Gemini aman | PARTIAL · chat live PASS, permintaan resep HTTP 404 |
| P1 | Bukti praktikum | PASS |

[Hasil verifikasi](WO-002_TEST_RESULTS.md) · [Tindakan owner](WO-002_OWNER_ACTIONS.md)
