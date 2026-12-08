# WO-002A — Tindakan Project Owner

Checklist berikut merekam langkah QA sebelum penutupan. Final QC-002A disetujui berdasarkan pengujian Project Owner. [Hasil akhir](WO-002A_TEST_RESULTS.md)

## Firebase AI Logic dan App Check

1. Buka Firebase Console project `fruitlens-447e4`. Di Firebase AI Logic, periksa apakah setup Gemini Developer API selesai dan project tetap Spark. Gunakan model teks `gemini-3.5-flash-lite` yang didukung free tier. Cek kuota aktif project sebelum demo. [Harga Firebase AI Logic](https://firebase.google.com/docs/ai-logic/pricing) · [Model yang didukung](https://firebase.google.com/docs/ai-logic/models?api=dev)
2. Untuk Android `com.fruitlens.fruitlens`, periksa penautan project dengan Play Integrity dan daftarkan App Check memakai SHA-256 sertifikat release yang tercatat di WO-002-R1. Untuk distribusi eksklusif melalui sideload, ikuti profil resmi dengan `PLAY_RECOGNIZED` dan `LICENSED` tidak diwajibkan serta minimum `Device integrity`. Periksa status enforcement AI Logic yang berlaku dan metrik token tanpa melonggarkannya. [App Check Play Integrity](https://firebase.google.com/docs/app-check/android/play-integrity-provider) · [Enforcement AI Logic](https://firebase.google.com/docs/ai-logic/app-check)
3. Pada perangkat Android fisik yang kompatibel, instal APK kandidat terverifikasi dan login dengan akun QA. Buka Chat dan kirim “Bagaimana menyimpan pisang matang?” Lalu scan pisang matang dan buka rekomendasi resep. Simpan respons dan tangkapan layar setelah menyembunyikan identitas pengguna dan semua token. Uji ulang dengan internet mati untuk memastikan chat memberi status yang jelas dan resep lokal bisa dibuka.

## Google Sign-In dan regresi

1. Cek provider **Google** di Firebase Authentication dan status OAuth consent untuk akun QA. Gunakan APK kandidat dengan sertifikat owner, lalu coba Google Sign-In. Bila gagal, catat tahap kegagalan, kode yang tampil dan apakah pemilih akun sempat muncul. Tahan publikasi sampai login nyata lulus. [Google Sign-In Android](https://firebase.google.com/docs/auth/android/google-signin) · [Diagnosis plugin Flutter Android](https://pub.dev/packages/google_sign_in_android)
2. Dengan akun QA, uji login email/password, pindai pisang dari kamera dan galeri, lalu pastikan riwayat dan foto masih terbuka setelah restart. Final QC-002 mencatat riwayat **PASS**. Konfirmasi sinkronisasi Firestore melalui akun QA jika termasuk pengujian yang diizinkan.
3. Konfirmasi pencabutan key Gemini privat lama, penggantian password keystore yang pernah terlihat, dan backup keystore yang aman. Pertahankan private key dan sertifikat signing yang sama. Jangan mengirim nilai password atau token.
