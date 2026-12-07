# WO-002A — Firebase AI Logic dan Google Sign-In Android

**Status PARTIALLY COMPLETED.** P0 **15/18 PASS**, P1 **3/4 PASS**. Integrasi kode, APK Android release, dan regresi Windows lulus pemeriksaan yang dijalankan. Verifikasi App Check, Chat dan Recipe live, serta Google Sign-In di APK release masih terbuka.

## Baseline Final QC-002

Project Owner menyetujui Final QC-002 **PASS WITH NOTES**. OAT Android terbaru **13 PASS, 1 FAIL, 0 NOT RUN**. Satu kegagalan adalah Google Sign-In. Penyimpanan dan pembukaan ulang riwayat scan dinyatakan **PASS** oleh owner. Hasil ini menggantikan status riwayat NOT RUN pada work order awal. Android baseline memakai ID `com.fruitlens.fruitlens`, versi `1.0.0+1`, dan sertifikat release owner. Windows OAT sebelumnya 12/12 PASS.

WO-002 dan bukti R1 masuk `main` di merge commit `df2ba0a` setelah pencocokan SHA-256 konfigurasi Firebase dengan bukti APK, pemeriksaan diff, dan audit file privat. Perubahan WO-002A berada di branch `feature/firebase-ai-logic`.

## Implementasi

| Perubahan | Hasil |
|---|---|
| Dependency | `firebase_ai 2.3.0` dan `firebase_app_check 0.3.2+10` dipin. Flutter 3.41.9, Dart 3.11.5, Firebase Core 3.15.2, Firebase Auth 5.7.0 dan Firestore 5.6.12 dipertahankan. Dependency `google_generative_ai` dilepas dari aplikasi. |
| Android AI | `FirebaseAiTransport.generate` meminta token App Check dan memakai Gemini Developer API melalui SDK Firebase. Model `gemini-3.5-flash-lite` mendukung teks dan structured output. Plan Spark dan free tier sesuai keputusan owner, dengan kuota aktual mengikuti konfigurasi project. |
| Chat | Riverpod memilih adapter Gemini Android ketika Firebase dan App Check aktif. Konteks scan dan instruksi pangan dipertahankan. Kesalahan jaringan, timeout, kuota, dan attestation menghasilkan pesan tetap tanpa detail privat. |
| Resep | Permintaan memakai schema JSON SDK lalu memvalidasi buah, tingkat kematangan, kategori yang dapat diperiksa, dan struktur resep. Hasil gagal kembali ke resep lokal. Pisang busuk dihentikan sebelum permintaan. HTTP 404 dari resep pada WO-002 pernah teramati. Pemicu persisnya belum terisolasi. Jalur REST langsung dan konfigurasi daftar fallback model lama sudah digantikan. |
| Windows | Guard platform menghindari SDK AI/App Check pada Windows. Akun lokal, NoOp cloud, SQLite, TFLite/SVM, resep lokal dan chat demo dipertahankan. |
| Riwayat | Tidak ada perubahan implementasi scan, SQLite, maupun riwayat. Hasil owner PASS dan diuji kembali sebagai regresi. |

App Check memakai **Play Integrity**. Status registrasi terakhir yang tersedia dari owner sebelum WO-002A adalah **Unregistered**. Status token dan enforcement aktual pada project perlu diverifikasi oleh owner. Dokumentasi Firebase menyatakan enforcement AI Logic otomatis dimulai 2 November 2026. APK yang dipasang di luar Play memerlukan pengaturan verdict yang sesuai. [Model Firebase](https://firebase.google.com/docs/ai-logic/models?api=dev) · [Firebase AI Logic pada Spark](https://firebase.google.com/docs/ai-logic/pricing) · [Enforcement App Check](https://firebase.google.com/docs/ai-logic/app-check) · [Play Integrity sideload](https://firebase.google.com/docs/app-check/android/play-integrity-provider)

## Diagnosis Google Sign-In

Resource `default_web_client_id` ditemukan di APK WO-002-R1 dan APK kandidat. Konfigurasi Google Services memuat client web dan client Android dengan package dan SHA-1 yang cocok dengan signer owner. Plugin Android 7.2.11 menggunakan Credential Manager. Aplikasi kini bisa menampilkan kode aman untuk kesalahan konfigurasi client/provider. Pada emulator QA tanpa akun Google, percobaan menampilkan pesan gagal umum sebelum pemilih akun muncul. Status provider dan OAuth consent di console serta penyebab kegagalan perangkat owner masih terbuka. [Diagnosis google_sign_in_android](https://pub.dev/packages/google_sign_in_android) · [Bukti emulator](evidence/android-qa.json)

## Artefak dan keamanan

- Android `D:/project/FruitLens/build/app/outputs/flutter-apk/app-release.apk`, dibangun dari kode kandidat `e211351`. SHA-256 `1F7C92A09973389443ECFECE0487F13D1CE0287D36850A2CFBE4EFDB650CA646`. Signature v2, sertifikat owner dan alignment 16 KiB terverifikasi. Pemindaian 586 entri APK lulus, termasuk pemeriksaan terhadap nilai key Gemini lama. [Bukti APK](evidence/release-apk-verification.json)
- Windows PASS dalam satu run feasibility yang diizinkan pada `e211351`. Build release, startup, SQLite FFI dan inferensi TFLite lulus. ZIP `D:/project/FruitLens/.dart_tool/wo002a/windows-artifact/BananaLens-Windows-x64-feasibility.zip` berisi 60 file yang cocok dengan manifest. SHA-256 `B889D5F4EC2C699F8393D1DD118B6C5F64E3B55403534686394D5F421AF1D228`. [GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/47843952632) · [Bukti ZIP](evidence/windows-bundle-verification.json)
- Audit APK dan ZIP tidak menemukan key Gemini lama, file `.env`, material signing privat atau pola kredensial yang diperiksa. APK dibangun dengan Play Integrity dan tanpa konfigurasi token debug App Check.
- Plan target Spark. Pekerjaan ini tidak mengaktifkan billing atau melakukan perubahan console. Konfirmasi keamanan manual tercantum di checklist owner.

[Hasil pengujian dan kriteria acceptance](WO-002A_TEST_RESULTS.md) · [Tindakan owner](WO-002A_OWNER_ACTIONS.md) · [Bukti presentasi](WO-002A_PRESENTATION_EVIDENCE.md) · [Panduan menonaktifkan AI](FIREBASE_AI_DISABLE_GUIDE.md)
