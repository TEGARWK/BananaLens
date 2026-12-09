# AI generatif dan Computer Vision

## Gemini dan fallback

AI generatif membantu menjawab pertanyaan tentang pisang dan menyusun resep yang sesuai konteks. Prediksi kematangan berasal dari Computer Vision lokal. Dataset resep dan demo chat menyediakan perilaku lokal ketika platform atau layanan AI tidak tersedia.

`ChatNotifier.sendMessage` menyusun percakapan dan konteks hasil pindai. `GeminiChatService` memberi instruksi sistem mengenai pisang, bahasa dan batas keamanan pangan. `GeminiRecipeService` mengirim konteks kematangan dan preferensi, meminta keluaran JSON menurut schema, lalu memvalidasi dan memetakan resep. `RecipeGatingService` menerapkan aturan keamanan termasuk pisang busuk dan menggunakan resep lokal ketika layanan gagal. Model di kode tag rilis adalah `gemini-3.5-flash-lite` melalui Firebase AI Logic. Aplikasi memakai model layanan yang tersedia. [Chat notifier](../../../lib/providers/chat_notifier.dart) · [Chat service](../../../lib/services/gemini_chat_service.dart) · [Recipe service](../../../lib/services/gemini_recipe_service.dart) · [Gating](../../../lib/services/recipe_gating_service.dart)

```mermaid
flowchart LR
  A[Chat atau ide resep] --> P[Notifier / provider dan keamanan pangan]
  P --> T[Transport Android aktif?]
  T -->|Ya| C[Token App Check dan Play Integrity]
  C --> F[Firebase AI Logic / Gemini]
  F --> V[Validasi jawaban / JSON]
  T -->|Transport tidak aktif| L[Chat demo / resep lokal]
  F -->|Gagal| E[Status gagal chat / resep lokal]
  C -->|Token gagal| E
```

`FirebaseAiTransport.generate` meminta token dan memakai timeout 12 detik. Error yang dibedakan mencakup offline, timeout, kuota, attestation, respons invalid atau layanan tidak tersedia. Jika Android sudah memilih transport live dan permintaan chat gagal, UI menampilkan pesan gangguan dan dapat mencoba ulang. Saat transport tidak aktif, dipilih `FakeChatService` dengan label demo. Resep jatuh kembali ke repositori lokal. Tidak ada pemanggilan Gemini live pada Windows. Kapasitas kuota dan ketersediaan layanan mengikuti konfigurasi Firebase/layanan saat demo. [Provider App Check](../../../lib/providers/firebase_ai_provider.dart) · [Transport](../../../lib/services/firebase_ai_transport.dart)

## Computer Vision

| Tahap | Input → output |
|---|---|
| Input | Android kamera/galeri, Windows file JPEG/PNG. Output berupa path gambar |
| Precheck | Android memanggil `MlKitFruitValidator` bila aktif. Foto yang tidak lolos menjadi `ScanUncertain`. Windows mengandalkan gate TFLite |
| Preprocess | Bytes didekode, diubah ke input RGB dan tensor CNN. Masked HSV menghasilkan fitur warna. Ambang pigmen tertentu dapat menolak gambar sebelum gate |
| Stage 1 | EfficientNet-Lite0 INT8/ImageNet memeriksa skor pisang kelas 954. Gate menolak kandidat non-pisang |
| Stage 2 | MobileNetV3Small TFLite menghasilkan embedding; embedding dan HSV diproses oleh PCA, RBF SVM, kalibrasi probabilitas dan pigmen |
| Keputusan | Confidence dan pemeriksaan tambahan dapat mengembalikan hasil meragukan. OOD similarity merupakan konfigurasi opsional dan tidak aktif pada default |
| Output | `ScanSuccess`, `ScanUncertain` atau `ScanFailure`. Hasil sukses disalin fotonya, diperkaya data buah, dan dicatat dalam riwayat |

```mermaid
flowchart LR
  I[Foto] --> V[ML Kit pada Android]
  I -->|Windows| P[Preprocess RGB dan Masked HSV]
  V --> P
  P --> G[Filter pigmen dan TFLite banana gate]
  G -->|Lolos| C[MobileNetV3 embedding + HSV]
  C --> S[PCA + RBF SVM + kalibrasi]
  S --> D[Keputusan confidence]
  D --> R[Hasil dan penyimpanan saat sukses]
  G -->|Ditolak| U[Meragukan / foto ulang]
```

Kelas model rilis mencakup `unripe`, `ripe`, `overripe`, `rotten`. Tampilan menyebut Mentah, Matang, Matang Banget, dan Busuk. Riwayat menyimpan label dan confidence serta menggabungkan probabilitas ripe dan overripe pada kolom ripe. Inferensi TFLite, preprocessing dan klasifikasi memakai isolate pada titik yang ditentukan layanan. [Scan service](../../../lib/services/on_device_scan_service.dart) · [Gate](../../../lib/services/on_device_banana_gate.dart) · [Scan notifier](../../../lib/providers/scan_notifier.dart)

| Aset | Format dan peran |
|---|---|
| `imagenet_banana_gate.tflite` | TFLite kuantisasi INT8, pemeriksaan pisang |
| `mobilenet_v3_extractor.tflite` | TFLite, ekstraksi embedding |
| `svm_pisang_meta.json` dan `svm_pisang_weights.bin` | Metadata kelas/parameter dan bobot biner untuk PCA dan SVM |
| `spk_pso_rf_model.json` | Model keputusan SPK untuk konteks saran, bukan classifier kematangan utama |
| `labels_fruit.txt` dan `labels_ripeness.txt` | Inventaris label tersedia. Pengambil keputusan produksi membaca metadata model SVM |

Pencahayaan, latar, framing, dan contoh yang berbeda dari data pelatihan memengaruhi hasil. Dataset, rincian prosedur training dan metrik validasi yang dapat ditautkan secara pasti ke artefak rilis ini **NOT PROVIDED**. Skor confidence foto dan smoke test inferensi bukan akurasi agregat. [Aset model](../../../assets/models) · [SPK provider](../../../lib/providers/recipe_gating_provider.dart)
