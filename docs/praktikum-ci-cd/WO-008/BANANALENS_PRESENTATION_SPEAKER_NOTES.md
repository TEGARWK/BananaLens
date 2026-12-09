# Narasi presentasi BananaLens

## 01 — Cover (20 dtk)

Kami mempresentasikan BananaLens, aplikasi Flutter untuk membantu memperkirakan kematangan pisang dari foto. Praktikum ini menunjukkan aplikasi, arsitektur, dan perjalanan distribusinya. [Bukti](BANANALENS_APPLICATION_OVERVIEW.md)

## 02 — Project Overview (35 dtk)

Kami ingin riwayat hasil dapat diperiksa kembali, termasuk setelah update. Proses pindai berjalan lokal. Android menambahkan layanan Firebase dan AI, sementara Windows menyediakan alur offline untuk foto, riwayat, dan resep. [Bukti](BANANALENS_APPLICATION_OVERVIEW.md)

## 03 — Clean Architecture (35 dtk)

Layar mengirim event dan menampilkan state. Provider memilih layanan dan repositori, lalu implementasi menangani inferensi atau penyimpanan. Ini bentuk Clean Architecture ringan dengan logika yang juga hidup di notifier. [Bukti](BANANALENS_ARCHITECTURE.md)

## 04 — State Management (35 dtk)

Begitu tombol Pindai ditekan, ScanNotifier mengirim loading. Hasilnya bisa berupa sukses, gagal diproses, atau meragukan. GoRouter juga membaca perubahan auth untuk menentukan rute yang sesuai. [Bukti](BANANALENS_ARCHITECTURE.md)

## 05 — Backend & Database (40 dtk)

Riwayat disimpan lokal terlebih dulu. Firestore menghubungkan metadata ke UID, sedangkan file foto tetap di penyimpanan lokal. Dalam SQLite, recipes merujuk fruits. Riwayat mencatat path foto dan ID pengguna. [Bukti](BANANALENS_ARCHITECTURE.md)

## 06 — Artificial Intelligence (40 dtk)

Chat menggunakan konteks pindai dan instruksi tentang pisang. Resep meminta JSON lalu memvalidasinya. Bila AI tidak tersedia, rekomendasi dapat kembali ke resep lokal. Windows menampilkan demo chat berlabel. [Bukti](BANANALENS_AI_AND_COMPUTER_VISION.md)

## 07 — Computer Vision (40 dtk)

Setelah input, gate menilai apakah foto layak diproses sebagai pisang. Ekstraktor menghasilkan fitur yang digabung dengan warna HSV. PCA dan SVM menghasilkan prediksi, lalu confidence memengaruhi apakah hasil diterima. [Bukti](BANANALENS_AI_AND_COMPUTER_VISION.md)

## 08 — System Integration (35 dtk)

Android dan Windows memakai alur pindai dan penyimpanan konsep yang sama. Perbedaan ada pada cara input dan layanan yang disuntikkan. Pindai lokal tetap dapat dipakai saat jaringan bermasalah. [Bukti](BANANALENS_APPLICATION_OVERVIEW.md)

## 09 — Code Flow (45 dtk)

Setelah foto dipilih, layar meneruskan path. Notifier mengaktifkan loading dan memanggil layanan. Hasil sukses membuat file permanen dan riwayat melalui repositori. Hasil ragu atau gagal mengarah ke umpan balik dan foto ulang. [Bukti](BANANALENS_CODE_FLOW.md)

## 10 — CI/CD (45 dtk)

GitHub menjalankan quality checks untuk perubahan. Untuk kandidat, kami dispatch Android dan Windows pada ref tepercaya. Sesudah QA dan verifikasi checksum, publikasi dilakukan manual dan tag menunjuk ke commit build. [Bukti](BANANALENS_CI_CD_DOCUMENTATION.md)

## 11 — Application Demonstration (150 dtk)

Saya tunjukkan versi dan satu hasil pindai pada tiap platform. Untuk update, rujuk laporan owner bahwa pemasangan Android dilakukan tanpa uninstall dan data tetap tersedia setelah restart. Bukti ZIP dan APK terverifikasi bisa dibuka dari release. [Bukti](BANANALENS_DEMO_SCRIPT.md)

## 12 — Conclusion (25 dtk)

Praktikum menunjukkan distribusi dua platform dan update dengan identitas signing yang sama. Hasil fisik berlaku pada perangkat owner. Pertanyaan bisa dibahas dengan merujuk kode, log, dan manifest yang tercantum. [Bukti](BANANALENS_FINAL_TEST_REPORT.md)
