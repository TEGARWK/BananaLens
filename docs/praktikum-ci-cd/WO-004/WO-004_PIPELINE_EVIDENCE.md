# Bukti pipeline CI/CD WO-004

| Workflow | Trigger dan fungsi |
|---|---|
| [`.github/workflows/quality.yml`](../../../.github/workflows/quality.yml) | Push ke `main`, PR ke `main`, atau reusable call dari distribusi. Checkout, Flutter 3.41.9, lockfile, analyzer, tes, dan summary. |
| [`.github/workflows/wo001-windows-feasibility.yml`](../../../.github/workflows/wo001-windows-feasibility.yml) | Entry workflow manual yang sudah terdaftar. Memanggil quality checks lalu menjalankan build kandidat Android dan Windows. |
| [`.github/workflows/wo003-android-signing-smoke.yml`](../../../.github/workflows/wo003-android-signing-smoke.yml) | Probe historis yang dapat dipanggil khusus dari ref WO-003. |

```mermaid
flowchart LR
  A[Push main atau PR ke main] --> Q[Quality checks tanpa signing secret]
  D[Dispatch distribusi pada ref tepercaya] --> Q
  Q -->|Distribusi dan quality lulus| AN[Ubuntu: signed APK dan verifikasi]
  Q -->|Distribusi dan quality lulus| W[Windows: native build, ZIP dan startup]
  AN --> V[Checksum dan upload terverifikasi]
  W --> V
  V --> H[Unduh ulang untuk verifikasi teknis]
```

Empat nama GitHub Actions Secrets digunakan pada step signing Android. Path keystore dibatasi ke `RUNNER_TEMP`. Windows memeriksa SQLite FFI, TFLite native, arsitektur, versi, manifest, dan startup dari hasil ekstraksi. Kontainer artefak disimpan tiga hari. Tidak ada akses signing pada quality checks atau Windows.

Run kandidat memakai ID workflow yang sudah terdaftar. GitHub dapat menampilkan label lama **WO-001 Windows feasibility** selama definisi WO-004 berada di branch fitur. Commit run dan nama job menunjukkan definisi distribusi yang dijalankan.

| Job | Durasi | Hasil |
|---|---|---|
| Quality | 2 menit 1 detik | 0 masalah analyzer dan 170/170 tes. [Log job](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/job/147468336518) |
| Android | 9 menit 16 detik | APK release, verifikasi dan upload lulus. [Log job](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/job/147469570952) |
| Windows | 7 menit 51 detik | SQLite, TFLite, build release, startup dan upload lulus. [Log job](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642/job/147469571004) |

Untuk slide praktikum, tunjukkan urutan push/PR, quality checks, build paralel, verifikasi tiap paket, dan lokasi unduhan. Gunakan run asli, log yang aman, dan metadata aktual. [GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/48063771642) · [Manifest artefak](WO-004_ARTIFACT_MANIFEST.md)
