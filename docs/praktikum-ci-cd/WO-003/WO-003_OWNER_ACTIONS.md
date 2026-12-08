# Tindakan Project Owner setelah WO-003

Pencabutan key Gemini lama, rotasi kedua password signing, pembaruan `key.properties`, dan backup keystore aman sudah dikonfirmasi owner. GitHub CLI aktif dan metadata empat secret sudah terverifikasi. Tindakan manual yang tersisa untuk WO-003 adalah meninjau laporan dan menyetujui QC-003 sebelum branch digabung atau WO-004 dimulai.

Sebelum mengizinkan pipeline produksi yang menyimpan APK dan ZIP, periksa biaya dan penyimpanan Actions milik akun pada **Settings → Billing and licensing → Usage**. Repo publik dan runner standar membuat probe WO-003 memenuhi syarat komputasi gratis. Akses laporan billing akun melalui CLI belum tersedia. [GitHub Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions)
