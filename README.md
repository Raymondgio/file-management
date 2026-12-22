# GDRIVE File management

Project reorganisasi struktur `G:\My Drive` (Google Drive for Desktop) berdasarkan dokumen rencana terbaru [Antigravity-reorg-plan-G-My-Drive-v2.md](./Antigravity-reorg-plan-G-My-Drive-v2.md) (update dari [Antigravity-reorg-plan-G-My-Drive.md](./Antigravity-reorg-plan-G-My-Drive.md)).

## Ringkasan Target

- **Sumber**: `G:\My Drive` (terdeteksi 197 item di top level saat inisialisasi project)
- **Target**: 10 folder utama + `Google Meet` (tetap) + `_Reorg` (log) + `_TO DELETE (review)` (staging)
- **Eksekusi**: Bertahap dari Fase 0 s/d Fase 6 menggunakan script PowerShell (`_Reorg\phase-N.ps1`) dengan `-WhatIf` dry run terlebih dahulu sebelum eksekusi nyata di setiap checkpoint.

## Daftar Fase

- **Fase 0** – Persiapan (buat struktur folder target & file log `_Reorg\reorg-log-2026-12.csv`, cek sync Drive)
- **Fase 1** – Rumah arsip (`ARCHIEVE` → `99 Archive`)
- **Fase 2** – Folder top level (pindah utuh / merge)
- **Fase 3** – Bubarkan folder `RAY`
- **Fase 4** – Split dan merge lainnya (`DESIGN FROMAGE`, `Restaurant Review`, `ET CETERA`, dll.)
- **Fase 5** – 85 file lepas di top level
- **Fase 6** – Kandidat delete → `_TO DELETE (review)` (tanpa permanent delete)

## Status Saat Ini

- **Checkpoint terbaru:** [PROJECT-STATUS-AND-PLAN.md](./PROJECT-STATUS-AND-PLAN.md) (Wave 1, Wave 2, dan Wave 3 selesai; top-level `G:\My Drive` turun dari 197 → 139 item).
- **Siap dilanjutkan:** Wave 4 (`01 Work & Career` & `02 Personal Admin`), Wave 5 (`RAY`, `ET CETERA`, & 79 file lepas), dan Wave 6 (`05 Media & Memories` & review akhir).
