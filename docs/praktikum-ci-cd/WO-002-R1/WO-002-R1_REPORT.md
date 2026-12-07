# WO-002-R1 — Release Signing Verification & Finalization

**Branch** `feature/ci-cd-signing-security` · **Baseline** `215c6ec` · **Versi aplikasi** `1.0.0+1`

**Status WO-002-R1 COMPLETED WITH NOTES.** APK Android release ditandatangani dengan sertifikat owner, lulus inspeksi paket, dan berhasil startup pada emulator QA baru. Kriteria WO-002 terbaru **17/18 P0 dan 3/6 P1**. Validasi alur setelah autentikasi masih memerlukan akun QA owner.

## Perubahan dan hasil dasar

`android/app/google-services.json` diperbarui dari lampiran Project Owner. Identitas Firebase dan Android tetap, dan perubahan menambahkan OAuth client Android dengan SHA-1 yang cocok dengan alias release owner. Gradle `processReleaseGoogleServices` lulus dan menghasilkan konfigurasi OAuth web default untuk varian release. Flutter strict lockfile lulus, analyzer 0 isu, tes 165/165. Perubahan tidak menyentuh implementasi atau dependency Windows.

Dua salinan APK lama dengan hash yang sama dan diketahui memuat key Gemini privat dipisahkan ke folder lokal terabaikan `.dart_tool/wo002-r1/legacy-local/` sebelum build. Distribusi putaran ini memakai mode publik WO-002 dengan resep lokal dan chat demo. [Audit keamanan sebelumnya](../WO-002/WO-002_SECURITY_REPORT.md)

## Kriteria penerimaan terbaru

| Kriteria dari WO-002 | Hasil R1 |
|---|---|
| Keystore dikelola owner dan APK ditandatangani sertifikat release | PASS · Keystore dan properti lokal terpakai. Fingerprint signer SHA-1 dan SHA-256 cocok. |
| Application ID, versionCode, versionName, alignment, dan keamanan paket publik | PASS · Paket `com.fruitlens.fruitlens`, 1.0.0+1. Signature v2, alignment dan inspeksi 585 entri lulus. |
| Regresi Android release | Startup, layar login, tombol Google dan persistensi preferensi onboarding PASS. Login, registrasi, kamera, galeri, inferensi, riwayat, resep, chat dan sinkronisasi dari sesi release tetap NOT RUN tanpa akun QA. Kriteria regresi end-to-end masih terbuka. |
| Fingerprint Firebase release | PASS · Dua fingerprint terdokumentasi. SHA-1 OAuth cocok dengan keystore. Penambahan SHA-256 di console dikonfirmasi owner. |
| Firebase Authentication dan Google Sign-In release | NOT RUN · Google Sign-In siap pada level konfigurasi OAuth. Login sesungguhnya menunggu akun QA. |
| P0 dan P1 lain | Mode publik, baseline Git, mitigasi manifest, dan regresi Windows mempertahankan hasil WO-002. Demonstrasi Gemini langsung masih punya catatan HTTP 404 pada resep. |

[Matriks sebelumnya](../WO-002/WO-002_REPORT.md#matriks-penerimaan) · [Bukti sumber kandidat dan Git](evidence/source-and-git.json)

## Firebase AI Logic

## Final QC-002 (pembaruan Project Owner)

Final QC-002 disetujui dengan catatan. Owner Acceptance Test Android terbaru **13 PASS, 1 FAIL (Google Sign-In), 0 NOT RUN**. Owner mengonfirmasi riwayat pemindaian Android **PASS**. Hasil ini melengkapi cakupan emulator pada WO-002-R1 di atas. WO-002A memakai hasil ini sebagai baseline regresi riwayat.

## Audit Firebase AI Logic

Audit mendapati jalur Android pada Gemini Developer API Spark **layak bersyarat** melalui proxy bawaan Firebase, tanpa backend tambahan. Kandidat metadata untuk baseline adalah `firebase_ai 2.3.0` dan `firebase_app_check 0.3.2+10`. App Check masih unregistered menurut konfirmasi owner. Pengujian Play Integrity sideload dibutuhkan sebelum keputusan enforcement. Windows mempertahankan mode lokal. [Audit lengkap dan sumber resmi](FIREBASE_AI_LOGIC_READINESS.md)

[Verifikasi signing](WO-002-R1_SIGNING_VERIFICATION.md) · [Hasil pengujian](WO-002-R1_TEST_RESULTS.md) · [Checklist owner](WO-002-R1_OWNER_ACTIONS.md)
