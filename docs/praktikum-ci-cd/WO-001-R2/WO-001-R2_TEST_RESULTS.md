# WO-001-R2 — Hasil verifikasi

| Pemeriksaan | Hasil |
|---|---|
| Preflight konfigurasi CMake | PASS. Fixture generasi Ninja memakai fungsi dan blok CMake dari repo. Hanya target Auth mendapat `/wd4238`. `/WX` ada pada target Auth dan target kontrol. |
| Guard isi paket | PASS pada fixture pola kredensial. Fixture nilai API key buatan cocok, data biasa tidak cocok. |
| AOT Dart Windows x64 lokal | PASS. `flutter assemble` menghasilkan `app.so` 9.814.960 byte. Pemindaian AOT tidak mendeteksi pola Google API key. Fixture `.env` input kosong. Verifikasi ini mencakup proses Dart AOT, sedangkan startup dan paket diperiksa di runner. |
| Instalasi runtime dengan path campuran | PASS setelah normalisasi. Fixture sebelumnya gagal di `cmake_install.cmake` karena escape path. Setelah perbaikan, instalasi menyalin DLL dengan hash konsisten, provenance, lisensi utama, dan 14 notice dependency. |
| `flutter pub get --enforce-lockfile` | PASS dalam snapshot dengan `.env` kosong. |
| `flutter analyze --no-pub` | PASS, 0 isu. |
| `flutter test --no-pub` | PASS, 164/164. |
| Android | Build Android ulang NOT RUN. R2 tidak mengubah source Android, dependency, atau kode bersama. [Baseline Android WO-001](../WO-001/WO-001_TEST_RESULTS.md#smoke-test-android) |
| GUI fisik | NOT RUN. Checklist owner terpisah dari pemeriksaan startup otomatis. |

Runtime TensorFlow Lite C 2.21.0 Windows x64 tetap memakai SHA-256 `44D5D07FEF8A4D5B7C58B8E8B283EC1E900081EB60464EE7ED96A18B662C1476`. [Provenance WO-001-R1](../WO-001-R1/NATIVE_RUNTIME_PROVENANCE.md)

## GitHub Actions

- [Run R2 pertama](https://github.com/TEGARWK/BananaLens/actions/runs/47811601312) · `624482c` · FAIL pada target `INSTALL` dengan MSB3073. Kompilasi melewati C4238/C2220. Tes SQLite dan verifikasi DLL lulus. Eksekusi inferensi, build EXE produksi, startup, serta ZIP NOT RUN.
- [Run R2 kedua](https://github.com/TEGARWK/BananaLens/actions/runs/47813615167) · `c9e8a5a` · **PASS**. SQLite FFI, pemuatan dan verifikasi ekspor DLL, EXE probe, inferensi native, build EXE produksi, startup dari folder ekstraksi, pemeriksaan isi ZIP, dan upload lulus.

## Inferensi dari EXE probe

Kedua model asli lulus alokasi, dua panggilan melalui isolate, dan disposal. Cavendish menghasilkan `ripe` dengan confidence **99,78%**. Empat fixture lama (hijau, kuning, berbintik, dan hitam) serta foto Grace Hopper menghasilkan `uncertain`. JPEG rusak menghasilkan pesan foto tidak bisa dibuka. Angka keyakinan dan keputusan gate tercatat apa adanya. [Bukti inferensi](evidence/native-inference.json)

## Artefak Windows

- File ZIP internal `BananaLens-Windows-x64-feasibility.zip`. [Unduh artefak GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/47813615167/artifacts/16057153942)
- SHA-256 ZIP internal `26D1C61EBDC20E5BE3C7160BE3106883D1D23471A72A5558AF59E2FC3639D23B`.
- Retensi GitHub berakhir 14 Desember 2026 pukul 18.54 WIB.
- Runner memindai paket, membandingkan hash berkas satu per satu setelah ekstraksi, dan membuka EXE dari direktori ekstraksi yang berbeda. EXE tetap berjalan dan membuat jendela utama. Workflow tidak memakai signing secret.
- Salinan unduhan diverifikasi ulang di Windows lokal. ZIP 34.686.468 byte, SHA-256 cocok, semua 60 berkas cocok dengan manifest, dan pemindaian pola kredensial lulus. [Bukti verifikasi unduhan](evidence/download-verification.json)
- GUI fisik tetap NOT RUN. [Checklist GUI Project Owner](OWNER_WINDOWS_TEST_CHECKLIST.md)
