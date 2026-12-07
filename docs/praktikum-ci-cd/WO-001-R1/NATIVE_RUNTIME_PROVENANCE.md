# WO-001-R1 — Asal runtime native Windows

| Atribut | Nilai |
|---|---|
| ABI | TensorFlow Lite C API, Windows PE x64 |
| Versi | TensorFlow Lite 2.21.0 |
| TensorFlow source | [v2.21.0 · a481b102](https://github.com/tensorflow/tensorflow/tree/a481b10260dfdf833a1b16007eead49c1d7febf3) |
| Binary upstream | [Google AI Edge flutter_litert · daa3258c](https://github.com/google-ai-edge/flutter_litert/commit/daa3258ca23858bcde159d3371088d0e162a6fe1) |
| Build upstream | [Run 42669065632](https://github.com/google-ai-edge/flutter_litert/actions/runs/42669065632) · [Resep MSVC/CMake/Ninja](https://github.com/google-ai-edge/flutter_litert/blob/8e5087614c68aed038b6419ba8653bf51a72d0ad/.github/workflows/build-tflite-c-windows.yml) |
| Nama DLL | `blobs/libtensorflowlite_c-win.dll` |
| SHA-256 | `44D5D07FEF8A4D5B7C58B8E8B283EC1E900081EB60464EE7ED96A18B662C1476` |
| Runtime compiler | MSVC Visual Studio 2022, CRT statis `/MT`. Upstream melaporkan satu dependency, `KERNEL32.dll`. |
| Lisensi | TensorFlow Apache-2.0. `blobs/LICENSE` dan `blobs/licenses/` memuat lisensi/notices dependency native dari URL dan hash yang dipin di `tool/windows_tflite_licenses.json`. SQLite berada di domain publik. [SQLite copyright](https://www.sqlite.org/copyright.html) |

Skrip memeriksa hash sebelum memuat DLL, memverifikasi PE x64, lalu menyelesaikan 29 ekspor yang mencakup model, interpreter, tensor, dan XNNPACK. Kedua model aplikasi memakai opsi thread, tanpa mendaftarkan delegate secara eksplisit. NNAPI hanya relevan di Android dan Core ML di Apple. Aplikasi masih memakai `tflite_flutter 0.12.1`; adapter runtime dan model Dart tetap mengikuti WO-001.

Cache runner memakai versi, ABI x64, keluarga compiler upstream, dan hash skrip serta daftar lisensi. Restore tetap melewati pemeriksaan integritas dan ekspor. GitHub Actions menyimpan cache setelah job berhasil.
