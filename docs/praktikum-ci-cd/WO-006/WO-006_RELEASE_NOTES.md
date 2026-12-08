# BananaLens v1.0.0 — Initial Stable Release

BananaLens mengidentifikasi tingkat kematangan pisang menggunakan Computer Vision. Aplikasi menyediakan rekomendasi resep, riwayat pemindaian, dan asisten AI pada Android.

## Android

- Pindai pisang dari kamera atau galeri, klasifikasikan kematangan, dan tangani foto non-pisang.
- Masuk melalui Firebase Authentication dengan email dan password atau Google. Simpan riwayat pemindaian dan sinkronkan data akun melalui Cloud Firestore.
- Gunakan Gemini Chat dan Gemini Recipe melalui Firebase AI Logic. Saat layanan AI tidak tersedia, aplikasi memberikan status yang jelas dan menyediakan resep lokal.

## Windows x64

- Buka foto dari galeri, jalankan Computer Vision di perangkat, dan simpan riwayat pemindaian secara lokal.
- Gunakan akun lokal, resep lokal, dan chat demo berlabel. Fitur lokal bisa dipakai tanpa internet. Gemini live dan Firebase Authentication tersedia pada Android.

## Instal Android

1. Unduh `BananaLens-1.0.0-android.apk` dan verifikasi SHA-256 dengan file `.apk.sha256`.
2. Jika diminta, izinkan instalasi untuk sumber unduhan tersebut, lalu instal APK dan buka BananaLens.
3. Hubungkan perangkat ke internet untuk Firebase dan fitur AI.

## Jalankan Windows

1. Unduh `BananaLens-1.0.0-windows-x64.zip` dan verifikasi SHA-256 dengan file `.zip.sha256`.
2. Ekstrak seluruh isi ZIP. Jalankan `BananaLens.exe` dari folder ekstraksi bersama DLL dan folder `data`.
3. Jika Windows meminta runtime Visual C++, pasang redistributable x64 resmi Microsoft. [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist)

## Keterbatasan

- EXE Windows berstatus Authenticode `NotSigned`. Windows dapat menampilkan peringatan SmartScreen. Gunakan unduhan resmi dan cocokkan checksum.
- Gemini memerlukan internet, layanan Firebase, kuota model, dan perangkat yang memenuhi App Check. Project Owner dapat menonaktifkan akses AI setelah presentasi sesuai kebijakan praktikum.
- Pengujian fisik mencakup perangkat yang digunakan Project Owner.

## Build dan verifikasi

Versi `1.0.0`, build `1`, Flutter `3.41.9`. APK Android menggunakan sertifikat release. Windows tersedia sebagai ZIP portabel x64. Kedua aset berasal dari `4e58fc77801493ededaadc1068738ac232733a3d`. [GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642)

Owner Acceptance Test Android **15/15 PASS** dan Windows **10/10 PASS**. CI lulus **170/170 tes** dengan **0 masalah analyzer**. Gunakan file checksum SHA-256 yang menyertai setiap unduhan.
