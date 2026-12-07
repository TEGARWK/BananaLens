# WO-001-R2 — Windows Firebase Build Compatibility Recovery

**Baseline** `19289c6` · **Branch** `feature/ci-cd-windows` · **Commit** `624482c`, `c9e8a5a`

**Status R2 COMPLETED WITH NOTES.** Build produksi, startup dari ZIP, dan upload lulus pada run kedua. Matriks WO-001 mencapai 16 dari 21. Lima pemeriksaan GUI fisik masih NOT RUN.

## Diagnosis dan strategi

`firebase_auth` 5.7.0 meneruskan alamat objek sementara dari `getProviderFromArguments(...)` ke SDK C++ pada tiga metode OAuth, yaitu sign-in, link, dan reauthenticate. MSVC melaporkan C4238. Target plugin mewarisi `/W4 /WX` dari `APPLY_STANDARD_SETTINGS`, sehingga muncul C2220. Windows memakai `LocalAuthService` dan melewati bootstrap Firebase. Ketiga metode itu tidak dipanggil oleh jalur Windows, tetapi registrant Flutter tetap mereferensikan plugin sehingga target perlu dikompilasi. [Run yang menunjukkan blocker](https://github.com/TEGARWK/BananaLens/actions/runs/47808846398)

Strategi A menambahkan `/wd4238` hanya pada `firebase_auth_plugin` saat compiler MSVC. `/WX` tetap berlaku. Source plugin, Pub Cache, lockfile, Android, model, UI, dan threshold tetap.

Run pertama mencapai target `INSTALL` dan mengembalikan MSB3073 dari `cmake_install.cmake`. Fixture lokal memakai bentuk path runner dengan backslash dan slash campuran. Skrip yang dihasilkan CMake menafsirkan backslash sebagai escape dan gagal. `file(TO_CMAKE_PATH ...)` di `c9e8a5a` menghasilkan path yang bisa dipakai oleh skrip instalasi. Pengujian ulang lokal menyalin DLL asli, provenance, dan lisensi dengan hash DLL tetap cocok.

| File | Perubahan |
|---|---|
| `windows/CMakeLists.txt` | Pengaturan kompatibilitas pada target Firebase Auth dan normalisasi path runtime sebelum instalasi. |
| `.github/workflows/wo001-windows-feasibility.yml` | Pisahkan build EXE probe dari eksekusi inferensi dan tampilkan detail build tool. Workflow tetap manual dengan izin `contents: read`. |
| `tool/package_windows_feasibility.ps1` | Pindai isi paket untuk pola API key dan kredensial privat sebelum ZIP dibuat. |
| `CHANGELOG.md` dan dokumentasi WO-001 | Catat recovery, verifikasi, dan matriks penerimaan. |

[Hasil verifikasi](WO-001-R2_TEST_RESULTS.md) · [Matriks WO-001](../WO-001/WO-001_REPORT.md#acceptance-criteria) · [Checklist GUI](OWNER_WINDOWS_TEST_CHECKLIST.md)
