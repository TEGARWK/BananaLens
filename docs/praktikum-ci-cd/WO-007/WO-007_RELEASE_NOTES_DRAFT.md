# BananaLens v1.0.1 — Maintenance Update

**Draft untuk QC-007.** Versi `1.0.1`, build `2`, dibuat melalui GitHub Actions untuk Android dan Windows x64. Update ini mempertahankan fitur, ID aplikasi Android `com.fruitlens.fruitlens`, dan sertifikat signing v1.0.0. Hasil persistensi di perangkat dicatat setelah Owner Acceptance Test.

**Android.** Cocokkan checksum, lalu instal APK v1.0.1 di atas v1.0.0 pada perangkat yang sama. Pertahankan instalasi dan data lama. Setelah buka, periksa sesi, riwayat dan foto. Gemini memerlukan koneksi, Firebase, kuota model dan App Check yang valid.

**Windows.** Ekstrak seluruh ZIP ke folder aplikasi baru, jalankan `BananaLens.exe` menggunakan akun Windows yang sama, dan pertahankan direktori data pengguna. EXE `NotSigned` dapat memunculkan SmartScreen. Verifikasi asal dan checksum berkas.

Target aset rilis setelah QC-007 adalah `BananaLens-1.0.1-android.apk`, `BananaLens-1.0.1-windows-x64.zip`, dan dua file `.sha256` dengan nama yang sesuai.

Target URL berikut belum aktif.

- `https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1`
- `https://github.com/TEGARWK/BananaLens/releases/download/v1.0.1/BananaLens-1.0.1-android.apk`
- `https://github.com/TEGARWK/BananaLens/releases/download/v1.0.1/BananaLens-1.0.1-windows-x64.zip`
