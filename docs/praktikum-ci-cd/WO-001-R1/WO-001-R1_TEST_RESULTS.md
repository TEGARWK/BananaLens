# WO-001-R1 — Hasil verifikasi

## Pemeriksaan lokal

| Pemeriksaan | Status | Bukti |
|---|---|---|
| `flutter pub get --enforce-lockfile` | PASS | Berhasil dengan lockfile WO-001 pada Flutter 3.41.9 dan Dart 3.11.5. |
| `flutter analyze --no-pub` | PASS | 0 isu. |
| `flutter test --no-pub` | PASS | 164/164 di snapshot dengan `.env` kosong dan fixture repo. |
| Native TensorFlow Lite DLL | PASS | SHA-256 cocok, PE x64, load di Windows, dan 29 ekspor C API. |
| EfficientNet-Lite0 Banana Gate | PASS | C API 2.21.0 menjalankan alokasi dan 3 invoke dengan foto pisang dari repo. Input 150.528 byte, output 1.000 byte. |
| MobileNetV3Small fitur | PASS | C API 2.21.0 menjalankan alokasi dan 3 invoke dengan foto yang sama. Input 602.112 byte, output 2.304 byte. |
| Kompatibilitas CMake 4.3.2 | PASS | Fixture plugin legacy mereproduksi error batas minimum CMake. Deklarasi `CMAKE_POLICY_VERSION_MINIMUM 3.5` sebelum penambahan subproyek membuat konfigurasi dan generasi sukses. |
| Android release dan smoke | PASS di baseline | APK, kamera, galeri, ML Kit, TFLite/SVM, penolakan non-pisang, dan riwayat diuji di WO-001. Pengujian APK ulang berstatus NOT RUN karena R1 menyentuh tooling Windows saja. [Hasil WO-001](../WO-001/WO-001_TEST_RESULTS.md#smoke-test-android) |

Foto berlabel hijau, matang, berbintik dan busuk adalah fixture historis. Label pada nama file mencatat sampel sumber. Hasil aktual mengikuti prediksi dan confidence runtime. Foto non-pisang adalah [fixture Grace Hopper dari TensorFlow](https://github.com/tensorflow/tensorflow/blob/a481b10260dfdf833a1b16007eead49c1d7febf3/tensorflow/examples/label_image/data/grace_hopper.jpg).

## Inferensi Flutter headless di Windows lokal

Tool Flutter dari snapshot menjalankan executable `flutter_tester.exe` dengan DLL asli dan entry point probe. Kedua model lulus alokasi, dua invoke via isolate, dan disposal. Banana Gate memakai tensor `uint8 [1,224,224,3] → [1,1000]`. MobileNetV3Small memakai tensor `float32 [1,224,224,3] → [1,576]`. [Output JSON](evidence/local-flutter-native.json) · [Probe C API lokal](evidence/local-native-c.json)

| Sampel | Output Windows | Bukti perbandingan |
|---|---|---|
| `01_hijau_terpal_biru_2252_busuk.jpg` | `uncertain` · Banana Gate 0,00% | Android NOT RUN pada R1 |
| `04_kuning_latar_putih_2253_matang.jpg` | `uncertain` · Banana Gate 1,56% | Android NOT RUN pada R1 |
| `06_kuning_bintik_latar_putih_2254_busuk.jpg` | `uncertain` · Banana Gate 0,00% | Android NOT RUN pada R1 |
| `05_hitam_latar_putih_2254_busuk.png` | `uncertain` · Banana Gate 0,00% | Android NOT RUN pada R1 |
| Foto Cavendish | `ripe` · SVM **99,78%**, gate 98,83% | Android WO-001 `ripe`, 99,78%. [Foto Evan-Amos, CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Banana-Single.jpg) |
| Grace Hopper | `uncertain` · aturan pigmen menolak gambar sebelum gate | Android WO-001 menolak pola kamera sintetis. Foto yang sama NOT RUN di Android. |
| JPEG rusak | PASS · `ScanFailure` dengan pesan foto tidak bisa dibuka | Android NOT RUN pada R1 |

## GitHub Actions

- [Run recovery pertama](https://github.com/TEGARWK/BananaLens/actions/runs/47807876294) · `a36734c` · **FAIL** pada konfigurasi build probe di Firebase C++ SDK karena kompatibilitas minimum CMake. SQLite FFI, verifikasi DLL dan impor `KERNEL32.dll` lulus. Inferensi Flutter, build produksi, startup, dan paket berstatus **NOT RUN**.
- [Run recovery kedua](https://github.com/TEGARWK/BananaLens/actions/runs/47808846398) · `2650c7b` · **FAIL** pada build probe. CMake selesai dan warning deprecation Firebase tetap muncul. Kompilasi `firebase_auth_plugin.cpp` gagal atas `C4238` (class rvalue digunakan sebagai lvalue) yang diperlakukan sebagai error `C2220`. SQLite FFI, PE x64, simbol, hash DLL dan impor `KERNEL32.dll` lulus.
- **NOT RUN** pada kedua run · Inferensi dari EXE probe, release EXE produksi, startup, pengecekan paket dan keamanan ZIP, serta upload. API GitHub menunjukkan 0 artefak. Tautan unduh dan SHA-256 ZIP belum tersedia.
- [Cuplikan log kedua run](evidence/cloud-build-excerpt.txt) · SHA-256 DLL tercantum pada [provenance](NATIVE_RUNTIME_PROVENANCE.md).
