# WO-007 — Rencana verifikasi update

Baseline distribusi `v1.0.0`, versi aplikasi `1.0.0+1`. Versi target `1.0.1+2` memakai ID `com.fruitlens.fruitlens`, sertifikat signing dan Firebase configuration yang sama, serta database yang kompatibel dengan data existing.

## Android

1. Unduh dan verifikasi APK `v1.0.0` resmi. Instal, masuk dengan akun QA, lalu simpan hasil pemindaian dan foto. Catat versi, status sesi, data riwayat, dan hash paket.
2. Verifikasi ID, version code lebih tinggi, dan sertifikat APK kandidat `v1.0.1`. Instal di atas aplikasi lama tanpa uninstall atau menghapus data.
3. Pastikan versi baru tampil, sesi dan data akun tersedia, serta hasil dan foto riwayat bisa dibuka setelah restart. Uji pemindaian baru dan satu alur Firebase serta fallback yang relevan.

## Windows x64

1. Jalankan EXE `v1.0.0` dari ZIP resmi. Buat akun dan data pemindaian QA. Catat lokasi database dan folder data pengguna, versi EXE, serta hasil startup.
2. Tutup aplikasi dan ekstrak bundel `v1.0.1` lengkap ke folder aplikasi terpisah. Pertahankan direktori data pengguna.
3. Buka EXE versi baru, lalu periksa versi, akun lokal, riwayat, foto, dan hasil restart. Catat keadaan sebelum dan sesudah serta setiap perubahan yang memengaruhi data.

Pelaksanaan menunggu QC-006 dan otorisasi WO-007.
