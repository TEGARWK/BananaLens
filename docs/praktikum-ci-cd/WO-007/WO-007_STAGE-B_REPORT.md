# WO-007 Stage B — Verifikasi update fisik

**PASS / APPROVED, 25/25.** Project Owner menguji artefak run `48270808532` dari commit `63fc6de`, dengan Android **15/15** dan Windows **10/10**. **0 FAIL, 0 NOT RUN.** Owner tidak menemukan kehilangan data pada skenario yang diuji dan tidak menyampaikan catatan tambahan. Billed amount GitHub Actions pasca-WO-007 dikonfirmasi owner **$0**. Temuan di bawah berasal dari laporan owner. [Artefak yang diuji](WO-007_ARTIFACT_MANIFEST.md)

Model perangkat Android dan Windows, versi OS, waktu uji, jumlah riwayat, tangkapan layar, dan identitas akun QA berstatus **NOT PROVIDED**.

## Android

| ID | Skenario yang dilaporkan | Hasil |
|---|---|---|
| A01 | APK v1.0.1 berhasil dipasang sebagai update | PASS |
| A02 | Instalasi tanpa uninstall | PASS |
| A03 | Versi 1.0.1, build 2 | PASS |
| A04 | Aplikasi dapat dibuka | PASS |
| A05 | Sesi akun lama tersedia | PASS |
| A06 | Riwayat lama tersedia | PASS |
| A07 | Foto lama dapat dibuka | PASS |
| A08 | Detail klasifikasi lama tersedia | PASS |
| A09 | Pemindaian baru berhasil | PASS |
| A10 | Riwayat baru tersimpan | PASS |
| A11 | Firebase Authentication dan Google Sign-In berfungsi | PASS |
| A12 | Firebase App Check dan Gemini Chat berfungsi | PASS |
| A13 | Gemini Recipe berfungsi | PASS |
| A14 | Offline fallback berfungsi | PASS |
| A15 | Data lama dan baru tersedia setelah restart | PASS |

## Windows

| ID | Skenario yang dilaporkan | Hasil |
|---|---|---|
| W01 | ZIP v1.0.1 berhasil diekstrak | PASS |
| W02 | EXE versi baru dapat dibuka | PASS |
| W03 | Metadata EXE 1.0.1.2 sesuai | PASS |
| W04 | Akun lokal lama dapat digunakan | PASS |
| W05 | Riwayat lama tersedia | PASS |
| W06 | Foto lama dapat dibuka | PASS |
| W07 | Computer Vision berfungsi | PASS |
| W08 | Resep lokal dan chat demo berfungsi | PASS |
| W09 | Pemindaian baru tersimpan | PASS |
| W10 | Data lama dan baru tersedia setelah restart | PASS |
