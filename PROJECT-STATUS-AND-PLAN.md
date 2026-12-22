# GDRIVE File management — Project Status & Master Plan (`G:\My Drive`)

> **Terakhir diperbarui:** 20 Des 2026
> **Workspace Project:** `C:\Users\Raymond Giovadius\.gemini\antigravity\scratch\GDRIVE File management`
> **GitHub Repo:** `https://github.com/Raymondgio/file-management` (branch `main`)
> **Target Drive:** `G:\My Drive` (Google Drive for Desktop · akun cloud `raymondgiov@gmail.com`)

---

## 1. Checkpoint Saat Ini (Pasca Wave 1, 2, & 3)

| Metrik | Awal | Sekarang | Target Akhir |
|---|---:|---:|---:|
| **Item Top-Level `G:\My Drive`** | 197 | **139** (60 folder + 79 file) | **12** (10 utama + `_Reorg` + `_TO DELETE (review)`) |
| **Wave Selesai** | — | **Wave 1, Wave 2, Wave 3** | Wave 1–6 |

### Ringkasan Wave yang Sudah Dieksekusi
1. **Wave 1 (Hygiene & Zero-Risk Cleanup):** 38 aksi (`0` skipped, `0` failed) — memindahkan 15 folder kosong, 7 file temp/0-byte, 3 duplikat SHA-256 identik (`Medical-*.zip`, `Worksheet Digisign`, `Listing Disease.xlsx`), dan 13 folder installer/game/driver lama ke `_TO DELETE (review)\`.
   - Script: `scripts\wave-1.ps1`
2. **Wave 2 (Kerangka Target & `99 Archive`):** 48 folder kerangka dibuat (`01`–`08`, `99 Archive\Work`, `\Ventures`, `\Study`, `\Media & Personal`) + 23 aksi (`ARCHIEVE` → `99 Archive`, `NEW OIL - DATA !` → `03 Study`, dan 19 folder kerja/venture/kampus/personal lama termasuk `Rupiah Cepat` & `SeData Shareable.lnk`).
   - Script: `scripts\wave-2.ps1`
3. **Wave 3 (Aktif Non-Sensitif):** 110 aksi (`0` skipped, `0` failed) — merapikan `03 Study & Certificates`, `04 Plans & Lifestyle`, `06 Design Assets & Templates` (termasuk split `DESIGN FROMAGE`, selamatkan `Invoice.psd`, hapus copy `Isabella Beatrix`, satukan `Travail` di `99 Archive\Ventures\Design Fromage\`), `07 Ventures & Side Projects` (`Agentic AI`, `Greenlush`), dan `08 Software & Backups` (`Saved Games`).
   - Script: `scripts\wave-3.ps1`

### Log & Mekanisme Recovery
- **Log utama:** `G:\My Drive\_Reorg\reorg-log-2026-12.csv` (salinan backup: `logs\reorg-log-2026-12.csv`)
- **Rollback script:** `scripts\undo-wave.ps1` (membaca CSV log untuk restore per wave atau per filter nama file)
- **Aturan wajib:** tidak ada `Remove-Item` (semua delete hanya `Move-Item` ke `_TO DELETE (review)\<path asli>`), selalu dry run `-WhatIf` dulu → tunggu **OK** Ray → eksekusi nyata → tunggu Google Drive for Desktop selesai sync. Tidak pernah membuka/membaca isi file `[private]`.

---

## 2. Keputusan Final Ray (Sudah Ditetapkan)

1. **`CV` pribadi Ray masuk ke `02 Personal Admin\CV\`** (bukan di `01 Work & Career\Career\CV`).
   - `CV Orang lain` tetap di `01 Work & Career\Career\Other People's CVs` (`[private]`).
