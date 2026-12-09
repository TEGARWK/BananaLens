# Tindakan Project Owner — WO-007 Stage B

**Status awal 25 NOT RUN.** Mohon periksa dan konfirmasi bahwa v1.0.0 masih terinstal di Android dan memiliki sesi QA, riwayat, detail klasifikasi, serta foto. Di Windows, pastikan v1.0.0 masih dapat dibuka dan memiliki akun lokal serta riwayat QA. Catat versi OS, versi aplikasi, status akun, jumlah riwayat, dan satu contoh foto serta hasil klasifikasi sebelum update. Samarkan identitas akun saat mengambil bukti. [Baseline v1.0.0](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0)

Unduh kedua kontainer kandidat melalui bagian **Artifacts** di run WO-007 sebelum kedaluwarsa, atau gunakan salinan QA lokal. Cocokkan `Get-FileHash -Algorithm SHA256 -LiteralPath <file>` dengan file `.sha256` dan manifest. [Manifest kandidat](WO-007_ARTIFACT_MANIFEST.md)

## Android

Instal APK di atas v1.0.0 dengan opsi update. Pertahankan instalasi lama dan data aplikasi selama pengujian. Bila instalasi gagal, catat pesan Android, ID paket, fingerprint sertifikat, version code, versi OS, dan ruang penyimpanan. Jika akun perlu diuji ulang, buktikan persistensi sesi sebelum keluar dan masuk kembali dengan akun QA.

| ID | Skenario | Status awal |
|---|---|---|
| A01 | APK v1.0.1 terpasang sebagai update | NOT RUN |
| A02 | Instalasi dilakukan tanpa uninstall | NOT RUN |
| A03 | Versi 1.0.1, build 2 | NOT RUN |
| A04 | Aplikasi dapat dibuka | NOT RUN |
| A05 | Sesi akun lama tersedia | NOT RUN |
| A06 | Riwayat lama tersedia | NOT RUN |
| A07 | Foto lama dapat dibuka | NOT RUN |
| A08 | Detail klasifikasi lama tersedia | NOT RUN |
| A09 | Pemindaian baru lulus | NOT RUN |
| A10 | Riwayat baru tersimpan | NOT RUN |
| A11 | Firebase Authentication dan Google Sign-In berfungsi | NOT RUN |
| A12 | Firebase App Check dan Gemini Chat berfungsi | NOT RUN |
| A13 | Gemini Recipe berfungsi | NOT RUN |
| A14 | Offline fallback berfungsi | NOT RUN |
| A15 | Data lama dan baru tersedia setelah restart | NOT RUN |

## Windows x64

Tutup v1.0.0 dan simpan salinan data QA. Ekstrak ZIP lengkap ke folder aplikasi baru, kemudian jalankan EXE baru dengan akun Windows yang sama. Pertahankan folder aplikasi lama dan direktori data. Jika data lama tidak tampil, hentikan penulisan data uji dan periksa path support, izin, schema database, dan akun Windows. [Matriks lokasi penyimpanan](WO-007_VERSION_COMPARISON.md)

| ID | Skenario | Status awal |
|---|---|---|
| W01 | ZIP v1.0.1 berhasil diekstrak | NOT RUN |
| W02 | EXE versi baru berhasil dibuka | NOT RUN |
| W03 | Metadata EXE 1.0.1.2 | NOT RUN |
| W04 | Akun lokal lama dapat digunakan | NOT RUN |
| W05 | Riwayat lama tersedia | NOT RUN |
| W06 | Foto lama dapat dibuka | NOT RUN |
| W07 | Computer Vision berfungsi | NOT RUN |
| W08 | Resep lokal dan chat demo berfungsi | NOT RUN |
| W09 | Pemindaian baru tersimpan | NOT RUN |
| W10 | Data lama dan baru tersedia setelah restart | NOT RUN |

Laporkan PASS/FAIL per ID, perubahan jumlah riwayat yang diharapkan, dan apakah Android diperbarui tanpa uninstall, clear data atau reset database. Cek billed amount Actions pasca-WO-007 di **Settings → Billing and licensing → Usage** sebelum QC-007. Publikasi menunggu hasil fisik dan persetujuan QC-007.
