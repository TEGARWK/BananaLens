# Audit keamanan WO-006

Audit pra-merge mencakup 52 commit, 771 blob teks, dan 129 blob biner pada history kandidat dan `main`. Pencocokan privat mencakup keystore release, Base64 keystore, kedua password signing saat ini, serta nilai key Gemini lama. Pemeriksaan pola mencakup file kredensial, token GitHub, service account dan App Check debug token. Tidak ada temuan dalam cakupan audit. Firebase client configuration yang digunakan aplikasi dipertahankan. Staging dokumentasi dan catatan rilis ditinjau untuk kredensial dan data akun QA.

APK asli diverifikasi dengan `apksigner`, termasuk SHA-1 dan SHA-256 sertifikat owner, package `com.fruitlens.fruitlens`, versi `1.0.0+1`, alignment 16 KiB, dan pemeriksaan 586 entri. ZIP asli cocok dengan manifest 60 file dan dapat diekstrak. EXE cocok dengan PE x64, FileVersion dan ProductVersion `1.0.0.1`, serta Authenticode `NotSigned`, yang diterima Project Owner untuk praktikum. Windows dapat menampilkan SmartScreen. Kedua arsip lulus pencocokan key Gemini lama, keystore, password, dan pola kredensial.

Artefak berasal dari `4e58fc77801493ededaadc1068738ac232733a3d`. Merge di `64c13cf` memasukkan commit tersebut ke history `main`. Perbandingan terhadap merge hanya menghasilkan dokumentasi dan `CHANGELOG.md`. Tag `v1.0.0` diarahkan langsung ke commit build. [Run sumber](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642)
