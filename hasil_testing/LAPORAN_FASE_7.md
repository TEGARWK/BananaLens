# Laporan verifikasi Fase 7 BananaLens

**Tanggal** Senin, 7 Desember 2026

**Baseline** `main` pada commit `bd13b3d`

## T-61 — Gemini

- `GeminiChatService` menerima balasan langsung dari Gemini untuk pertanyaan uji tentang penyimpanan pisang matang. Pengujian memakai konfigurasi lokal dan tanpa data pribadi.
- Tes otomatis memverifikasi konteks pemindaian ikut dikirim, respons berhasil diteruskan, dan kegagalan jaringan menjadi `ChatFailure`. Tes yang sudah ada tetap memeriksa konfigurasi kosong serta panduan topik.
- `pubspec.yaml` memasukkan `.env` sebagai aset aplikasi. Konfigurasi tersebut dapat dibaca dari APK yang dibangun dengan key terisi. APK yang dibuat untuk pengujian ini disimpan lokal.

## T-62 — Scan on-device

Uji dijalankan pada emulator Pixel 5, Android 13 (API 33). Target debug QA menggunakan akun demo lokal agar scan dan penyimpanan bisa diuji tanpa akun cloud. UI, model ML Kit/TFLite/SVM, serta SQLite memakai implementasi aplikasi.

Sampel utama adalah foto Cavendish oleh Evan-Amos, digunakan tanpa perubahan. [Banana-Single.jpg, Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Banana-Single.jpg) · [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/)

| Skenario | Hasil |
|---|---|
| Galeri → hasil saat Wi-Fi aktif | Pisang, kelas **Matang**. Skor SVM 99,78%, ditampilkan sebagai 100% setelah pembulatan. |
| Foto yang sama dalam mode pesawat, Wi-Fi dan data seluler nonaktif | Pisang, kelas **Matang**, dengan skor SVM yang sama. Android melaporkan tidak ada jaringan default. |
| Riwayat setelah aplikasi ditutup paksa dan dibuka ulang tanpa jaringan | Dua hasil pindai tetap tersimpan. Detail scan offline menampilkan Pisang, Matang, dan keyakinan 100%. |
| Sampel pembanding `baca/foto_uji/04_kuning_latar_putih_2253_matang.jpg` | Aplikasi menampilkan **Buah tidak dikenali** dan menawarkan **Foto ulang**. Jumlah riwayat tetap nol sebelum pemindaian yang berhasil. |

Uji ini mencakup alur galeri pada emulator dan penyimpanan lokal. Target performa ≤ 2 detik pada perangkat Android kelas menengah dan akurasi model pada dataset memerlukan pengukuran tersendiri.

## Cara mengulang

1. Jalankan BananaLens pada perangkat Android atau emulator dan masuk menggunakan akun pengujian.
2. Saat jaringan aktif, buka **Scan**, pilih foto sampel dari galeri, dan pastikan halaman hasil menampilkan pisang beserta tingkat kematangannya.
3. Aktifkan mode pesawat, matikan Wi-Fi dan data seluler, lalu ulangi scan foto yang sama. Cocokkan kelas dan tingkat keyakinan.
4. Buka **Riwayat** dan pastikan kedua scan muncul. Buka detail scan offline, lalu tutup dan buka lagi aplikasi dalam keadaan offline untuk memastikan hasil masih tersimpan.

## Tes otomatis

- `flutter analyze --no-pub` lulus tanpa isu.
- `flutter test --no-pub --reporter expanded --concurrency=2` lulus **155/155**.
- `dart format .` dijalankan. Pemeriksaan akhir pada `lib`, `test`, dan `tool` melaporkan 165 file sesuai format.
- `flutter build apk --debug --no-pub --target-platform android-x64` berhasil. Build target QA dengan autentikasi lokal juga berhasil dan terpasang di emulator.
