# WO-002-R1 — Checklist Project Owner

## Signing lokal

Selesaikan file `android/key.properties` dari `android/key.properties.example` jika belum tersedia. Arahkan `storeFile` ke keystore yang sudah dibuat dan gunakan alias `bananalens-release`. Masukkan password hanya di editor lokal. Simpan keystore serta backup terenkripsi di luar repo.

## QA Android dengan akun yang diotorisasi

1. Pakai APK dari hasil verifikasi WO-002-R1 pada emulator atau profil QA bersih. Jika package lama memakai sertifikat debug, gunakan profil terpisah untuk menjaga instalasi dan datanya.
2. Coba registrasi dengan akun uji yang boleh dipakai pada project Firebase dan login kembali dengan email/password. Untuk Google Sign-In gunakan akun QA. Catat apakah proses kembali ke aplikasi dan sesi tetap ada setelah restart.
3. Pindai satu foto dari kamera dan satu dari galeri. Pakai pisang matang yang jelas dan satu objek non-pisang. Catat klasifikasi, confidence, penolakan non-pisang dan hasil riwayat setelah aplikasi dibuka ulang.
4. Buka resep lokal dan periksa label **DEMO OFFLINE** di chat. Jika Firestore diizinkan, uji sinkronisasi satu hasil QA melalui akun yang sama dan pastikan akun lain tidak dapat membaca data tersebut.
5. Bila gagal, catat langkah, versi Android, model perangkat, jenis login, dan pesan yang tampil. Jaga password dan token di luar tangkapan layar. [Google Sign-In Firebase](https://firebase.google.com/docs/auth/android/google-signin)

APK lama dari sebelum perbaikan WO-002 diketahui memuat key Gemini privat. Gunakan checksum yang tercantum pada hasil verifikasi putaran ini ketika memilih APK.
