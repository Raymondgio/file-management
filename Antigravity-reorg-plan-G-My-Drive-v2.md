# Rencana Reorganisasi `G:\My Drive` – v2 (Depth-2 Audit & Expert Recommendations)

> **Diperbarui:** 11 Des 2026 (dari audit kedalaman 2 level `G:\My Drive\xxx\xxx` + verifikasi Google Drive Cloud API `gdrive` untuk akun `raymondgiov@gmail.com`).
> **Lokasi target:** `G:\My Drive\` (197 item lokal = 196 item cloud + `desktop.ini`; Google Drive for Desktop `GoogleDriveFS` aktif; Quota cloud: 194,9 GB / 402,0 GB, Trash: 70,8 MB).

---

## 0. Cara Kerja di Antigravity (Untuk Agent)

- Kerjakan lewat terminal **PowerShell**. Untuk setiap fase, tulis satu script `_Reorg\phase-N.ps1` berisi semua aksi fase itu, memakai `Move-Item -LiteralPath` (banyak nama folder berisi `[ ]`, `!`, `&`, dan spasi ganda).
- Jalankan script dulu dengan `-WhatIf` sebagai dry run, tampilkan hasilnya ke Ray, dan **tunggu OK** sebelum menjalankan tanpa `-WhatIf`.
- Script harus menulis setiap aksi ke log CSV `_Reorg\reorg-log-2026-12.csv` (kolom: `time, phase, action, before, after, result`) dan lanjut ke baris berikutnya jika satu baris gagal (`try/catch`), bukan berhenti.
- **Jangan pakai `Remove-Item` sama sekali.** Semua `DELETE` berarti `Move-Item` ke `_TO DELETE (review)\<path asli>`.
- **Jangan buka, baca, upload, atau share** isi file yang ditandai `[private]`.
- **Jangan sentuh:** `desktop.ini`, folder `Google Meet`, dan isi `.gdoc/.gsheet/.gslides/.gmap` (boleh dipindah sebagai file, jangan diedit atau dihapus isinya).
- **Baris `CHECK`** = jangan dipindah dulu; masukkan ke daftar keputusan Ray.
- **Tunggu sync Google Drive for Desktop** selesai (ikon tray tidak berputar / tidak ada pending upload) di setiap checkpoint sebelum lanjut ke fase berikutnya.

---

## 1. Temuan Penting dari Audit Level 2 (`G:\My Drive\xxx\xxx`)

Audit 1 level lebih dalam menemukan beberapa salah klasifikasi, duplikat baru, file 0-byte, dan struktur eksisting yang sebelumnya tidak terlihat di top level:

### A. Koreksi Salah Klasifikasi
1. **`Video Year End` bukan personal media — ini project kerja AXA Mandiri.**
   - Isi: `COO_Video_Generation_For_Engagement_Event.mp4`, `COO_Year_End_Engagement_Video_Creation1 Final Sprint.mp4`, `Thailand Digital Mirna COO.mp4`, `Mirna Video Year End.prproj`, `Adobe Premiere Pro...`.
   - **Perubahan:** Pindahkan dari `05 Media & Memories\Other\Video Projects` ke `01 Work & Career\AXA Mandiri\04 Events & Learning\Video Year End` (atau ke `_Review - Arsip ZIP & Render Video` di dalam `AXA Mandiri` jika hanya draft render).
2. **`AXA MANDIRI` sudah punya struktur `01..06` + `_Reorg` yang rapi.**
   - Isi top level `AXA MANDIRI`: `01 Projects` (`E-KYC`, `NBUW Orchestrator & AI Simple Case`, `Data & Operations Analytics`, `Customer Service 4.0-5.0 (BPO)`, `AI Smart Claim`, `Digisign Doc Understanding & Fraud Detection`), `02 Governance & Reporting` (`Strat Plan 2024`, `Strat Plan 2025-2026`, `Opex`, `Monthly COO Report`, `COO Forum`, `Townhall 2026`, `X0 2026 Submission`, `PMO`), `03 Reference Library`, `04 Events & Learning`, `05 Closed Initiatives`, `06 Belum Terklasifikasi`, `_Duplikat - Review lalu Hapus`, `_Reorg`, `_Review - Arsip ZIP & Render Video`.
   - **Perubahan:** File AXA Mandiri dari Fase 5 sebaiknya masuk ke subfolder `01 Projects` / `02 Governance & Reporting` / `03 Reference Library` yang sudah ada, **bukan** ditumpuk di root `01 Work & Career\AXA Mandiri\`.
3. **`Personal - Ray` terlalu beragam untuk di-`MERGE` mentah ke root `02 Personal Admin`.**
   - Isi: `New Joiner Docs 2024` (32 file onboarding AXA Mandiri: PKWTT, Lembar Pernyataan, BPJS, KK, Passport, Transkrip MIT), `5. NPWP.jpeg`, `Formulir Konfirmasi Pemadanan NPWP NIK 2024`, `RAYMOND GIOVADIUS medical checkup AXA.pdf`, `Ray Vision Board.pptx`, `SBU - Raymond - Ops Planning Specialist`, `Test DISC - Edited by Raymond.xls`, `Year-End Feedback Requests 2026`, dan `Passwords - pindahkan ke password manager`.
   - **Perubahan:** Pecah per fungsi ke `01 Work & Career\AXA Mandiri\`, `01 Work & Career\Career\Assessments\`, `02 Personal Admin\ID & Legal\`, `02 Personal Admin\Health\`, dan `04 Plans & Lifestyle\Personal Growth\`.
4. **`Travail` terbelah dua tempat + punya 62 pasang duplikat Windows File History.**
   - `G:\My Drive\Travail` (124 file, 26,38 MB) di v1 masuk ke `99 Archive\Media & Personal\Travail 2014-15`, sedangkan `DESIGN FROMAGE\TRAVAIL` (91 item, 155,1 MB) masuk ke `99 Archive\Ventures\Design Fromage`. Keduanya adalah brand/venture yang sama.
   - Di dalam `Travail` (top level), hampir semua file berpasangan identik byte-size antara `<nama>.jpg` dan `<nama> (2021_06_29 03_29_30 UTC).jpg` (62 file duplikat timestamp UTC).
   - **Perubahan:** Satukan ke `99 Archive\Ventures\Design Fromage\Travail`, dan pindahkan 62 file `*(2021_06_29 03_29_30 UTC)*` (setelah verifikasi nama + ukuran + konten) ke `_TO DELETE (review)`.
5. **`ET CETERA` (7 file lepas + `CONTACT`) sekarang jelas isinya:**
   - `ET CETERA\CONTACT` berisi `Data Sponsor.xlsx` → lebih cocok ke `99 Archive\Study\CAMPUS` atau `99 Archive\Media & Personal\Contact & Sponsor` (bukan `99 Archive\Work\Contact 2014`).
   - File lepas `ET CETERA`: `INTJ.png` (`Personal Growth`), `IoT untuk Smart Garden dan Specs Tanaman.gsheet` (`99 Archive\Ventures\Clever Garden`), `Smartwatch list untuk Lioniiswanda.gsheet` (`04 Plans & Lifestyle\Buying & Selling`), `tiket pergi.pdf` & `tiket pulang.pdf` (`99 Archive\Media & Personal\Trips`), `Price List - hansel.docx` & `veritrans.jpg` (`CHECK`).
6. **`DESIGN FROMAGE\GAMBAR JALANAN` (10 file):**
   - Berisi asset rambu/persimpangan (`Stop.png`, `per3an.png`, `per4an.png`, `lurus.png`, `belok1.png`, `belok2.png`, `letter U.png`, `PSD nya jalanan.psd`) + 1 file nyasar `BP Report 2019 v3.pptx`.
   - **Perubahan:** Asset gambar masuk `06 Design Assets & Templates\Logos & Stock\Icons Jalanan`, sedangkan `BP Report 2019 v3.pptx` masuk `CHECK` / `99 Archive\Work\`.
7. **`Google Form` + file prompt `.gsheet` (terbukti lewat timestamp cloud):**
   - 5 file di `Google Form\` (`Please fill...`, `Please help to fill the WBS Excel...`) dibuat pada **`2024-08-01T08:42–08:53Z`**, satu sesi tepat 30 menit setelah `Please create Develop Stakeholder Register...` & `give the name for all roles...` (`2024-08-01T08:12–08:25Z`). Jadi ini **sesi latihan PMP/PM tanggal 1 Agt 2024**, bukan `Admin Tools` kantor.
   - Pengecualian: `Summary All the meeting slides related to the PDP...` (`2024-10-23`, `2.676 B`) adalah catatan PDP Oktober 2024.
   - **Perubahan:** 5 `.gsheet` latihan PM/PMP dipindah ke `03 Study & Certificates\Certifications\PMP\Practice\`; file PDP ke `01 Work & Career\AXA Mandiri\06 Belum Terklasifikasi\` (atau `Admin Tools`).
8. **`Opal` (2 file tanpa ekstensi: `Untitled`, `Quiz Builder`)**:
   - Kemungkinan export experiment/app AI (Google Opal). Saran: pindahkan ke `07 Ventures & Side Projects\Agentic AI\Opal` atau tetap `CHECK`.

### B. Duplikat & File Bermasalah Baru yang Ditemukan di Level 2
1. **File top-level yang sudah ada di dalam `AXA MANDIRI`:**
   - `Worksheet in Business_Case_-_Digisign__Document_Understanding_and_Fraud_Detection_X1_-_Fully_Approved.xlsx` (98.661 B) → **identik byte-size** dengan file di `AXA MANDIRI\01 Projects\Digisign Doc Understanding & Fraud Detection\01 Business Case & Budget\`.
   - `Listing Disease.xlsx` (68.097 B) → **identik byte-size** dengan file di `AXA MANDIRI\03 Reference Library\BRE Medical Underwriting Guide (Dok Sigit)\Listing Disease.xlsx` (dan juga ada di `AXA MANDIRI\_Duplikat - Review lalu Hapus\Other\`).
   - `Estimasi Budget Bulanan E-KYC (POS & New Business).gslides` → versi Google Slides dari `.pptx` yang sudah ada di `AXA MANDIRI\01 Projects\E-KYC\01 Business Case & Budget\`.
2. **`Isabella Beatrix Designer` (top-level vs `Designer\Isabella Beatrix Designer`):**
   - Top-level punya `Invoice.psd` (3 MB) yang tidak ada di `Designer\Isabella Beatrix Designer`; sebaliknya `Designer\Isabella Beatrix Designer` punya `Invoice.zip` (1,69 MB). Sisanya identik (`Invoice/`, `Sen/`, `Sen.zip`, `Invoice.png`, `Invoice2.png`, `Screenshot_1,3,4,5,6.png`).
   - **Perubahan:** Pindahkan `Invoice.psd` ke `06 Design Assets & Templates\Designers\Isabella Beatrix Designer\` sebelum memindahkan sisa folder top-level ke `_TO DELETE (review)`.
3. **File 0-byte (korup/kosong) yang aman masuk `_TO DELETE (review)`:**
   - `CAR INSURANCE\Zurich dari Rama 2.pdf` (0 B — versi normalnya ada di `zurich 3.pdf` & `Zurich dari Rama.pdf`, keduanya 230.375 B)
   - `Investment\New_Formulir_Pindah_Efek_2022.pdf` (0 B)
   - `RGA\debug.log` (0 B)
   - `Agentic AI\New Text Document.txt` (0 B)
   - `appsheet\data\ProjectTracker-971392414\empty.txt` (0 B)
   - `Sin Of Solar Empire Mod\Guide.txt` (0 B)
4. **Google Drive shortcut (bukan shortcut Windows mati!):**
   - `MEMORIES\PHOTO\Yogyakarta Trip 2021.lnk` → di Drive cloud ternyata adalah **Google Drive Shortcut** ke shared folder `"2021 Yogyakarta Trip"` (milik `antoniousnick@gmail.com`). **Jangan dihapus** — biarkan tetap di dalam `MEMORIES\PHOTO\`.
   - `SeData Shareable.lnk` → di Drive cloud merupakan **Google Drive Shortcut** (`id: 1DoAywV7vL1Teo3k3bgUXX86S4oMcqpM`) menuju folder shared `SeData Shareable` (`0B-m-JnBHRnCydUVjdW5fa1REaDA`, milik `sedatadigital@gmail.com`, modifikasi 2016–2018, isi: `ALPHA AGRO`, `HTII`, `MYRTLE`, `MOU DAN SURAT PENTING`, `DESIGN`). Pindahkan shortcut ke `99 Archive\Ventures\` (atau `CHECK`).
5. **Verifikasi Cloud API (`gdrive`), Revisions & SHA-256 terhadap item `CHECK` & duplikat:**
   - `Rupiah Cepat shared with Edwin` (root `18oBmS2Qq9JJRmDQOae-GCPYJes2vJtSV`) **owner-nya adalah Ray sendiri (`raymondgiov@gmail.com`)** dengan `edwinkufi@gmail.com` sebagai `writer`. Aman dipindah ke `99 Archive\Work\Rupiah Cepat`. (`Shared Meteor.id (Ray - Vino)` juga milik Ray dengan `vinclay@gmail.com` sebagai `writer`).
   - `.tmp.driveupload` (3 folder: `MEMORIES`, `RAY`, `INSTAGRAM` = 5,79 GB): Di cloud ketiganya dibuat **`2021-08-11T03:37–03:38Z`** — terbukti artefak mati sisa migrasi Backup & Sync 2021, **bukan** upload yang tertunda hari ini.
   - `Travail` UTC duplicates (`1 (2021_06_29 03_29_30 UTC).jpg`): Di cloud `created=2021-07-05`, `mod=2015-03-05`, `revCount=1` — terbukti backup Windows File History 2021 atas foto 2015.
   - `AMFS CX Strategic Plan` (2 `.gslides`): `1u5cb...` (`430.930 B`, `2026-08-19T12:02:12Z`) lebih baru 2 menit dari `1VAYm...` (`430.931 B`, `12:00:35Z`); keduanya `revCount=1`.
   - `Estimasi Budget Bulanan E-KYC`: `.pptx` di `AXA MANDIRI` (`71.328 B`, `mod=2026-10-15T09:31:09Z`) **4 menit lebih baru** dari `.gslides` top level (`14.311 B`, `09:27:13Z`).
   - `ROPA - AI Claim (Rey.id OLVO)` (8 file): Seluruhnya dibuat berurutan dalam 10 menit pada `2026-10-08T08:29–08:39Z` (`revCount=1`); `.xlsx` paling besar `11.774 B` (`08:37:07Z`), `.gsheet` paling besar `4.901 B` (`08:37:25Z`), dan SHA-256 `ROPA (2).xlsx` berbeda meski sama-sama `8.926 B` → pindahkan semua ke `ROPA AI Claim\` untuk dipilih versi finalnya.
   - `Worksheet in Business_Case_-_Digisign...xlsx` (98.661 B), `Listing Disease.xlsx` (68.097 B), dan `Medical-20261014T075307Z-1-001.zip` (77.284.149 B) → di `AXA MANDIRI` di-upload ulang pada `2026-12-05T05:45Z` dengan `revCount=1` dan **SHA-256 100% identik (`MATCH=True`)** → copy top-level aman masuk `_TO DELETE (review)`.
   - `Employment Application Form Stealth`: versi top-level (`187.329 B`, `mod=2024-05-20T08:47:47Z`) **2 jam lebih baru & 5,5x lebih besar** daripada copy di `Marketing\` (`34.066 B`, `06:50:25Z`, template awal).
   - `Six Sigma / Yellow Belt`: `Raymond G. - Yellow Belt.pptx` (`1.352.829 B`, `mod=2025-08-03`) **2 hari lebih baru** (versi final) dibanding `Copy of Template Tugas Yellow Belt.pptx` & `Raymond G. - Six Sigma.pptx` (`2025-08-01`).
   - `Bali 2022 with Cindy` vs `Photo Dec 2022`: Di cloud ada **2 folder `Photo Dec 2022`**: `MEMORIES\Photo Dec 2022` (`created=2023-01-30`, **1.969 item**) vs `Bali 2022 with Cindy\Photo Dec 2022` (`created=2023-01-28`, **1.981 item** — lebih awal 2 hari & lebih banyak 12 item) → jangan dihapus sebelum diff isi.
   - `ASTRA\CIST 18 Des` vs `Project CIST 9 May`: `CIST 18 Des` (`created=2019-12-17`, 53 item, berisi `MoM Meeting Besar CIST dan AAB.xlsx` Des 2019) **7 bulan lebih baru** dari `Project CIST 9 May` (`created=2019-05-09`, 53 item, isi file 2016–2018); keduanya masih mengandung file lock `~$161018-CIST...`.
   - `Untitled spreadsheet (1)` (`1olMQ...`, `2026-10-15T09:06–09:19Z`) berukuran cloud `42.444 B` dengan **`revCount=3`** (diedit aktif pada hari yang sama dengan `Estimasi Budget Bulanan E-KYC`), sedangkan `Untitled spreadsheet` (2023-05-10, `1.024 B`) & `Untitled document` (2023-01-25, `1.024 B`) adalah file kosong/awal.

### C. Bug Urutan Eksekusi di Rencana v1 (Sudah Diperbaiki di v2)
- **Fase 1:** Pembuatan `99 Archive\Work`, `\Ventures`, `\Study`, `\Media & Personal` harus dilakukan **sebelum** memindahkan `Business Kepiting` dan `PT KARYA` ke dalamnya.
- **Fase 2:** `05 Media & Memories\MEMORIES\Photo 2022` belum ada di dalam `MEMORIES` — harus dibuat dulu sebelum memindahkan `Upload` ke `...\Photo 2022\Upload Apr 2022`.

---

## 2. Rekomendasi Expert (File Architecture & Drive Governance)

1. **Hormati struktur `01..06` milik `AXA MANDIRI`**: Jadikan `01 Work & Career\AXA Mandiri\` langsung berisi `01 Projects`, `02 Governance & Reporting`, `03 Reference Library`, `04 Events & Learning`, `05 Closed Initiatives`, `06 Belum Terklasifikasi` — jangan menambah folder yatim di root `AXA Mandiri\`.
2. **Buat "Career Survival Kit" di `01 Work & Career\Career\Contracts\`**: Saat ini Offer Letter, Paklaring/Surat Keterangan Kerja, dan Surat Pengunduran Diri tersebar di `99 Archive\Work\DEEEPLABS`, `RGA\Offer Letter`, `GMG`, `Rupiah Cepat`, dan `Personal - Ray\New Joiner Docs 2024`. Simpan salinan dokumen legal karir utama di `Career\Contracts\` agar mudah dicari saat background check, sementara file operasional kantor lama tetap di `99 Archive\Work\`.
3. **Pisahkan `[private]` secara ketat**: Jangan biarkan dokumen identitas (`NPWP`, `KK`, `Passport`, `Akte`, `SKCK`) atau `MCU` tercampur di folder kerja/karir (`Personal - Ray` atau `RAY\CV`). Semua dokumen identitas/pajak/medis wajib mendarat langsung ke subfolder `02 Personal Admin [private]`.
4. **Hati-hati dengan Shared Folder (`Rupiah Cepat shared with Edwin`, `METEOR.ID\Shared Meteor.id`)**: Google Drive for Desktop memindahkan shortcut/folder lokal, tetapi kalau folder tersebut dimiliki oleh akun lain (bukan Ray), memindahkannya bisa gagal atau hanya memindah tampilan di sisi Ray. Cek dulu kepemilikan di Google Drive web sebelum dieksekusi.
5. **Jaga kedalaman maksimal 3–4 level dan penamaan konsisten**: Hilangkan tanda baca berlebih (`!!!`, spasi ganda) saat memindahkan/rename folder target (`CAMPUS!!!` → `CAMPUS`, `Dokter   Reimburse   Kesehatan` → `Dokter Reimburse`).
6. **Pertimbangkan cleanup `.tmp.driveupload` (5,7 GB) dan duplikat foto setelah fase struktur selesai**: Jangan mencampur migrasi struktur dengan deduplikasi besar-besaran agar risiko error kecil dan mudah di-rollback via log CSV.

---

## 3. Struktur Target (`AFTER`) – Disempurnakan

```text
G:\My Drive
├── 01 Work & Career
│   ├── AXA Mandiri                    (mempertahankan 01..06 eksisting + Video Year End + file Fase 5 terklasifikasi)
│   ├── Career
│   │   ├── Contracts                  (PKWTT, Offer Letters, Paklaring, Consent)
│   │   ├── Recommendation Letters
│   │   ├── Business Cards
│   │   ├── Mentoring (Dealls)
│   │   ├── Media & Speaking
│   │   ├── Intro Videos
│   │   ├── Job Search
│   │   ├── Assessments
│   │   └── Other People's CVs         [private]
│   ├── Diagrams
│   ├── Admin Tools                    (appsheet, Marketing, Contoh Gsuite Admin, Prompt Sheets)
│   └── Teaching
├── 02 Personal Admin                  [private]
│   ├── CV                             (CV pribadi Ray, Old versions, SGU Transkrip)
│   ├── ID & Legal                     (KTP, Passport, Akte, SKCK, KK, NPWP)
│   ├── Finance & Tax
│   │   ├── Tax                        (SPT, CORETAX 2026, TAX RELATED, Pajak, Pemadanan NPWP)
│   │   ├── Investment                 (IPO, BINANCE, NFT image, Asset Panthera, DATA, FOREX/Investment)
│   │   ├── Bank & Cards               (Tagihan CC)
│   │   └── Bills                      (Telkomsel)
│   ├── Health                         (Dokter Reimburse, Medical Check Up, Halodoc, Hasil Test Covid)
│   ├── Insurance & Car                (Car Insurance, Omoda E5, Asuransi Elektronik)
│   ├── Home                           (Freja, KPR)
│   └── Family                         (Valensia Saputra, PAPA, Hitungan Papa)
├── 03 Study & Certificates
│   ├── Certifications                 (PMP, Six Sigma, RevoU TDAI, Google PM, Microsoft, AML, Certificates)
│   ├── Courses & Research             (Scrum, Mandarin, Ebooks, Papers, Knowledge, Data Science)
│   └── Prasmul & UPH
├── 04 Plans & Lifestyle
│   ├── Trips
│   ├── Buying & Selling
│   ├── Personal Growth
│   └── Maps & Recipes
├── 05 Media & Memories
│   ├── MEMORIES
│   ├── Profile & Social
│   ├── Music
│   └── Other                          (Wallpapers, Restaurant Review, Voice Notes, Haircut, Valensia)
├── 06 Design Assets & Templates
│   ├── Templates                      (Templates, PPT Examples, PM Templates)
│   ├── Fonts & Icons                  (Fonts, Flaticon)
│   ├── Mockups & Backgrounds
│   ├── Logos & Stock                  (Stock Photos, KELFIN LIUS, Logo Ray, Aset Gambar, Icons Jalanan)
│   └── Designers                      (Isabella Beatrix Designer)
├── 07 Ventures & Side Projects
│   ├── Agentic AI                     (termasuk Opal jika bukan archive)
│   └── Greenlush
├── 08 Software & Backups
├── Google Meet                        (tidak dipindah)
├── 99 Archive                         (rename dari ARCHIEVE)
│   ├── Work                           (Astra, Deeeplabs, GMG, Metromobile, RGA, Freeport, HTII, Slash, PT KARYA, Rupiah Cepat*, Assessments)
│   ├── Ventures                       (Design Fromage + Travail, Business Kepiting, Knoowly, Meteor.id, Kombucha, Plastik Alpha, Eannovate, Clever Garden)
│   ├── Study                          (CAMPUS, Scholarships 2018, PKM 2022)
│   └── Media & Personal               (Facebook Backup 2023, Forex 2016, Receipts 2020, Contact & Sponsor, Trips Archive)
├── _Reorg                             (script & log CSV)
└── _TO DELETE (review)                (staging; tidak ada permanent delete)
```

---

## 4. Mapping Per Fase (Revisi v2)

Legenda: `MOVE` · `MERGE` · `RENAME` · `DELETE` (move ke `_TO DELETE (review)\<path asli>`) · `CHECK` (tunggu keputusan Ray).

### Fase 0 – Persiapan
1. Buat struktur folder target: `01 Work & Career` s/d `08 Software & Backups` beserta seluruh subfolder bagian 3, `_Reorg`, dan `_TO DELETE (review)`.
2. Pastikan Google Drive for Desktop (`GoogleDriveFS`) dalam kondisi idle / selesai sync.
3. Buat `_Reorg\reorg-log-2026-12.csv`.
- **Checkpoint: dry run `-WhatIf` → tunggu OK Ray.**

### Fase 1 – Rumah Arsip (`ARCHIEVE` → `99 Archive`)
| Urutan | Before | After | Aksi |
|---|---|---|---|
| 1.1 | `ARCHIEVE\NEW OIL - DATA !` | `03 Study & Certificates\Courses & Research\NEW OIL - DATA !` | MOVE |
| 1.2 | `ARCHIEVE\BACKUP` | – | CHECK (isi campuran: PSA Deeeplabs, slide TANGO PMO, SC Go Live, All CV, Thesis Proposal, nova launcher backup) |
| 1.3 | `ARCHIEVE\Cindy Folder` | – | CHECK [private] |
| 1.4 | `ARCHIEVE` | `99 Archive` | RENAME |
| 1.5 | (baru) | `99 Archive\Work`, `99 Archive\Ventures`, `99 Archive\Study`, `99 Archive\Media & Personal` | Buat folder **(wajib sebelum 1.6 & 1.7)** |
| 1.6 | `99 Archive\Business Kepiting` | `99 Archive\Ventures\Business Kepiting` | MOVE |
| 1.7 | `99 Archive\PT KARYA` | `99 Archive\Work\PT KARYA` | MOVE |
- **Checkpoint.**

### Fase 2 – Folder Top Level (Pindah Utuh & Pecah `Personal - Ray`)
Semua pemetaan folder top level dari v1 tetap berlaku, dengan **koreksi hasil audit level 2**:

| Before | After (Revisi v2) | Aksi & Catatan |
|---|---|---|
| `Video Year End` | `01 Work & Career\AXA Mandiri\04 Events & Learning\Video Year End` | **DIPINDAHKAN DARI MEDIA** (project COO/Mirna/Thailand AXA) |
| `Google Form` (5 file latihan 2024-08-01) | `03 Study & Certificates\Certifications\PMP\Practice\` | Timestamp cloud `2024-08-01T08:42–08:53Z` — satu sesi latihan PM dengan `Please create...` & `give the name...` |
| `Google Form\Summary All the meeting slides related to the PDP...` | `01 Work & Career\AXA Mandiri\06 Belum Terklasifikasi\` | Dibuat `2024-10-23`, catatan PDP; setelah kosong `Google Form` → Fase 6 (`_TO DELETE`) |
| `Personal - Ray\New Joiner Docs 2024` | `01 Work & Career\AXA Mandiri\06 Belum Terklasifikasi\New Joiner Docs 2024` | MOVE `[private]` (berisi PKWTT, Lembar Pernyataan, form karyawan AXA) |
| `Personal - Ray\Passwords - pindahkan ke password manager` | – | CHECK `[private]` (`password.txt`, `password aug 25.txt`) |
| `Personal - Ray\5. NPWP.jpeg`, `Formulir Konfirmasi Pemadanan NPWP NIK 2024.*` | `02 Personal Admin\Finance & Tax\Tax\` | MOVE `[private]` |
| `Personal - Ray\RAYMOND GIOVADIUS medical checkup AXA.pdf` | `02 Personal Admin\Health\` | MOVE `[private]` |
| `Personal - Ray\SBU - Raymond*`, `CB Form_Disclaimer*`, `Year-End Feedback Requests 2026` | `01 Work & Career\AXA Mandiri\02 Governance & Reporting\` (atau folder `Career\Contracts`) | MOVE `[private]` |
| `Personal - Ray\Test DISC - Edited by Raymond.xls` | `01 Work & Career\Career\Assessments\` | MOVE |
| `Personal - Ray\Ray Vision Board.pptx` | `04 Plans & Lifestyle\Personal Growth\` | MOVE |
| `Personal - Ray\List document.jpg` | `02 Personal Admin\ID & Legal\` | MOVE `[private]` |
| `Personal - Ray` (setelah kosong) | – | Fase 6 (DELETE jika sudah kosong) |
| `Upload` | `05 Media & Memories\MEMORIES\Photo 2022\Upload Apr 2022` | Buat dulu folder `Photo 2022` sebelum MOVE |
| `Travail` | `99 Archive\Ventures\Design Fromage\Travail` | Satukan dengan `DESIGN FROMAGE\TRAVAIL`; 62 duplikat `*(2021_06_29 03_29_30 UTC)*` → Fase 6 (DELETE setelah verifikasi) |
| `Photo Potong Rambut` + `Contoh photo rambut` | `05 Media & Memories\Other\Haircut` | MERGE tanpa overwrite (`IMG_6459` beda ukuran → suffix ` (from Photo Potong Rambut)`) |
| `Rupiah Cepat shared with Edwin` | `99 Archive\Work\Rupiah Cepat` | MOVE `[private]` — **owner terverifikasi Ray (`raymondgiov@gmail.com`)**; `edwinkufi@gmail.com` berstatus `writer` |
| Folder top level lainnya | Sesuai tabel v1 bagian 5 Fase 2 | MOVE / MERGE |
- **Checkpoint.**

### Fase 3 – Bubarkan Folder `RAY`
Mengikuti tabel Fase 3 di v1, dengan tambahan catatan audit level 2:
- `RAY\CV` (berisi 5 subfolder: `New CV Ray`, `Others and Application Letter`, `CV Portfolio Udah Jadi`, `CV Valen` [kosong], `SGU Transkrip`) → `02 Personal Admin\CV` (MERGE sesuai keputusan Ray; `CV Valen` kosong sudah masuk `_TO DELETE`; scan KK jika ada → `02 Personal Admin\ID & Legal\`).
- `CV Raymond Giovadius v4.5.pdf` (top level) → `02 Personal Admin\CV\Old versions\`.
- `RAY\Adicipta Carsami Ekakarya` (`Perjanjian Mitra Kerja`, `CV v4.0`) → tetap masuk `01 Work & Career\Career\Contracts\Adicipta`.
- `RAY\Deeeplabs` (`Surat Keterangan Kerja Raymond dari Kepiting Gio.docx`, `Deeeplabs Randy raymond-leaving-letter.docx`) → MERGE ke `99 Archive\Work\Deeeplabs`, plus pertimbangkan copy `Surat Keterangan Kerja` ke `Career\Contracts\`.
- `RAY\!!!SECRET!!!`, `RAY\Tinder`, `RAY\BACKUP CONTACT`, `RAY\WINDOWS 11`, `RAY\JSXPRO`, `RAY\List Quistionairre`, `RAY\Hitungan Makan` → tetap `CHECK` (jangan disentuh/dibuka).
- **Checkpoint.**

### Fase 4 – Split dan Merge Lainnya
Mengikuti Fase 4 di v1, dengan **koreksi hasil audit level 2**:
- `DESIGN FROMAGE\GAMBAR JALANAN` (asset rambu):
  - File asset PNG/PSD jalanan → `06 Design Assets & Templates\Logos & Stock\Icons Jalanan` (MOVE).
  - `BP Report 2019 v3.pptx` → `CHECK` / `99 Archive\Work\`.
- `DESIGN FROMAGE` sisa (`TRAVAIL`, `PSD`, `Picture Jadi Final`) → `99 Archive\Ventures\Design Fromage` (disatukan dengan top-level `Travail`).
- `Isabella Beatrix Designer` (top-level):
  - Pindahkan `Invoice.psd` ke `06 Design Assets & Templates\Designers\Isabella Beatrix Designer\` (MOVE).
  - Sisa file yang identik dengan `Designer\Isabella Beatrix Designer` → Fase 6 (DELETE).
- `ET CETERA\CONTACT\Data Sponsor.xlsx` → `99 Archive\Media & Personal\Contact & Sponsor\` (atau `99 Archive\Study\CAMPUS\`).
- `ET CETERA` file lepas:
  - `INTJ.png` → `04 Plans & Lifestyle\Personal Growth\`
  - `IoT untuk Smart Garden dan Specs Tanaman.gsheet` → `99 Archive\Ventures\Clever Garden\`
  - `Smartwatch list untuk Lioniiswanda.gsheet` → `04 Plans & Lifestyle\Buying & Selling\`
  - `tiket pergi.pdf`, `tiket pulang.pdf` → `99 Archive\Media & Personal\Trips\`
  - `Price List - hansel.docx`, `veritrans.jpg` → `CHECK`
- `Opal` (`Untitled`, `Quiz Builder`) → `CHECK` (kandidat `07 Ventures & Side Projects\Agentic AI\Opal` atau `99 Archive`).
- **Checkpoint.**

### Fase 5 – 85 File Lepas di Top Level
Semua file top-level mengikuti pemetaan v1, **kecuali koreksi & deduplikasi hasil audit AXA MANDIRI berikut**:

| File Top Level | Target Revisi v2 | Alasan |
|---|---|---|
| `AMFS CX Strategic Plan.gslides`, `(1).gslides`, `Strategic Planning & CX 2027.gslides`, `Strategic Planning 2027.gslides`, `Operation Strategic Planning 2027.gslides` | `01 Work & Career\AXA Mandiri\02 Governance & Reporting\Strat Plan 2027\` | Mengikuti struktur `02 Governance & Reporting` (sejajar `Strat Plan 2024` & `2025-2026`) |
| `ROPA - AI Claim (Rey.id OLVO).xlsx`, `(1)-(2).xlsx`, `.gsheet`, `(1)-(4).gsheet` | `01 Work & Career\AXA Mandiri\01 Projects\AI Smart Claim\ROPA AI Claim\` | SHA-256 `(2).xlsx` berbeda dengan versi tanpa angka meski sama-sama 8.926 B → pindahkan ke folder project untuk review |
| `Intelligent OCR IDP Vendor Assessment Matrix Template.gsheet`, `Medical Underwriting Document Index - AXA Mandiri.gsheet`, `NBUW Project - Disease & Underwriting Category List.gsheet` | `01 Work & Career\AXA Mandiri\01 Projects\NBUW Orchestrator & AI Simple Case\` | Masuk ke subfolder project terkait |
| `Worksheet in Business_Case_-_Digisign__Document_Understanding_and_Fraud_Detection_X1_-_Fully_Approved.xlsx` | **Fase 6 (`_TO DELETE`)** | **Sudah ada copy identik (98.661 B)** di `AXA MANDIRI\01 Projects\Digisign Doc Understanding & Fraud Detection\01 Business Case & Budget\` |
| `Listing Disease.xlsx` | **Fase 6 (`_TO DELETE`)** | **Sudah ada copy identik (68.097 B)** di `AXA MANDIRI\03 Reference Library\BRE Medical Underwriting Guide (Dok Sigit)\` |
| `Estimasi Budget Bulanan E-KYC (POS & New Business).gslides` | `01 Work & Career\AXA Mandiri\01 Projects\E-KYC\01 Business Case & Budget\` | Berdampingan dengan versi `.pptx` yang sudah ada (`.pptx` 4 menit lebih baru di `10-15T09:31Z`) |
| `Untitled spreadsheet (1).gsheet` (42.444 B) | `01 Work & Career\AXA Mandiri\01 Projects\E-KYC\01 Business Case & Budget\` (atau `06 Belum Terklasifikasi\`) | Cloud `revCount=3`, diedit `2026-10-15T09:06–09:19Z` (hari & jam yang sama dengan E-KYC) |
| `SeData Shareable.lnk` | `99 Archive\Ventures\` | Google Drive Shortcut aktif ke folder shared `SeData Shareable` (`2016–2018`, milik `sedatadigital@gmail.com`) |
| `Copy of Template Tugas Yellow Belt.pptx` & `Raymond G. - Six Sigma.pptx` | `03 Study & Certificates\Certifications\Six Sigma\Drafts 2025-08-01\` | Cloud history membuktikan `Six Sigma\Raymond G. - Yellow Belt.pptx` (`2025-08-03`) adalah versi final (2 hari lebih baru) |
| `AI Process Transformation Tracker.gsheet`, `Demands Corpsol.gsheet`, `Project Assessment Document.gsheet`, `here the updated slide,  Please help me on cost a....gsheet` | `01 Work & Career\AXA Mandiri\02 Governance & Reporting\PMO\` (atau `01 Work & Career\` jika lintas kantor) | Konfirmasi Ray: milik AXA atau umum |
- **Checkpoint.**

### Fase 6 – Kandidat Delete → `_TO DELETE (review)` (Bukan Permanent Delete)
Semua kandidat dari v1, **ditambah temuan audit level 2**:
1. **Duplikat confirmed baru:**
   - 62 file `*(2021_06_29 03_29_30 UTC).jpg` di `Travail` (setelah verifikasi byte-size & konten identik dengan pasangannya).
   - `Worksheet in Business_Case_-_Digisign...xlsx` (top-level, identik 98.661 B dengan yang ada di `AXA MANDIRI\01 Projects\Digisign...`).
   - `Listing Disease.xlsx` (top-level, identik 68.097 B dengan yang ada di `AXA MANDIRI\03 Reference Library\...`).
   - Sisa `Isabella Beatrix Designer` top-level **setelah** `Invoice.psd` dipindahkan.
2. **File 0-byte (korup/kosong):**
   - `CAR INSURANCE\Zurich dari Rama 2.pdf` (0 B)
   - `Investment\New_Formulir_Pindah_Efek_2022.pdf` (0 B)
   - `RGA\debug.log` (0 B)
   - `Agentic AI\New Text Document.txt` (0 B)
   - `appsheet\data\ProjectTracker-971392414\empty.txt` (0 B)
   - `Sin Of Solar Empire Mod\Guide.txt` (0 B)
   - *(Catatan: `SeData Shareable.lnk` dan `MEMORIES\PHOTO\Yogyakarta Trip 2021.lnk` dikeluarkan dari Fase 6 karena keduanya merupakan Google Drive Shortcut aktif)*
3. **Catatan folder kosong:**
   - Tambahkan `RAY\CV\CV Valen` (0 item) jika tidak dipakai lagi.
   - Cek ulang setiap folder benar-benar 0 item sebelum dipindah ke `_TO DELETE (review)`.
- **Checkpoint akhir:** Verifikasi top-level `G:\My Drive` menjadi 10 item utama + `_Reorg` + `_TO DELETE (review)`, ukuran `_TO DELETE (review)`, daftar semua `CHECK` / `[private]`, dan lokasi log CSV.
