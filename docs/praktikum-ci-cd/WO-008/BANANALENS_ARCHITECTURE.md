# Arsitektur, state, navigasi, dan data

## Lapisan dan arah dependensi

| Bagian | Tanggung jawab aktual | Referensi |
|---|---|---|
| Presentasi | MaterialApp.router, layar serta widget membaca provider dan mengirim event | [app.dart](../../../lib/app.dart), [ui](../../../lib/ui) |
| Orkestrasi | Riverpod menyimpan state, memilih adapter dan menghubungkan layar ke layanan | [providers](../../../lib/providers) |
| Kontrak dan logika | `ScanService`, `AuthService`, `ChatService`, `CloudSyncService` dan kontrak repositori. Logika domain tersebar pada notifier dan service | [services](../../../lib/services), [repositories](../../../lib/data/repositories) |
| Model dan data | `ScanOutcome`, `ScanReport`, `ScanResult`, `UserProfile`, `Recipe` dan implementasi repositori SQLite serta file | [models](../../../lib/data/models), [AppDatabase](../../../lib/data/sources/app_database.dart) |
| Bootstrap dan adapter | `ProviderScope` dan override status App Check. Provider memilih adapter menurut target dan status Firebase | [main.dart](../../../lib/main.dart), [service_providers.dart](../../../lib/providers/service_providers.dart) |

Struktur ini menerapkan Clean Architecture ringan. Kontrak dan implementasi bisa berada dalam satu file, model ada di `data/models`, dan orkestrasi scan berada di notifier. Repo tidak memiliki direktori domain atau kelas use case tersendiri untuk alur ini.

```mermaid
flowchart LR
  UI[Flutter screens] --> P[Riverpod providers dan notifier]
  P --> S[Kontrak layanan dan logika]
  P --> R[Kontrak repositori]
  S --> A[Adapter platform]
  R --> D[AppDatabase dan file lokal]
  A --> CV[Inferensi lokal]
  A --> F[Firebase pada Android]
```

## State dan navigasi

| Contoh | Alur state hingga UI |
|---|---|
| [ScanNotifier.scan](../../../lib/providers/scan_notifier.dart) | `AsyncLoading`, kemudian `AsyncValue.guard` mengirim hasil `ScanReport` atau error. `ScanReport.outcome` juga dapat membawa hasil gagal atau meragukan. Layar menampilkan status dan membuka hasil. |
| [AuthNotifier](../../../lib/providers/auth_providers.dart) | `AsyncNotifier<UserProfile?>`. Mulai operasi dalam loading, berhasil menjadi `AsyncData(user)`, logout menjadi null. Pada kegagalan login, state sebelumnya dipulihkan dan exception diteruskan untuk umpan balik UI. |
| [HistoryListNotifier](../../../lib/providers/history_providers.dart) | Membaca riwayat sesuai UID. Perubahan akun memuat daftar baru. Setelah insert, hapus atau favorit, daftar dimuat ulang. Koleksi kosong menghasilkan empty state. |
| [ChatNotifier.sendMessage](../../../lib/providers/chat_notifier.dart) dan [scanRecipesProvider](../../../lib/providers/recipe_gating_provider.dart) | Chat menyimpan pesan, status loading, respons atau error dalam `ChatState`; resep dibaca lewat `FutureProvider.autoDispose`, dengan loading dan hasil lokal atau hasil Gemini. |

[GoRouter](../../../lib/core/router/app_router.dart) berjalan melalui `appRouterProvider` dan memakai state auth/onboarding untuk redirect. Shell mencakup Beranda, Chat, Pindai, Riwayat, Profil. Rute tambahan mencakup splash, onboarding, auth, hasil, detail riwayat dan resep. Penjagaan rute UI berbeda dari kontrol akses Firebase.

```mermaid
flowchart LR
  Event[Event UI] --> N[Notifier]
  N --> L[Loading]
  L --> S[Service atau repositori]
  S --> D[Data / kosong]
  S --> E[Error atau hasil meragukan]
  D --> UI[Render ulang]
  E --> UI
  Auth[Perubahan autentikasi] --> Router[Refresh GoRouter / redirect]
```

## Backend dan penyimpanan

| Area | Android | Windows |
|---|---|---|
| Auth | `FirebaseAuthService` memakai Firebase Auth dan Google Sign-In. Metadata profil lokal memakai SharedPreferences | `LocalAuthService` memakai SharedPreferences untuk akun, verifikasi password dan sesi |
| Riwayat | `fruitlens.db` schema 5, direktori privat database aplikasi, foto di direktori dokumen `scans` | SQLite FFI schema 5, `%APPDATA%\TEGARWK\BananaLens` untuk database, konfigurasi dan subfolder `scans` |
| Cloud | `users/{uid}` untuk profil dan `users/{uid}/scans/{docId}` untuk metadata hasil | `NoOpCloudSyncService` |
| AI | Firebase AI Logic dan token App Check Play Integrity pada jalur yang didukung | Demo chat dan resep lokal |

```mermaid
flowchart LR
  P[Provider] --> A[Firebase Auth Android]
  A --> U[UID]
  U --> R[History dan SQLite per UID]
  R --> F[Firestore users / UID / scans]
  P --> AI[Firebase AI Logic dan App Check Android]
  P --> W[Windows akun lokal dan SQLite FFI]
```

[FirestoreSyncService](../../../lib/services/firestore_sync_service.dart) mengirim profil dan metadata hasil baru dari riwayat lokal yang belum sinkron. Dokumen membawa `image_path` sebagai referensi string, sehingga pembacaan Firestore pada perangkat lain tidak memulihkan file gambar lokal. History membaca balik metadata dan menghindari duplikasi saat waktu hasil sudah ada. Akun atau sesi tidak memiliki tabel SQLite.

```mermaid
erDiagram
    fruits ||--o{ recipes : fruit_id
    fruits {
      TEXT label PK
      TEXT name_id
      REAL calories
    }
    recipes {
      INTEGER id PK
      TEXT fruit_id FK
      TEXT ripeness_bucket
      TEXT name
    }
    scan_results {
      INTEGER id PK
      TEXT user_id
      TEXT image_path
      TEXT ripeness_label
      REAL confidence
    }
```

| Tabel | Data utama dalam schema 5 |
|---|---|
| `scan_results` | ID, user_id, image_path, fruit_label, ripeness_label, confidence, created_at, is_favorite, synced, dan probabilitas kolom unripe/ripe/rotten. `user_id` dan `fruit_label` berupa nilai logis tanpa foreign key SQLite. |
| `fruits` | Label, nama, kalori, karbohidrat, gula, serat, vitamin, manfaat, tips simpan, catatan alergi dan flag edible_when_unripe. |
| `recipes` | ID, fruit_id, bucket, nama, tipe, bahan, langkah, safety_notes, is_reviewed, prep_time, difficulty dan timestamp. `fruit_id` merujuk `fruits.label` dengan ON DELETE CASCADE. |

`AppDatabase` mengaktifkan foreign keys, membuka atau memigrasikan database bila dibutuhkan, dan melakukan seed dari aset JSON. v1.0.0 dan v1.0.1 sama-sama schema 5. [Schema aktual](../../../lib/data/sources/app_database.dart) · [Matriks update](../WO-007/WO-007_VERSION_COMPARISON.md)
