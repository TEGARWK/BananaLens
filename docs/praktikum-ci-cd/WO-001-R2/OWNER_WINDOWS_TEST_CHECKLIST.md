# WO-001-R2 — Verifikasi GUI oleh Project Owner

**Status GUI fisik** NOT RUN.

- [ ] Buka [hasil verifikasi](WO-001-R2_TEST_RESULTS.md) dan download artefak dari GitHub Actions. Ekstrak unduhan Actions sehingga file ZIP internal dan `zip.sha256` terlihat. Jalankan `Get-FileHash -Algorithm SHA256 .\BananaLens-Windows-x64-feasibility.zip` dan cocokkan hasilnya.
- [ ] Ekstrak ZIP internal ke folder uji baru dengan spasi atau Unicode, lalu buka `BananaLens.exe`. Bila pesan Windows menunjukkan runtime Visual C++ hilang, pasang versi x64 resmi. [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist/)
- [ ] Buat akun uji lokal. Buka Beranda, resep lokal, dan chat demo offline.
- [ ] Uji dialog file dengan mouse serta Tab dan Enter. Pilih JPEG dan PNG, batalkan dialog, lalu coba gambar non-pisang dan JPEG rusak. Catat label dan confidence apa adanya.
- [ ] Buka Riwayat setelah scan sukses, tutup aplikasi, lalu buka lagi dan pastikan foto serta detail masih dapat dibaca.
- [ ] Cek ukuran minimum jendela dan skala 100% serta 150%. Catat status tiap langkah dan lampirkan tangkapan layar bila ada masalah.
