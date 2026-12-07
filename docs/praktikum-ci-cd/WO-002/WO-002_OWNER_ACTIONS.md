# WO-002 — Tindakan Project Owner

## Tangani APK lama

Jangan bagikan APK lama `build/app/outputs/flutter-apk/app-release.apk` dengan SHA-256 `AEFDD01DBD963511B203E3308164B75BD3446AF6D3C5D3AD3062D3BED0704C48`. APK itu memuat key Gemini privat. Periksa apakah salinannya pernah dibagikan dan rotasi atau cabut key lama di Google AI Studio. Simpan file lama secara privat sampai verifikasi selesai.

## Buat dan simpan keystore

Jalankan dari PowerShell lokal. Tentukan password di prompt interaktif `keytool`. Simpan password di password manager dan cadangkan keystore secara terenkripsi di lokasi terpisah. Gunakan alias dan keystore yang sama pada setiap update.

```powershell
$keyDir = Join-Path $env:LOCALAPPDATA 'BananaLens-signing'
New-Item -ItemType Directory -Force -Path $keyDir | Out-Null
$keyStore = Join-Path $keyDir 'bananalens-release.jks'
if (Test-Path -LiteralPath $keyStore) { throw 'Keystore sudah ada. Gunakan dan cadangkan file itu.' }
$keytool = 'C:/Program Files/Android/Android Studio/jbr/bin/keytool.exe'
& $keytool -genkeypair -v -storetype JKS -keystore $keyStore -alias bananalens-release -keyalg RSA -keysize 3072 -validity 10000
if ($LASTEXITCODE -ne 0) { throw 'Pembuatan keystore gagal.' }
& $keytool -list -v -keystore $keyStore -alias bananalens-release
```

Catat SHA-1 dan SHA-256 sertifikat dari perintah `-list`. Password dan isi keystore tetap di bawah kendali owner. [Flutter Android signing](https://docs.flutter.dev/deployment/android#sign-the-app)

## Konfigurasikan signing lokal

Jalankan dari root repo. Isi `storeFile` dengan path absolut berformat slash maju, `keyAlias` dengan `bananalens-release`, dan masukkan password secara lokal pada editor. File ini diabaikan Git. Simpan keystore di luar folder repo.

```powershell
if (-not (Test-Path -LiteralPath 'android/key.properties')) {
    Copy-Item -LiteralPath 'android/key.properties.example' -Destination 'android/key.properties'
}
notepad.exe android/key.properties
```

## Firebase release

1. Buka Firebase Console, pilih project BananaLens, lalu **Project settings → Your apps → Android** dengan ID `com.fruitlens.fruitlens`.
2. Tambahkan SHA-1 dan SHA-256 sertifikat release. Jika konfigurasi OAuth Android baru sudah tersedia, unduh ulang `google-services.json`, pastikan package name cocok, lalu tinjau perubahan konfigurasi client.
3. Di Firebase Authentication, cek provider email/password dan Google. Di Google Cloud, batasi key client Firebase ke API Firebase yang dipakai. Tinjau Firestore rules terhadap akses per pengguna sebelum menguji sinkronisasi lewat akun QA. [Panduan Google Sign-In Firebase](https://firebase.google.com/docs/auth/android/google-signin) · [Aturan API key Firebase](https://firebase.google.com/docs/projects/api-keys)

## Verifikasi APK release pada profil QA

```powershell
flutter build apk --release
if ($LASTEXITCODE -ne 0) { throw 'Build release gagal.' }
$apk = 'build/app/outputs/flutter-apk/app-release.apk'
$tools = Join-Path $env:LOCALAPPDATA 'Android/Sdk/build-tools/36.1.0'
& "$tools/apksigner.bat" verify --print-certs $apk
& "$tools/zipalign.exe" -c -P 16 4 $apk
& "$tools/aapt.exe" dump badging $apk | Select-String "^package:"
Get-FileHash -Algorithm SHA256 -LiteralPath $apk
```

Cocokkan fingerprint dengan sertifikat owner dan verifikasi ID `com.fruitlens.fruitlens`, versionName `1.0.0`, dan versionCode `1`. Pada emulator atau profil QA bersih, uji startup, email/password, Google Sign-In, Firestore, kamera, galeri, pisang dan non-pisang, resep lokal, chat demo, dan riwayat setelah restart. Instalasi debug lama dengan package yang sama bisa berbenturan karena sertifikat berbeda. Gunakan profil QA bersih agar data owner tetap tersedia.
