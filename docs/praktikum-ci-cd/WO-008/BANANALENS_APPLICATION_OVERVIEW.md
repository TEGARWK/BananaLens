# Gambaran aplikasi BananaLens

Kematangan pisang perlu diperkirakan sebelum penyimpanan, konsumsi atau pengolahan. Pencahayaan dan kemiripan warna buah dapat membuat penilaian dari foto kurang konsisten. BananaLens membantu pengguna rumah tangga, mahasiswa dan pelaku pengolahan pangan memperkirakan kematangan, menyimpan riwayat, dan memilih resep berdasarkan hasil pindai. Foto diproses di perangkat. Hasilnya bersifat informatif dan kualitas foto memengaruhi prediksi.

| Kemampuan | Android | Windows x64 |
|---|---|---|
| Input foto | Kamera atau galeri | Pemilih file JPEG/PNG |
| Pindai, deteksi kandidat non-pisang, klasifikasi | Inferensi lokal dengan precheck ML Kit dan gate TFLite | Inferensi lokal dengan gate TFLite |
| Akun | Firebase Authentication, termasuk Google Sign-In ketika Firebase tersedia | Akun dan sesi lokal |
| Riwayat, foto dan favorit | SQLite + foto privat. Sinkronisasi metadata Firestore untuk akun yang sesuai | SQLite FFI dan foto di data aplikasi |
| Resep dan chat | Gemini melalui Firebase AI Logic bila tersedia. Resep lokal saat gagal dan chat demo saat transport belum tersedia | Resep lokal dan chat demo berlabel |

Pemindaian dan akses data lokal dapat berjalan tanpa koneksi. Fitur Firebase dan Gemini live membutuhkan internet dan konfigurasi layanan yang valid. OAT mencakup perangkat owner, dengan detail perangkat **NOT PROVIDED**. EXE Windows berstatus Authenticode `NotSigned`. [Arsitektur](BANANALENS_ARCHITECTURE.md) · [Riwayat rilis dan instalasi](BANANALENS_VERSION_AND_RELEASE_HISTORY.md)
