# WO-001-R1 — Windows Native Runtime Recovery

**Branch** `feature/ci-cd-windows` · **Baseline** WO-001 di `8f12765` · **Implementasi recovery** `a36734c`, `2650c7b`

**Status PARTIALLY COMPLETED** · **13/21** kriteria WO-001 lulus (P0 10/15, P1 3/6). QC-001 masih terbuka.

## Strategi dan perubahan

Strategi A memakai DLL Windows x64 TensorFlow Lite C 2.21.0 dari Google AI Edge. Build WO-001 atas TensorFlow 2.20.0 gagal karena konfigurasi CMake tidak memasok makro versi dan MSVC menolak akses `Tensor(Buffer)` ke `Buffer::builder_`. Build upstream yang menghasilkan DLL memasok definisi versi dan menangani kompatibilitas MSVC serta ekspor XNNPACK. BananaLens memvalidasi dan mengemas hasil upstream. Strategi B dan C tidak diperlukan pada tahap pemilihan runtime. [Provenance dan lisensi](NATIVE_RUNTIME_PROVENANCE.md) · [Isu TensorFlow #96654](https://github.com/tensorflow/tensorflow/issues/96654)

- `tool/fetch_windows_tflite.ps1` dan `tool/windows_tflite_licenses.json` mengunci binary dan lisensi melalui SHA-256, kemudian memeriksa PE x64, loader Windows, dan 29 fungsi C API.
- Workflow manual menerapkan cache yang dibedakan berdasarkan versi, arsitektur, compiler upstream, serta hash input. Langkah terpisah memeriksa SQLite, impor DLL, inferensi isolate, build produksi, integritas ZIP, dan startup setelah ekstraksi.
- Probe Windows memakai dua model asli, pengulangan inferensi, foto dari repo, fixture foto non-pisang TensorFlow, dan JPEG rusak. Pipeline produksi dan threshold WO-001 tetap.
- Run pertama melewati verifikasi DLL dan SQLite. Build probe terhenti ketika CMake 4 menolak minimum policy Firebase C++ SDK yang lebih lama dari 3.5. Commit `2650c7b` menetapkan floor 3.5 saat konfigurasi plugin Windows. Uji terarah dengan CMake 4.3.2 mereproduksi diagnostik dan lulus setelah perubahan. [Run recovery pertama](https://github.com/TEGARWK/BananaLens/actions/runs/47807876294)
- Run kedua melewati konfigurasi CMake dan berhenti saat MSVC memperlakukan peringatan `C4238` di plugin `firebase_auth` sebagai error `C2220`. Build probe EXE tidak selesai, sehingga build produksi dan packaging dilewati. [Run recovery kedua](https://github.com/TEGARWK/BananaLens/actions/runs/47808846398)
- Commit `32c17bb` menambahkan foto referensi Cavendish ke workflow setelah kedua dispatch terjadwal. Probe yang sama lulus di Flutter Windows headless. Pipeline menghasilkan `ripe` pada confidence 99,78% dan menolak non-pisang serta JPEG rusak. Empat foto historis tetap `uncertain`.
- Dependency Dart, model, kode aplikasi bersama, Android, signing, dan `main` tidak berubah pada WO-001-R1.

## Hasil dan tindak lanjut

Kedua run lulus tes native SQLite dan pemeriksaan DLL, lalu gagal sebelum menghasilkan artefak. ZIP dan checksum ZIP belum tersedia. Batas dua dispatch tercapai. Langkah recovery berikutnya, bila disetujui owner, adalah menangani C4238 secara terarah pada target `firebase_auth_plugin` atau menguji versi plugin Windows yang kompatibel, lalu membuktikan startup dan paket produksi. Checklist GUI dipakai setelah ZIP tersedia.

[Hasil verifikasi](WO-001-R1_TEST_RESULTS.md) · [Matriks 21 kriteria](../WO-001/WO-001_REPORT.md#acceptance-criteria) · [Checklist GUI Project Owner](OWNER_WINDOWS_TEST_CHECKLIST.md)
