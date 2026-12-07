# WO-001-R1 — Checklist Windows Project Owner

1. Unduh artefak dari bagian Artifacts di run yang tercatat pada [hasil verifikasi](WO-001-R1_TEST_RESULTS.md), jika tersedia. Ekstrak unduhan Actions, lalu hitung hash ZIP internal dengan `Get-FileHash -Algorithm SHA256 .\BananaLens-Windows-x64-feasibility.zip`. Cocokkan dengan `zip.sha256`.
2. Ekstrak ZIP internal ke direktori baru, misalnya `C:\Pengujian BananaLens\Versi é`. Jalankan `BananaLens.exe`. Bila Windows melaporkan DLL Visual C++ hilang, gunakan paket x64 dari Microsoft. [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist/)
3. Buat akun uji lokal. Verifikasi beranda, resep lokal, dan label chat demo. Gunakan akun dan data pengujian.
4. Buka Scan dengan mouse, lalu ulangi memakai Tab dan Enter. Buka JPEG dan PNG melalui dialog Windows, coba path dengan spasi atau Unicode, batalkan dialog, lalu pilih ulang. Coba gambar rusak dan amati pesan kesalahan serta opsi mencoba lagi.
5. Pindai foto pisang hijau, matang, berbintik, dan busuk, serta objek non-pisang. Catat label, confidence, dan versi ZIP. Cocokkan sampel lintas platform dengan hasil Android bila menjalankan cek paritas.
6. Buka hasil sukses di Riwayat, tutup seluruh proses aplikasi, jalankan EXE lagi, dan pastikan foto dan detail hasil masih terbaca. Salinan ekstraksi kedua semestinya tetap memakai data user Windows yang sama.
7. Uji ukuran minimum jendela serta skala tampilan 100% dan 150%. Periksa overflow pada layar scan, sesi lokal, riwayat, resep, dan chat. Lampirkan screenshot beserta versi OS dan skala jika ada masalah.

Langkah dialog file, mouse, keyboard, visual, serta sesi dan riwayat setelah restart memerlukan pengujian GUI oleh owner. Catat PASS atau FAIL setelah menjalankan setiap langkah.
