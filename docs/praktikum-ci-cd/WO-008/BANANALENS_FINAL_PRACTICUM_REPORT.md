# Laporan praktikum BananaLens — Build, Release, dan Update

**Nama/NIM/kelas** [diisi mahasiswa]
**Konteks mata kuliah** Pemrograman Mobile 2, dengan kontribusi Visi Komputer dan Kecerdasan Buatan berdasarkan dokumentasi proyek.
**Institusi** Politeknik Negeri Indramayu, sebagaimana dicantumkan pada README proyek.
**Status format akademik** Sumber Markdown berdasarkan baseline WO-008. Kesesuaian rubrik dan format dosen menunggu review Project Manager.

## 1. Pendahuluan

Penilaian kematangan pisang dari foto bergantung pada warna, kondisi buah, dan kualitas pengambilan gambar. Praktikum menguji apakah aplikasi dapat memproses foto lokal, memberi hasil yang dapat diperiksa kembali, didistribusikan untuk dua platform, dan diperbarui sambil mempertahankan data uji. Manfaat utamanya adalah bantuan pemilihan olahan serta riwayat keputusan yang bisa ditinjau pengguna.

## 2. Gambaran aplikasi

BananaLens memindai foto, memperkirakan kematangan, dan menangani hasil non-pisang atau meragukan. Android menggunakan kamera atau galeri serta menambahkan akun cloud dan AI live. Windows x64 mendukung pemilih file, akun lokal, riwayat, chat demo dan resep lokal. Flutter, Riverpod, GoRouter dan SQLite menjadi fondasi bersama. [Gambaran dan batasan platform](BANANALENS_APPLICATION_OVERVIEW.md)

## 3. Arsitektur sistem

UI mengamati state Riverpod, sementara notifier memanggil kontrak service atau repositori. GoRouter menangani navigasi dan redirect sesuai sesi. Android memakai Firebase Authentication dan Firestore untuk identitas dan sinkronisasi metadata. SQLite schema 5 tetap menyimpan riwayat; foto dibaca dari disk aplikasi. Windows memakai SQLite FFI dan SharedPreferences di direktori data yang stabil. [Arsitektur, diagram, dan ERD](BANANALENS_ARCHITECTURE.md)

## 4. AI dan Computer Vision

Jalur pindai menggunakan precheck ML Kit pada Android, preprocess dan gate TFLite, ekstraksi embedding, HSV, PCA dan SVM. Gemini Chat dan Recipe pada Android mengakses Firebase AI Logic dengan App Check Play Integrity. Resep lokal memberi fallback pada kedua platform. Confidence dan uji inferensi per fixture tidak menyediakan metrik akurasi populasi. [Model, diagram, dan batasan](BANANALENS_AI_AND_COMPUTER_VISION.md)

## 5. Code Flow

Layar mengirim path foto, ScanNotifier memulai loading, dan layanan memeriksa gambar serta mengembalikan outcome. Bila sukses, foto dan data hasil disimpan melalui alur HistoryListNotifier dan SQLite sebelum UI menerima laporan. Alur ragu atau gagal memberi umpan balik. [Urutan, cuplikan dan source mapping](BANANALENS_CODE_FLOW.md)

## 6. Implementasi CI/CD

Repo GitHub publik menjalankan CI pada push dan PR ke main. Distribusi manual pada ref tepercaya menjalankan quality checks, Android signing dan build, serta native build Windows. Verifier memeriksa APK dan startup ZIP, kemudian menghasilkan checksum dan upload kandidat. Release dipublikasikan setelah OAT dan audit draft. [Workflow, secret, dan signing](BANANALENS_CI_CD_DOCUMENTATION.md)

## 7. Versioning dan Release

v1.0.0 baseline menggunakan build 1. v1.0.1 menaikkan build ke 2 dan merupakan maintenance update. Annotated tag menunjuk commit yang menghasilkan artefak. SHA-256 unduhan kedua platform dicocokkan dengan manifest. [Perbandingan rilis dan panduan update](BANANALENS_VERSION_AND_RELEASE_HISTORY.md)

## 8. Pengujian

Quality akhir lulus 171/171, subset regresi 36/36, analyzer 0. OAT awal dan update masing-masing 25/25 menurut owner. Pada skenario update, sesi Android dan data riwayat kedua platform tersedia setelah restart. Fixture schema 5 menguji kompatibilitas secara teknis. Final QC-007 78/78 adalah hitungan acceptance, bukan jumlah tes Flutter. [Matriks pengujian](BANANALENS_FINAL_TEST_REPORT.md)

## 9. Troubleshooting

Tahap awal menemukan pemblokir MSVC, CMake dan runtime TFLite. Pemulihan memverifikasi dependensi dan startup paket. Android ditingkatkan melalui pengamanan signing, integrasi Gemini melalui Firebase dan pemeriksaan App Check. Quality check main yang terbatalkan karena concurrency dipulihkan lewat satu rerun. [Diagnosis dan hasil](BANANALENS_TROUBLESHOOTING.md)

## 10. Kesimpulan

Praktikum membuktikan proses dari quality check hingga unduhan publik pada dua platform serta kompatibilitas versi update yang diuji. Batas yang perlu dicatat adalah variasi kualitas foto, kebutuhan layanan AI, cakupan perangkat owner, dan Authenticode Windows. Pelajaran utama adalah menjaga identitas signing, memverifikasi byte artefak, dan membedakan bukti otomatis dari pengujian runtime. Di luar Feature Freeze, evaluasi pada lebih banyak perangkat dan dokumentasi metrik model dapat dilakukan bila disetujui.

## Lampiran

[Indeks bukti](BANANALENS_EVIDENCE_INDEX.md) · [Traceability](WO-008_REQUIREMENT_TRACEABILITY.md) · [Build awal](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) · [Build update](https://github.com/TEGARWK/BananaLens/actions/runs/48270808532) · [v1.0.0](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) · [v1.0.1](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1)
