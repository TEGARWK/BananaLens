# Tindakan Project Owner — WO-004

Checklist berikut merekam handoff awal. Owner telah menyetujui QC-004, menuntaskan OAT, dan mengonfirmasi billed amount pasca-WO-004 $0. [Final QC-005](../WO-005/WO-005_FINAL_QC.md)

1. Bila perlu salinan tambahan, buka **Artifacts** pada run kandidat. Unduh kontainer `BananaLens-1.0.0-android` dan `BananaLens-1.0.0-windows-x64` sebelum kedaluwarsa 11 Desember sekitar 20.00 WIB. Kedua paket sudah disimpan di direktori QA lokal. Ekstrak kontainer di lokasi QA, lalu ekstrak lagi ZIP Windows sebelum menjalankan `BananaLens.exe`. [Run kandidat](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642)
2. Pada PowerShell, jalankan `Get-FileHash -Algorithm SHA256 -LiteralPath <file>` untuk APK dan ZIP. Cocokkan hasil dengan file `.sha256` masing-masing dan manifest kandidat. Jika berbeda, unduh ulang kontainer yang sesuai dan hentikan instalasi sampai hash sesuai. [Manifest artefak](WO-004_ARTIFACT_MANIFEST.md)
3. Jalankan OAT perangkat fisik sesuai WO-005 setelah work order tersebut disetujui. Gunakan akun QA dan catat perangkat, versi OS, hasil, serta pesan error yang aman. [Rencana WO-005](WO-005_VERIFICATION_READINESS.md)
4. Periksa billed amount setelah data Actions terbaru masuk di **Settings → Billing and licensing → Usage**. Catat billed amount terpisah dari gross usage. [GitHub Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions)
