# Rencana verifikasi fisik WO-005

Checklist ini dibuat sebelum uji fisik dijalankan. Project Owner kemudian melaporkan **25/25 PASS** untuk artefak yang disebut di bawah. [Hasil OAT](../WO-005/WO-005_REPORT.md) · [Manifest artefak](WO-004_ARTIFACT_MANIFEST.md)

## Android

1. Cocokkan SHA-256 dan verifikasi signature APK. Instal di perangkat fisik kompatibel dengan App Check Play Integrity. Jika menguji di perangkat dengan data QA existing, catat status awal dan hindari penghapusan data aplikasi.
2. Uji login email/password, Google Sign-In, serta pembukaan ulang sesi. Konfirmasi App Check release lewat metrik Firebase yang dapat diakses owner.
3. Minta Gemini Chat menjawab pertanyaan penyimpanan pisang dan buat resep dari hasil scan pisang matang. Catat respons aktual dan label sumber. Uji mode pesawat untuk status chat dan resep lokal.
4. Uji scan dari kamera dan galeri untuk foto pisang serta bukan pisang. Cocokkan hasil dengan baseline yang disetujui. Verifikasi hasil dan foto masih terbuka dari riwayat setelah aplikasi ditutup dan dijalankan kembali.

## Windows x64

1. Cocokkan SHA-256 ZIP, ekstrak seluruh bundel ke folder baru, dan buka `BananaLens.exe`. Target dapat memerlukan Microsoft Visual C++ Redistributable x64 sesuai runtime Flutter/MSVC. Catat versi Windows dan prerequisite yang dibutuhkan pada mesin tersebut. [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist)
2. Uji registrasi/login lokal, pemilihan JPEG/PNG dari galeri, dan klasifikasi pisang serta non-pisang. Tutup aplikasi lalu buka kembali untuk memeriksa histori detail dan foto.
3. Uji resep lokal dan pastikan Chat menampilkan label demo offline, termasuk saat koneksi dimatikan.

Catat PASS, FAIL, atau NOT RUN per skenario beserta bukti. Laporkan perbedaan dari baseline sebelum publikasi.
