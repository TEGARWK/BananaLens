# WO-002 — Audit keamanan distribusi

## Konfigurasi dan secret

- Aplikasi tidak lagi memuat `.env` melalui Flutter assets. `flutter_dotenv` dihapus dari dependency. `.env.example` dan CLI `tool/generate_recipes.dart` tetap tersedia untuk tooling lokal.
- Mode publik memilih `FakeChatService` dengan label **DEMO OFFLINE** dan resep lokal. Mode akademik dibatasi pada Windows debug, flag akademik boolean, dan environment proses. Key tidak dibaca dari Dart define. Riwayat sesi akademik memakai key penyimpanan terpisah.
- Resep Gemini memakai header HTTPS `x-goog-api-key` dan menolak redirect. Kesalahan chat ditampilkan dengan pesan tetap. Resep mencatat status HTTP dan pesan fallback generik. CLI berhenti dengan kode HTTP tanpa mencetak isi error.
- Workflow Windows membuat build dari checkout yang menolak keberadaan `.env`. CMake tetap mengecualikan `.env` saat instalasi dan packaging memeriksa nama berkas serta pola kredensial.
- Konfigurasi Firebase client adalah identitas client. Audit pola pada history refs yang tersedia hanya menunjuk `android/app/google-services.json` dan `lib/firebase_options.dart`. Pencarian nilai Gemini lokal pada 39 commit yang dapat dijangkau tidak menemukan kecocokan. Pemeriksaan ini tidak mencakup paket di luar workspace atau refs yang tidak tersedia. [Firebase API keys](https://firebase.google.com/docs/projects/api-keys) · [Gemini API keys](https://ai.google.dev/gemini-api/docs/api-key)

### Temuan pada APK lama

`build/app/outputs/flutter-apk/app-release.apk` yang sudah ada sebelum WO-002 berisi nilai yang cocok persis dengan key Gemini lokal pada entri `assets/flutter_assets/.env`. SHA-256 APK lama adalah `AEFDD01DBD963511B203E3308164B75BD3446AF6D3C5D3AD3062D3BED0704C48`. File tersebut tidak boleh didistribusikan. Status pembagian sebelumnya belum diketahui. Owner perlu memeriksa riwayat distribusi dan merotasi atau mencabut key lama, terutama jika pernah dibagikan. File lama, history Git, dan key dibiarkan untuk ditangani owner. APK debug kandidat dan paket Windows kandidat diperiksa terpisah.

## Signing dan Git

Gradle membaca salah satu sumber lengkap, yaitu `android/key.properties` atau environment signing runner. CI berikutnya dapat mendekode `ANDROID_KEYSTORE_BASE64` ke file sementara lalu mengekspor `ANDROID_KEYSTORE_PATH`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_PASSWORD` dan `ANDROID_KEY_ALIAS`. WO-002 tidak membuat file keystore, password, atau GitHub Secret.

Simulasi `git check-ignore` lulus untuk `.env`, file environment lokal, `key.properties`, keystore, arsip sertifikat, dan nama khas service account. Template `key.properties.example` dan `.env.example` tetap dapat dilacak. APK debug lokal tidak berisi aset `.env`, material signing privat, atau kecocokan persis dengan key Gemini lokal. Hasil antara Android release untuk tiga ABI juga lulus pencarian aset `.env` dan kecocokan key lokal. APK release bertanda tangan menunggu keystore owner.

## Manifest dan risiko tersisa

Manifest gabungan release menetapkan `usesCleartextTraffic=false`. `RECORD_AUDIO`, `READ_EXTERNAL_STORAGE`, `WRITE_EXTERNAL_STORAGE`, dan `READ_PHONE_STATE` tidak ikut digabung. Kamera dan internet dipertahankan. Izin jaringan, messaging, biometrik, dan receiver yang dibawa library dipertahankan setelah audit. HTTP opsional FastAPI tetap tersedia hanya pada build debug.

Pemakaian key di client debug layak untuk sesi lokal yang terkendali. Kunci bisa diakses oleh pihak dengan akses ke proses atau mesin debug. Simpan build tersebut secara privat dan gunakan key Gemini terpisah dari Firebase. Pembatasan key Firebase, security rules Firestore, dan akses OAuth release masih harus dikonfirmasi oleh owner di console.
