# Menonaktifkan akses AI setelah presentasi

Sesudah presentasi dan setelah disetujui owner, buka **Google Cloud Console → APIs & Services → Enabled APIs & services** untuk project `fruitlens-447e4`. Pilih **Firebase AI Logic API**, verifikasi nama layanan `firebasevertexai.googleapis.com`, lalu pilih **Disable**. Perubahan ini berlaku untuk seluruh aplikasi pada project yang memakai gateway Firebase AI Logic. Simpan status sebelum dan sesudah sebagai bukti. [Gateway Firebase AI Logic](https://firebase.google.com/docs/ai-logic/app-check#understand-how-firebase-ai-logic-integrates-with-app-check) · [Mengaktifkan dan menonaktifkan Google Cloud API](https://cloud.google.com/endpoints/docs/openapi/enable-api)

Setelah perubahan berlaku, uji satu permintaan chat dan satu permintaan resep. Chat menampilkan status Gemini tidak tersedia. Resep beralih ke dataset lokal. Login Firebase, Firestore, database lokal, scan on-device, dan riwayat tetap memakai jalur masing-masing. Pengaturan ini menyasar API Firebase AI Logic. App Check dan konfigurasi layanan Firebase lain dipertahankan.

Untuk mengaktifkan kembali, pilih **Enable** untuk API yang sama di project yang sama. Periksa konfigurasi Gemini Developer API, Spark, App Check, dan kuota. Setelah propagasi, ulangi chat dan resep dari APK release pada perangkat dengan token App Check yang valid.
