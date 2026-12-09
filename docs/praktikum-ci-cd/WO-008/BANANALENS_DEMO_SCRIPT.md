# Panduan demo BananaLens

## Persiapan

Gunakan paket v1.0.1 resmi yang sudah diverifikasi, foto QA pisang dan non-pisang yang aman dibagikan, serta akun QA. Siapkan tab GitHub Release, run Actions, dan dokumen lokal. Gunakan data sintetis untuk percobaan. Samarkan info akun. [Panduan instalasi](BANANALENS_VERSION_AND_RELEASE_HISTORY.md)

| Bagian | Langkah | Bukti atau hasil yang ditunjukkan |
|---|---|---|
| Android | Buka Profil dan tampilkan versi, masuk dengan akun QA, pindai melalui kamera/galeri, tampilkan label dan confidence, buka Riwayat, buka Ide Resep dan kirim chat. Bila kondisi sesuai, matikan koneksi setelah sesi terbuka dan ulangi akses resep. | Versi 1.0.1, hasil, foto tersimpan, resep AI atau lokal sesuai layanan, serta chat live atau informasi gangguan. |
| Windows | Ekstrak ZIP lengkap, buka EXE, tampilkan versi, masuk dengan akun lokal, pilih JPEG/PNG, buka hasil dan Riwayat. Tunjukkan resep lokal dan label demo chat. | Versi EXE 1.0.1.2, penyimpanan lokal dan operasi tanpa cloud. |
| CI/CD | Buka repo dan file workflow, run kandidat dan quality main, artefak Android/Windows, dua release dan manifest. | Tag menunjuk tested commit; nama dan checksum cocok. Gunakan run existing selama demo. |
| Update | Tunjukkan matriks dan hasil OAT owner. Jelaskan update Android in-place dan ekstraksi Windows ke folder baru. | 25/25 OAT update. Data lama dan baru terbaca setelah restart pada skenario owner. |

Utamakan bukti OAT existing. Jika demo in-place diwajibkan, gunakan perangkat QA terpisah dengan v1.0.0 resmi, data sintetis, dan backup yang sesuai. Verifikasi kedua checksum sebelum demo. Tambahkan riwayat pada v1.0.0, instal kandidat di atasnya dengan sertifikat yang sama, kemudian cek sesi, foto, riwayat lama, satu scan baru dan restart. Untuk Windows gunakan dua folder EXE, akun OS QA yang sama dan pisahkan perangkat dari data utama. [OAT Stage B](../WO-007/WO-007_STAGE-B_REPORT.md)

## Kontingensi

| Jika | Alternatif |
|---|---|
| Internet kampus tidak stabil / Firebase tidak bisa dibuka | Demo scan dan data lokal dari sesi yang sudah siap, atau Windows offline. |
| Kuota Gemini / App Check gagal | Tampilkan status gagal dan pemakaian resep lokal. Gunakan diagram untuk menjelaskan jalur live. |
| SmartScreen muncul | Cocokkan asal unduhan dan checksum. Jika kebijakan mesin menghalangi, gunakan perangkat QA yang sudah siap atau bukti startup runner. |
| GitHub tidak bisa dibuka / artifact Actions kedaluwarsa | Gunakan paket resmi yang sudah disalin dan manifest serta bukti unduhan lokal. |
| Kamera tidak tersedia | Pilih foto QA dari galeri. |
| Waktu singkat | Tunjukkan satu scan, satu riwayat, versi, lalu diagram CI/CD dan perbandingan rilis. |

[Bukti praktikum](BANANALENS_EVIDENCE_INDEX.md) · [Rilis v1.0.1](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1)