2. **`AXA Mandiri` mempertahankan struktur eksisting `01..06`:**
   - `Video Year End` → `01 Work & Career\AXA Mandiri\04 Events & Learning\Video Year End`
   - `Untitled spreadsheet (1).gsheet` (42.444 B cloud, `revCount=3`, 15 Okt 2026) → `01 Work & Career\AXA Mandiri\01 Projects\E-KYC\01 Business Case & Budget\`
   - File AXA Fase 5 masuk langsung ke `01 Projects`, `02 Governance & Reporting`, `03 Reference Library`, `06 Belum Terklasifikasi`.
3. **Verifikasi Cloud API (`gdrive`) yang Sudah Clear:**
   - `Rupiah Cepat shared with Edwin` & `Shared Meteor.id (Ray - Vino)` dimiliki oleh Ray (`raymondgiov@gmail.com`).
   - `MEMORIES\PHOTO\Yogyakarta Trip 2021.lnk` adalah Google Drive Shortcut aktif ke album bersama `"2021 Yogyakarta Trip"` → **jangan dihapus**.
   - `.tmp.driveupload` (5,79 GB total di `MEMORIES`, `RAY`, `INSTAGRAM`) dibuat `2021-08-11` → artefak mati sisa Backup & Sync 2021.
   - `ROPA - AI Claim (Rey.id OLVO) (2).xlsx` punya hash SHA-256 berbeda dari versi tanpa angka → **jangan dihapus otomatis**, pindahkan ke `AI Smart Claim\ROPA AI Claim\` untuk dipilih.

---

## 3. Rencana Tersisa (Wave 4 – Wave 6)

### Wave 4 — Kerja Aktif (`01 Work & Career`) & Admin Pribadi (`02 Personal Admin [private]`)
**A. `01 Work & Career`:**
- `AXA MANDIRI` → `01 Work & Career\AXA Mandiri` (`MOVE` utuh, pertahankan `01..06`)
- `Video Year End` → `01 Work & Career\AXA Mandiri\04 Events & Learning\Video Year End` (`MOVE`)
- `Dealls Mentoring Foto` → `01 Work & Career\Career\Mentoring (Dealls)` (`MOVE`)
- `Kartu Nama` → `01 Work & Career\Career\Business Cards` (`MOVE`)
- `CV Orang lain` → `01 Work & Career\Career\Other People's CVs` (`MOVE [private]`)
- `Job Seeker Offer` → `01 Work & Career\Career\Job Search` (`MERGE`)
- `ANTIGRAVITY` → `01 Work & Career\Career\Job Search\ANTIGRAVITY` (`MOVE`)
- `DRAW IO` → `01 Work & Career\Diagrams` (`MERGE`)
- `appsheet`, `Marketing`, `Contoh Gsuite Admin` → `01 Work & Career\Admin Tools\<nama>` (`MOVE`)
- `Google Form` (split berdasarkan timestamp cloud):
  - 5 file latihan `2024-08-01` → `03 Study & Certificates\Certifications\PMP\Practice\`
  - `Summary All the meeting slides related to the PDP...` (`2024-10-23`) → `01 Work & Career\AXA Mandiri\06 Belum Terklasifikasi\`
  - Folder kosong `Google Form` → `_TO DELETE (review)\Google Form`
- `NGAJAR` → `01 Work & Career\Teaching` (`MERGE`)

**B. `02 Personal Admin` `[private]`:**
- Buat `02 Personal Admin\CV\` (dan `\Old versions\`).
- **`Personal - Ray` (pecah per fungsi, bukan merge mentah):**
  - `New Joiner Docs 2024` → `01 Work & Career\AXA Mandiri\06 Belum Terklasifikasi\New Joiner Docs 2024` (`[private]`)
  - `5. NPWP.jpeg`, `Formulir Konfirmasi Pemadanan NPWP NIK 2024.*` → `02 Personal Admin\Finance & Tax\Tax\` (`[private]`)
  - `RAYMOND GIOVADIUS medical checkup AXA.pdf` → `02 Personal Admin\Health\` (`[private]`)
  - `List document.jpg` → `02 Personal Admin\ID & Legal\` (`[private]`)
  - `SBU - Raymond*`, `CB Form_Disclaimer*`, `Year-End Feedback Requests 2026` → `01 Work & Career\AXA Mandiri\02 Governance & Reporting\`
  - `Test DISC - Edited by Raymond.xls` → `01 Work & Career\Career\Assessments\`
  - `Ray Vision Board.pptx` → `04 Plans & Lifestyle\Personal Growth\`
  - `Passwords - pindahkan ke password manager` → tetap `CHECK [private]` (jangan dipindah ke folder umum sebelum Ray amankan ke password manager)
- `CAR INSURANCE` → `02 Personal Admin\Insurance & Car\Car Insurance` (`MOVE`)
- `Omoda E5 Mobil` → `02 Personal Admin\Insurance & Car\Omoda E5` (`MOVE`)
- `Surat Freja` → `02 Personal Admin\Home\Freja` (`MERGE [private]`)
- `KPR Rumah` → `02 Personal Admin\Home\KPR` (`MOVE [private]`)
- `Investment` → `02 Personal Admin\Finance & Tax\Investment` (`MERGE`)
- `IPO`, `BINANCE`, `NFT image`, `Asset Panthera dan Coin` → `02 Personal Admin\Finance & Tax\Investment\<nama>` (`MOVE`)
- `DATA` → `02 Personal Admin\Finance & Tax\Investment\DATA (tabungan & saham 2019-20)` (`MOVE`)
- `SPT`, `TAX RELATED`, `CORETAX 2026` → `02 Personal Admin\Finance & Tax\Tax\<nama>` (`MOVE [private]`)
- `Dokter   Reimburse   Kesehatan` → `02 Personal Admin\Health\Dokter Reimburse` (`MOVE [private]`)
- `Medical Check Up   health Ray` → `02 Personal Admin\Health\Medical Check Up` (`MOVE [private]`)
- `Surat ijin sakit halodoc` → `02 Personal Admin\Health\Surat ijin sakit halodoc` (`MOVE`)
- `Huawei Modem`, `Office 2019` → tetap `CHECK [private]` (kemungkinan license/password)

---

### Wave 5 — Bubarkan `RAY`, `ET CETERA`, & 79 File Lepas Top Level
**A. Bubarkan `RAY` (63 subfolder + 2 file):**
- `RAY\CV` → `02 Personal Admin\CV` (`MERGE` sesuai keputusan Ray)
- `RAY\akte lahir.jpg`, `RAY\SKCK 13 Nov.jpg`, `RAY\Photo Surat Penting Legal` → `02 Personal Admin\ID & Legal\` (`[private]`)
- `RAY\Valensia Saputra` → `02 Personal Admin\Family\Valensia Saputra` (`[private]`)
- `RAY\Pajak` → `02 Personal Admin\Finance & Tax\Tax\Pajak` (`[private]`)
- `RAY\Tagihan CC` → `02 Personal Admin\Finance & Tax\Bank & Cards\Tagihan CC` (`[private]`)
- `RAY\Bill Tagihan Telkomsel` → `02 Personal Admin\Finance & Tax\Bills\Telkomsel`
- `RAY\FREJA` → `02 Personal Admin\Home\Freja` (`MERGE [private]`)
- `RAY\Asuransi Elektronik` → `02 Personal Admin\Insurance & Car\Asuransi Elektronik 2022`
- `RAY\Surat Kontrak` (`[private]`), `RAY\Adicipta Carsami Ekakarya` → `01 Work & Career\Career\Contracts\`
- `RAY\Recommendation Letter`, `RAY\Video Perkenalan intro`, `RAY\XIAOMI PPT`, `RAY\CFX`, `RAY\EFishery`, `RAY\Job Vacancy Lowongan Kerja`, `RAY\Seminar dll`, `RAY\Liputan6`, `RAY\MAKA`, `RAY\Flow Chart` → ke subfolder `01 Work & Career\` sesuai tabel v2
- `RAY\Career` → `99 Archive\Work\Job Ads 2021-22`
- `RAY\Deeeplabs` → `99 Archive\Work\Deeeplabs` (`MERGE`)
- `RAY\GMG Freelance` → `99 Archive\Work\GMG\GMG Freelance`
- `RAY\Certificate`, `RAY\PMI`, `RAY\SG PMI`, `RAY\Google Certification Learning - Doc Template`, `RAY\Paper Research`, `RAY\Knowledge`, `RAY\SCRUM`, `RAY\PRASMUL` → ke `03 Study & Certificates\` sesuai tabel v2
- `RAY\BEASISWA`, `RAY\BEASISWA BELANDA` → `99 Archive\Study\Scholarships 2018` (`MERGE`)
- `RAY\BALI NOV 26`, `RAY\BALI 15 - 19 Nov 2026`, `RAY\LIBURAN PENANG`, `RAY\LIBURAN BANDUNG`, `RAY\ASUS ROG`, `RAY\WACOM*`, `RAY\DREAM`, `RAY\Personal Growth` → ke `04 Plans & Lifestyle\` sesuai tabel v2
- `RAY\INSTAGRAM`, `RAY\Profile Picture`, `RAY\AI Music Generate Suno` → ke `05 Media & Memories\`
- `RAY\Facebook Backup` → `99 Archive\Media & Personal\Facebook Backup 2023` (`[private]`)
- `RAY\Project Management Template and Example`, `RAY\Logo Ray` → ke `06 Design Assets & Templates\`
- `RAY\Promo Gagal` → `07 Ventures & Side Projects\Greenlush\Promo Gagal`
- `RAY\CLEVER GARDEN` → `99 Archive\Ventures\Clever Garden`
- `RAY\Internal MSI`, `RAY\WINDOWS 10 MSI`, `RAY\ERROR BPJSTKU` → `_TO DELETE (review)\RAY\...`
- **`CHECK` di dalam `RAY` (jangan dipindah):** `!!!SECRET!!!` `[private]`, `Tinder` `[private]`, `BACKUP CONTACT` `[private]`, `WINDOWS 11` `[private]`, `JSXPRO`, `List Quistionairre`, `Hitungan Makan`, `.tmp.driveupload` (tunggu Wave 6).

**B. Rapikan `ET CETERA`:**
- `ET CETERA\PAPA` → `02 Personal Admin\Family\PAPA` (`[private]`)
- `ET CETERA\Hasil Test Covid` → `02 Personal Admin\Health\Hasil Test Covid`
- `ET CETERA\CONTACT` (`Data Sponsor.xlsx`) → `99 Archive\Media & Personal\Contact & Sponsor`
- File lepas `ET CETERA`: `INTJ.png` → `Personal Growth\`, `IoT untuk Smart Garden...` → `99 Archive\Ventures\Clever Garden\`, `Smartwatch list...` → `Buying & Selling\`, `tiket pergi/pulang.pdf` → `99 Archive\Media & Personal\Trips\`; `Price List - hansel.docx` & `veritrans.jpg` → `CHECK`.

**C. 79 File Lepas di Top Level:**
- File AXA (`AMFS CX Strategic Plan*`, `Strategic Planning*`, `ROPA*` semua versi, `Intelligent OCR*`, `Medical Underwriting*`, `NBUW Project*`, `Estimasi Budget Bulanan E-KYC.gslides`, `Untitled spreadsheet (1).gsheet`) → ke subfolder `01 Work & Career\AXA Mandiri\01..02`
- `CV Raymond Giovadius v4.5.pdf` → `02 Personal Admin\CV\Old versions\`
- File karir, legal (`Passport terbaru 2023.jpg`), asuransi, KPR, sertifikat (`Copy of Template Tugas Yellow Belt.pptx` & `Raymond G. - Six Sigma.pptx` ke `Six Sigma\Drafts 2025-08-01\`), PMP practice, paper, trips, buying & selling, `Ferdie.gmap`, `ray V.jpg` → sesuai tabel v2 bagian 4 Fase 5
- `Untitled document.gdoc`, `Untitled spreadsheet.gsheet`, `MITRA TANI.xls`, `import-user-latest (1).csv`, `Question List.gsheet`, `Untitled Diagram.drawio.png`, `WhatsApp Image 2024-07-17...jpg`, `Gemini Export...gdoc` → `CHECK`
- `desktop.ini` → jangan disentuh.

---

### Wave 6 — Heavy Media (`05 Media & Memories`, ~42,6 GB) & Keputusan Final (`CHECK`)
**A. Pindahkan Media:**
- `MEMORIES` → `05 Media & Memories\MEMORIES` (`MOVE` atomik 39 GB; pastikan sync selesai)
- Buat `05 Media & Memories\MEMORIES\Photo 2022` dulu, lalu `Upload` → `...\Photo 2022\Upload Apr 2022`
- `Folder transfer` → `05 Media & Memories\MEMORIES\Folder transfer 2021`
- `Music` → `05 Media & Memories\Music` (`MOVE`)
- `BACKGROUND WALLPAPER` → `05 Media & Memories\Other\Wallpapers`
- `Restaurant Review with Feli` → `05 Media & Memories\Other\Restaurant Review` (`MOVE`), lalu merge `EVELYN - ABC COOKING` & `YOLANDA SUTRISNA` dari `Restaurant Review`, tandai `COME XIA` sebagai `CHECK`, sisa `Restaurant Review` (duplikat + kosong) → `_TO DELETE (review)`
- `SUARA` → `05 Media & Memories\Other\Voice Notes`
- `PRINT` + `Share` → `05 Media & Memories\Other\Valensia` (`MERGE`)
- `Contoh photo rambut` + `Photo Potong Rambut` → `05 Media & Memories\Other\Haircut` (`MERGE` dengan suffix untuk `IMG_6459.JPG`)

**B. Review & Cleanup Final (Setelah konfirmasi Ray):**
- `.tmp.driveupload` (5,79 GB: `MEMORIES`, `RAY` setelah keluarkan `Sim A dan C Lama.jpg`, `Instagram`) → `_TO DELETE (review)`
- `Travail_TopLevel` (62 pasang file `*(2021_06_29 03_29_30 UTC)*`) → verifikasi SHA-256 lalu duplikat ke `_TO DELETE (review)`
- `Photo Dec 2022` di `MEMORIES` (1.969 item) vs di `Bali 2022 with Cindy` (1.981 item) → diff dulu sebelum cleanup
- `IMG_E` vs original iPhone (7,7 GB), video besar (~7 GB), `autopsy-4.19.2.zip` (~1,6 GB) di `CAMPUS\SGU`, `Split Wise\*.apk` (130 MB), `Project CIST 9 May` (415 MB)
- Semua item `CHECK` (`Screenshot Temporary`, `Opal`, `ARCHIEVE\BACKUP`, `Cindy Folder`, `Passwords`, `WINDOWS 11`, `Huawei Modem`, `Office 2019`, `!!!SECRET!!!`, dll.).

---

## 4. Panduan Melanjutkan di Sesi Berikutnya
Untuk agent yang melanjutkan project ini:
1. Baca `PROJECT-STATUS-AND-PLAN.md` ini dan cek `G:\My Drive\_Reorg\reorg-log-2026-12.csv` untuk melihat wave terakhir yang sudah selesai.
2. Untuk setiap wave berikutnya (`wave-4.ps1`, `wave-5.ps1`, `wave-6.ps1`), **wajib jalankan dengan `-WhatIf` dulu**, tampilkan ringkasannya ke Ray, tunggu **"OK"**, baru eksekusi nyata dan backup log ke `logs\reorg-log-2026-12.csv`.
