# WO-002A — Bukti untuk Backend dan Integrasi AI

| Bagian | File dan fungsi | Pemicu dan hasil |
|---|---|---|
| Inisialisasi Android | `lib/main.dart` `main`, `lib/providers/firebase_ai_provider.dart` `activateAndroidAppCheck` | Startup menginisialisasi Firebase dan Play Integrity. Riverpod menyambungkan transport Android setelah aktivasi. |
| Gateway dan model | `lib/services/firebase_ai_transport.dart` `FirebaseAiTransport.generate` | Transport mendapat token App Check, lalu SDK mengirim teks ke Firebase AI Logic melalui Gemini Developer API dengan `gemini-3.5-flash-lite`. |
| Chat | `lib/providers/service_providers.dart` `chatServiceProvider`, `lib/services/gemini_chat_service.dart` `GeminiChatService.send` | Kirim pesan dari chat. Chat mengirim teks dan konteks klasifikasi pisang, lalu menampilkan balasan asli atau pesan gangguan. |
| Resep | `lib/providers/recipe_gating_provider.dart` `liveRecipeGeneratorProvider`, `lib/services/gemini_recipe_service.dart` `generate` dan `parseAndValidateResponse`, `lib/services/recipe_gating_service.dart` `fetchRecipesForScan` | Pengguna membuka rekomendasi resep. JSON terstruktur divalidasi sebelum tampil. Hasil invalid atau jaringan gagal menampilkan resep lokal. Pisang busuk dihentikan sebelum permintaan AI. |
| Windows | `lib/providers/firebase_ai_provider.dart` `androidAiTransportProvider` | Windows memakai adapter lokal. Chat menampilkan **DEMO OFFLINE** dan resep memakai dataset lokal. |

```mermaid
flowchart LR
  A[Android: pesan atau rekomendasi resep] --> B[Provider Riverpod]
  B --> C[Play Integrity dan token App Check]
  C --> D[Firebase AI Logic]
  D --> E[Gemini Developer API]
  E --> F[Balasan chat atau JSON resep tervalidasi]
  C -->|Token gagal| G[Status chat dan resep lokal]
  E -->|Gangguan, kuota, atau respons invalid| G
  H[Windows] --> I[Chat demo dan resep lokal]
```

Contoh input untuk QA adalah “Bagaimana menyimpan pisang matang?” dan permintaan resep minuman dari hasil scan matang. Output tes fixture membuktikan parsing dan integrasi kode. Project Owner melaporkan Chat, Recipe live dan App Check lulus pada sesi release. Tangkapan layar runtime AI dari sesi owner belum dilampirkan. [Hasil pengujian](WO-002A_TEST_RESULTS.md)

Screenshot startup APK release tersedia di `evidence/signed-login.png`. Screenshot memperlihatkan layar masuk dan tombol Google pada emulator QA. [Screenshot startup](evidence/signed-login.png)
