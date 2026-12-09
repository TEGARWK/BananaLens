# Code Flow BananaLens

## Slide utama — satu foto menjadi riwayat

```mermaid
flowchart LR
  A[Kamera atau galeri] --> B[ScanNotifier: loading]
  B --> C[OnDeviceScanService]
  C --> D[Gate pisang + TFLite + SVM]
  D -->|Sukses| E[Simpan foto + HistoryRepository]
  E --> F[SQLite dan hasil UI]
  D -->|Meragukan atau gagal| G[Pesan dan foto ulang]
```

Narasi untuk dosen. Layar hanya mengirim path foto. Notifier menandai loading dan memanggil layanan lokal. Layanan menyaring foto, mengambil fitur dan mengembalikan prediksi. Bila hasil diterima, notifier menyalin foto dan menambahkan catatan ke riwayat. UI menampilkan hasil, sedangkan jalur meragukan meminta foto lain. Sinkronisasi metadata berjalan terpisah ketika akun dan layanan tersedia.

## Urutan pemindaian

```mermaid
sequenceDiagram
    actor U as Pengguna
    participant V as ScanScreen / WindowsScanScreen
    participant N as ScanNotifier
    participant S as OnDeviceScanService
    participant R as HistoryListNotifier / repo SQLite
    U->>V: Ambil atau pilih foto
    V->>N: scan(path)
    N-->>V: AsyncLoading
    N->>S: scan(path)
    S-->>N: ScanOutcome
    alt Hasil diterima
        N->>N: Baca data buah dan salin foto
        N->>R: add(ScanResult)
        R-->>N: Data pengguna tersimpan
        N-->>V: ScanReport sukses
    else Meragukan atau gagal
        N-->>V: ScanReport dengan status foto ulang
    end
    V-->>U: Result / umpan balik
```

| File/komponen | Langkah |
|---|---|
| [ScanScreen](../../../lib/ui/screens/scan_screen.dart) dan [WindowsScanScreen](../../../lib/ui/screens/windows_scan_screen.dart) | Kirim event kamera/galeri ke `scanProvider.notifier`. |
| [ScanNotifier](../../../lib/providers/scan_notifier.dart) | `scan` mengubah state, `_run` mengecek hasil, membaca info buah, `_persistImage`, membuat `ScanResult` dan memicu sinkronisasi tanpa menahan hasil. |
| [OnDeviceScanService](../../../lib/services/on_device_scan_service.dart) | Validasi file, ML Kit bila aktif, preprocess, gate, ekstraksi TFLite, SVM dan confidence. |
| [HistoryListNotifier](../../../lib/providers/history_providers.dart) dan [HistoryRepository](../../../lib/data/repositories/history_repository.dart) | Tambahkan UID pemilik, simpan di SQLite dan perbarui daftar. |
| [ResultScreen](../../../lib/ui/screens/result_screen.dart) dan [HistoryScreen](../../../lib/ui/screens/history_screen.dart) | Tampilkan hasil, buka detail riwayat atau lanjutan resep/chat. |

Cuplikan dari `ScanNotifier.scan`:

```dart
_pendingImagePath = imagePath;
state = const AsyncLoading();
state = await AsyncValue.guard(() => _run(imagePath));
```

## Autentikasi dan AI

- Tombol pada [AuthScreen](../../../lib/ui/screens/auth_screen.dart) memanggil [AuthNotifier.login/loginWithGoogle](../../../lib/providers/auth_providers.dart). Provider memilih Firebase Android atau akun lokal sesuai platform/inisialisasi. Profil yang berhasil masuk mengubah state dan memicu reevaluasi rute serta riwayat sesuai UID. [GoRouter](../../../lib/core/router/app_router.dart)
- [ChatScreen](../../../lib/ui/screens/chat_screen.dart) mengirim pesan ke [ChatNotifier.sendMessage](../../../lib/providers/chat_notifier.dart). Provider memilih transport Gemini atau demo. Keluaran masuk ke state percakapan dan riwayat chat lokal. Dari hasil scan, [scanRecipesProvider](../../../lib/providers/recipe_gating_provider.dart) memanggil `RecipeGatingService` untuk aturan keamanan, query AI atau resep lokal, dan hasil untuk UI. [Diagram AI dan fallback](BANANALENS_AI_AND_COMPUTER_VISION.md)
