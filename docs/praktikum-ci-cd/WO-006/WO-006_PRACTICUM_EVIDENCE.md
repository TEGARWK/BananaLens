# Bukti praktikum CI/CD dan demo BananaLens

- [Repository dan `main`](https://github.com/TEGARWK/BananaLens/tree/main) memuat quality checks untuk push dan PR menuju `main` serta distribusi manual berbasis ref tepercaya. [Quality workflow](../../../.github/workflows/quality.yml) · [Distribution workflow](../../../.github/workflows/wo001-windows-feasibility.yml)
- [Run produksi kandidat](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) menampilkan quality checks, Android release signing, Windows native packaging, dan upload. Quality job menghasilkan 170/170 tes dan analyzer 0 masalah.
- Nama Actions Secrets signing yang diverifikasi pada WO-003 adalah `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, dan `ANDROID_KEY_PASSWORD`. [Bukti smoke test](https://github.com/TEGARWK/BananaLens/actions/runs/48058832304)
- [Owner Acceptance Test](../WO-005/WO-005_REPORT.md) mencatat Android 15/15 dan Windows 10/10. Untuk demo Android, tunjukkan pemindaian, riwayat, chatbot dan resep AI. Untuk Windows, tunjukkan akun lokal, pemindaian, riwayat, resep lokal, dan chat demo berlabel.
- [Manifest release](WO-006_RELEASE_MANIFEST.md) mencatat keterkaitan tag, source commit, bukti verifikasi, metadata aset dan tautan unduh.
- [Tag sumber `v1.0.0`](https://github.com/TEGARWK/BananaLens/tree/v1.0.0) menunjuk ke commit build. [GitHub Release stable](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) dipublikasikan 8 Desember 2026 pukul 20:32:52 WIB. [Bukti akses tanpa autentikasi](evidence/public-downloads.json)
