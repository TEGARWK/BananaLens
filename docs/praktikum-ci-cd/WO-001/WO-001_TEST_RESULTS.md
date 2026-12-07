# WO-001 — Hasil verifikasi

**Baseline audit** `2b55c50` · **Commit implementasi** `8f12765`

## Regresi dan verifikasi lokal

| Pemeriksaan | Baseline WO-000 | Hasil WO-001 |
|---|---|---|
| Flutter dan Dart | Flutter 3.41.9, Dart 3.11.5 | **PASS** · Versi sama. |
| `flutter pub get --enforce-lockfile` | Gagal | **PASS** · Lockfile baru terselesaikan pada workspace dan snapshot audit. |
| `flutter analyze --no-pub` | 0 isu | **PASS** · 0 isu. |
| `flutter test --no-pub --reporter expanded --concurrency=2` | 155/155 | **PASS** · 164/164. Suite dijalankan dari snapshot dengan aset, foto fixture dan `.env` nol byte. |
| SQLite native Windows host | Belum diuji | **PASS** · SQLite FFI membuka skema v5, membuat, membaca, memperbarui, menghapus, dan membuka ulang DB dengan path spasi/Unicode. Port aplikasi Windows dibedakan dari tes FFI host. |
| Resep lokal | Ada di Android | **PASS** · Repository membuka resep pisang matang dari DB FFI yang sudah ditutup dan dibuka ulang. |
| Akun lokal dan cloud fallback | LocalAuthService existing | **PASS** · Tes pendaftaran dan pembacaan sesi lokal, pemilihan NoOp cloud, dan demo chat. Provider demo tetap dipilih ketika konfigurasi Gemini palsu tersedia pada tes. |
| UI desktop dan pemilih | Belum tersedia | **PASS** · Tes widget pada 500×540, aktivasi keyboard, batal, pesan kesalahan dan retry. Tes JPEG/PNG dengan path spasi/Unicode serta penolakan BMP dan input rusak. Dialog OS tidak termasuk tes widget. |
| Android build release-mode | Lulus, debug signing | **PASS** · APK universal 134.095.876 byte. `apksigner` mengonfirmasi Android Debug, ID `com.fruitlens.fruitlens` dan versi `1.0.0+1`. Tiga library SQLite FFI ikut dibundel sebagai efek dependency hook, sedangkan runtime Android tetap memilih sqflite native. Aset `.env` terverifikasi nol byte. |
| Windows build lokal | Belum dijalankan | **BLOCKED** · `flutter build windows --release --no-pub` berhenti dengan `Unable to find suitable Visual Studio toolchain`. |
| Format dan guard build | Baseline format bersih | **PASS** · 172 berkas Dart sesuai format. Sintaks dua skrip PowerShell diperiksa. Guard CMake menerima fixture nol byte dan menolak fixture nonkosong. |

Tes awal pada snapshot gagal karena foto fixture dari `baca/foto_uji` belum disalin. Suite final di atas memakai fixture lengkap. Build Android percobaan sempat gagal akibat plugin dev `integration_test` muncul di registrant release tanpa class Java tersedia. Dependency itu dilepas sebelum build final.

## Smoke test Android

Emulator QA Pixel 5 dengan system image Android API 37 x64 menjalankan APK debug yang memakai bootstrap akun lokal. Aplikasi release-mode diuji terpisah pada tahap build dan signature. Login Firebase/Google serta sinkronisasi cloud tidak diuji dengan akun nyata.

- **PASS** · Foto Cavendish dari Photo Picker membuka pratinjau, menjalankan ML Kit, Banana Gate dan SVM, lalu menampilkan **Pisang Matang**. Skor SVM 99,78% ditampilkan sebagai 100%. [Foto QA oleh Evan-Amos, CC BY-SA 3.0](https://commons.wikimedia.org/wiki/File:Banana-Single.jpg)
- **PASS** · Pemindaian berhasil masuk ke Riwayat dan detailnya dapat dibuka dengan label dan confidence yang sama.
- **PASS** · Izin kamera, preview, dan tombol ambil foto berjalan. Kamera virtual menampilkan pola/non-buah. Hasil memperlihatkan **Buah tidak dikenali** dan opsi foto ulang. AVD sempat terputus pada percobaan pertama. Capture berhasil setelah AVD QA dihidupkan ulang dengan kamera virtual emulated.

## Cloud Windows

Run manual tunggal dengan permission `contents: read` dijalankan untuk commit implementasi. `main@9e0c79a` hanya menambahkan definisi workflow. [GitHub Actions run](https://github.com/TEGARWK/BananaLens/actions/runs/47788616557)

- **PASS** · Setup Flutter 3.41.9, cek toolchain, resolusi lockfile ketat, dan tes SQLite FFI pada runner GitHub Windows x64.
- **FAIL** · Kompilasi `tensorflowlite_c` dari v2.20.0 pada Visual Studio 2026, MSVC 14.52. `C1189` di `tensorflow/core/public/release_version.h:30` menunjukkan `TF_MAJOR_VERSION` tidak didefinisikan pada kompilasi target. Header yang sama juga mensyaratkan `TF_MINOR_VERSION`, `TF_PATCH_VERSION` dan `TF_VERSION_SUFFIX`. `C2248` di `tensorflow/lite/core/model_building.h:139` menunjukkan MSVC menolak akses `Buffer::builder_` dari konstruktor `Tensor(Buffer)` meski header berisi deklarasi `friend class Tensor`. Kedua diagnostik perlu ditangani dan divalidasi pada toolchain target.
- **NOT RUN** · Verifikasi DLL x64 dan ekspor C API, Flutter Windows release build, probe TFLite, startup EXE, dan validasi ZIP. Run menghasilkan **0 artefak**. Hash DLL dan ZIP tidak tersedia.
- Spike MinGW lokal mencapai generasi Ninja dan mulai mengompilasi source TensorFlow. Kompilasi berhenti di gemmlowp karena command line upstream meneruskan flag MSVC seperti `/bigobj` dan `/EHsc` ke GCC. Percobaan lokal ini tidak menghasilkan DLL.

## Coverage sampel

Probe Windows menyiapkan sampel mentah/hijau, kuning matang, berbintik, hitam, dan screenshot uji non-pisang dari repo. Semua sampel jalur native Windows berstatus **NOT RUN**. Penolakan gambar rusak lulus pada tes preprocessing Dart. Pada Android, foto Cavendish menghasilkan kelas matang dengan skor 99,78% dan pola kamera sintetis ditolak. Paritas sampel serta confidence lintas platform belum terukur.

## Bukti

- Runner dan pipeline QA dapat ditinjau pada branch fitur. Probe yang berbeda dari executable distribusi menguji alokasi tensor, inferensi isolate, dan disposal kedua model, lalu mencatat hasil sampel ke JSON.
- Cuplikan diagnostik compiler dengan path runner dihapus tersedia di [windows-build-excerpt.txt](evidence/windows-build-excerpt.txt). Log lokal lengkap berada di `.dart_tool/wo001/windows-failed-log.txt` dan diabaikan Git.
- SHA-256 APK regresi Android: `83aad17f69d6184ec8659829961887c4e7e2f7dd44d416f141e577e5601f8a67`.
