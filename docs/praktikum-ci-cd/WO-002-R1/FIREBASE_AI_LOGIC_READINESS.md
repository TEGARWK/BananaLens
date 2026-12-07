# Firebase AI Logic — audit kesiapan WO-002A

## Keputusan

**Layak bersyarat untuk Android.** Gemini Developer API melalui Firebase AI Logic dapat memakai Spark dan model yang tersedia pada free tier. Firebase menyediakan proxy sehingga key Gemini disimpan di sisi layanan. Konfirmasi backend yang dipilih, model yang tersedia, kuota, dan konfigurasi project pada WO-002A. Membuka halaman AI Logic di console belum membuktikan backend atau App Check aktif. Agent Platform Gemini API dan fitur yang mensyaratkan billing berada di luar target ini. [Harga dan billing Firebase AI Logic](https://firebase.google.com/docs/ai-logic/pricing) · [Arsitektur Firebase AI Logic](https://firebase.google.com/docs/ai-logic)

**Windows tetap lokal.** Gunakan resep lokal dan chat demo berlabel. Metadata `firebase_ai` tidak mencantumkan Windows. Adanya dukungan Windows pada rilis baru App Check tidak menjadikan AI Logic tersedia pada Windows. [Platform firebase_ai](https://pub.dev/packages/firebase_ai) · [Platform firebase_app_check](https://pub.dev/packages/firebase_app_check)

## Kompatibilitas yang diperiksa

Baseline adalah Flutter **3.41.9**, Dart **3.11.5**, `firebase_core 3.15.2`, `firebase_auth 5.7.0` dan `cloud_firestore 5.6.12`. Tabel menggunakan metadata manifest Pub yang dibaca pada 7 Desember 2026. [Metadata firebase_ai](https://pub.dev/api/packages/firebase_ai) · [Metadata firebase_app_check](https://pub.dev/api/packages/firebase_app_check)

| Paket | Batas dari manifest | Hasil audit |
|---|---|---|
| `firebase_ai 5.2.0` | Dart ^3.12.0, Flutter ≥3.44.0, core ^5.1.0 | Tidak kompatibel dengan baseline terkunci. |
| `firebase_app_check 0.5.2` | Dart ^3.12.0, Flutter ≥3.44.0, core ^5.1.0 | Tidak kompatibel dengan baseline terkunci. |
| `firebase_ai 2.3.0` | Dart ≥3.2 <4.0, Flutter ≥3.16, core ^3.15.2, App Check ^0.3.2+10 | Kandidat Android berdasarkan constraint langsung. |
| `firebase_app_check 0.3.2+10` | Dart ≥3.2 <4.0, Flutter ≥3.3, core ^3.15.2 | Kandidat Android bersama AI 2.3.0. Metadata versi ini tidak mendeklarasikan Windows. |

Resolusi gabungan, build, fitur token, dan perilaku runtime versi kandidat masih perlu diuji. Dokumentasi API terbaru dapat memuat parameter yang belum ada pada versi kandidat. Uji terhadap API versi terpasang pada WO-002A. [Panduan App Check untuk AI Logic](https://firebase.google.com/docs/ai-logic/app-check)

## App Check untuk APK sideload GitHub

1. Konfirmasi persyaratan akses dan penautan project di Google Play Console sebelum memilih Play Integrity. Daftarkan aplikasi Android di App Check dengan **SHA-256 release yang sama dengan signer APK**. Status owner saat ini **Unregistered**.
2. Untuk distribusi eksklusif di luar Google Play, ikuti profil resmi: `PLAY_RECOGNIZED` dan `LICENSED` tidak diwajibkan, dengan minimum `Device integrity`. Validasi di perangkat Android fisik yang kompatibel dengan APK hasil sideload. Build debug dan emulator tidak cukup untuk membuktikan verdict rilis.
3. Uji token dan lihat metrik permintaan sebelum keputusan enforcement. Debug provider hanya untuk sesi pengembangan privat. Jangan sertakan token debug di paket maupun CI publik. Pada WO-002-R1, konfigurasi console dan enforcement tetap di bawah kendali owner. [Play Integrity untuk App Check](https://firebase.google.com/docs/app-check/android/play-integrity-provider) · [App Check Flutter](https://firebase.google.com/docs/app-check/flutter/default-providers)

## Batas migrasi yang disarankan untuk WO-002A

- Tambahkan adapter Android melalui kontrak `ChatService` dan `LiveRecipeGenerator` yang sudah ada. Pilih provider Android setelah Firebase dan App Check siap. Pertahankan konteks scan, validasi JSON resep, batas timeout, dan label asal respons.
- Ketika model, kuota, token, atau koneksi gagal, tampilkan status yang dapat dipahami dan gunakan resep lokal. Jika chat beralih ke demo, tandai respons sebagai demo. Riwayat dan pemindaian on-device tetap dapat digunakan.
- Pertahankan adapter Windows offline dan hindari jalur REST yang membawa key privat. Kriteria lanjut mencakup uji chat dan satu resep nyata pada Spark, perangkat sideload dengan verdict sesuai, dan fallback untuk 403, 404, 429, serta offline. [Error Firebase AI Logic](https://firebase.google.com/docs/ai-logic/error-codes)
