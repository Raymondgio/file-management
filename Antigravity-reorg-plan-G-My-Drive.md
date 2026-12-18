# Rencana reorganisasi G:\My Drive – instruksi eksekusi untuk Antigravity

Dibuat 11 Des 2026 dari audit read-only pass 1 + pass 2. Semua path di bawah relatif terhadap `G:\My Drive\` (Google Drive for Desktop, Windows, laptop ZEPHYRUS-RAY).

> **Untuk Ray (pakai Antigravity):**
> 1. Di Antigravity, buka folder `G:\My Drive` sebagai workspace.
> 2. Set terminal execution policy ke **Request review** (jangan Auto/Turbo), supaya setiap command harus kamu approve.
> 3. Taruh file ini di workspace (atau paste ke Agent panel) lalu tulis: "Ikuti file ini mulai Fase 0. Berhenti di setiap checkpoint."

## 0. Cara kerja di Antigravity (untuk agent)
- Kerjakan lewat terminal **PowerShell**. Untuk setiap fase, tulis satu script `_Reorg\phase-N.ps1` berisi semua move fase itu, memakai `Move-Item -LiteralPath` (banyak nama folder berisi `[ ]`, `!`, `&` dan spasi ganda).
- Jalankan script dulu dengan `-WhatIf` sebagai dry run, tampilkan hasilnya ke Ray, dan **tunggu OK** sebelum menjalankan tanpa `-WhatIf`.
- Script harus menulis setiap aksi ke log CSV (aturan 8) dan lanjut ke baris berikutnya kalau satu baris gagal (`try/catch`), bukan berhenti.
- Jangan pakai `Remove-Item` sama sekali. "DELETE" di dokumen ini selalu berarti `Move-Item` ke `_TO DELETE (review)`.
- Jangan membuka atau merangkum isi file `[private]`.

---

## 1. Peran dan tujuan (prompt untuk agent)

Kamu adalah agent Antigravity yang bertindak sebagai file-organization specialist untuk Google Drive for Desktop di Windows. Tugasmu: memindahkan isi `G:\My Drive` dari struktur **Before** ke struktur **After** di dokumen ini, fase per fase, mengikuti tabel mapping. Kerjakan hanya yang tertulis di tabel. Kalau ada yang tidak sesuai dengan kenyataan di disk (folder tidak ada, nama beda), jangan menebak: catat dan lanjut ke baris berikutnya.

## 2. Aturan wajib

1. **Tidak ada permanent delete.** Semua baris dengan aksi `DELETE` artinya: **move** ke `_TO DELETE (review)\<path asli>`. Ray yang akan mengosongkan folder itu sendiri setelah review.
2. **Dry run dulu di setiap fase.** Tampilkan daftar move yang akan dijalankan (before → after), lalu **berhenti dan tunggu "OK" dari Ray** sebelum eksekusi.
3. **Move, bukan copy.** Gunakan move di dalam drive yang sama (`Move-Item -LiteralPath`), supaya Drive mencatatnya sebagai pindah dan tidak upload ulang.
4. **Jangan overwrite.** Kalau di target sudah ada file/folder dengan nama sama: untuk folder, merge isinya; untuk file, tambahkan suffix ` (from <folder asal>)` ke nama file yang dipindah.
5. **Jangan buka, baca, upload, atau share** file yang ditandai `[private]`. Cukup pindahkan.
6. **Jangan sentuh:** `desktop.ini`, folder `Google Meet`, dan isi `.gdoc/.gsheet/.gslides/.gmap` (boleh dipindah sebagai file, jangan diedit atau di-delete).
7. **Baris `CHECK` = jangan diapa-apakan.** Masukkan ke daftar "perlu keputusan Ray" di output akhir.
8. **Log setiap aksi** ke `_Reorg\reorg-log-2026-12.csv` dengan kolom: `time, phase, action, before, after, result`.
9. **Tunggu sync.** Setelah setiap fase, tunggu sampai Google Drive for Desktop selesai sync (ikon tidak berputar) sebelum fase berikutnya.
10. **Duplicate hanya confirmed** kalau nama, ukuran, dan tanggal sama. Kalau salah satu beda, jangan pindahkan ke `_TO DELETE`; tandai `CHECK`.

---

## 3. BEFORE – struktur sekarang (197 item, ~73,5 GB)

```
G:\My Drive  (112 folder + 85 file lepas di top level)
├── Media besar:     MEMORIES (38,1 GB), Music (3,2 GB), BACKGROUND WALLPAPER, Video Year End, Restaurant Review,
│                    Restaurant Review with Feli, Upload, Travail, SUARA, PRINT, Share, Folder transfer,
│                    Contoh photo rambut, Photo Potong Rambut
├── Folder campuran: RAY (6,2 GB, 67 item), Personal - Ray, ARCHIEVE, ET CETERA, DATA, Opal, ANTIGRAVITY,
│                    Screenshot Temporary, New folder
├── Kerja aktif:     AXA MANDIRI, Dealls Mentoring Foto, DRAW IO, Kartu Nama, CV Orang lain, Google Form, appsheet,
│                    Marketing, Contoh Gsuite Admin, NGAJAR, Job Seeker Offer, Google Meet
├── Kerja lama:      Rupiah Cepat shared with Edwin, ASTRA, DEEEPLABS, GMG, METROMOBILE, RGA, Freeport, HTII,
│                    Slash Company Profile, Test Query Shopee
├── Venture:         Agentic AI, KNOOWLY personal, DESIGN FROMAGE, METEOR.ID, GREENLUSH, METEORGARDEN GREENLUSH,
│                    Kombucha, PLASTIK ALPHA, EANNOVATE
├── Studi:           CAMPUS!!!, PMP, PMP Contoh Soal, Six Sigma, RevoU Whitebelt TDAI, SCRUM, MANDARIN,
│                    EM Easy Mandarin, EBOOK, Microsoft Training, Academia Saved Papers, UPH, Prudent
├── Admin pribadi:   CAR INSURANCE, Omoda E5 Mobil, Surat Freja, KPR Rumah, Investment, IPO, BINANCE, NFT image,
│                    Asset Panthera dan Coin, FOREX, SPT, TAX RELATED, CORETAX 2026, Tanda Bukti   Bon,
│                    Dokter   Reimburse   Kesehatan, Medical Check Up   health Ray, Surat ijin sakit halodoc
├── Plans:           HOLIDAY FAMILY, Bali with Valen, Ray & Valen Slides, Jual laptop ASUS ROG G533ZM,
│                    Peta Jakarta Ferdie, RECIPE MAKANAN SEHAT
├── Desain:          Template, Presentation PPT Contoh, Designer, Isabella Beatrix Designer, Shutter Stock & Getty,
│                    KELFIN LIUS, IOS, Wordpress Theme
├── Software/game:   Sin Of Solar Empire Mod, Saved Games, APPS WAJIB, Photoshop, DRIVER, SIMS 4, Nova Launcher,
│                    NOVA BACKUP, Office 2019, Huawei Modem, NVIDIA SUPPORT, INSTALL APPS BACKUP WINDOWS
├── Folder kosong:   Transfer data, DISC Test, INSTALL APPS BACKUP WINDOWS, New folder
└── 85 file lepas (.gsheet, .gslides, .gdoc, .pdf, .xlsx, .pptx, .png, .jpg, .zip, .drawio, .bkp, .lnk, dll)
```

## 4. AFTER – struktur target (10 item di top level)

```
G:\My Drive
├── 01 Work & Career
│   ├── AXA Mandiri
│   ├── Career  (CV, Contracts, Recommendation Letters, Business Cards, Mentoring (Dealls), Media & Speaking,
│   │            Intro Videos, Job Search, Assessments, Other People's CVs [private])
│   ├── Diagrams
│   ├── Admin Tools
│   └── Teaching
├── 02 Personal Admin  [private]
│   ├── ID & Legal
│   ├── Finance & Tax  (Tax, Investment, Bank & Cards, Bills)
│   ├── Health
│   ├── Insurance & Car  (Car Insurance, Omoda E5)
│   ├── Home  (Freja, KPR)
│   └── Family
├── 03 Study & Certificates
│   ├── Certifications  (PMP, Six Sigma, RevoU TDAI, Google PM, Microsoft, AML)
│   ├── Courses & Research  (Scrum, Mandarin, Ebooks, Papers)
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
│   └── Other  (Wallpapers, Restaurant Review, Video Projects, Voice Notes, Haircut, Valensia)
├── 06 Design Assets & Templates
│   ├── Templates
│   ├── Fonts & Icons
│   ├── Mockups & Backgrounds
│   ├── Logos & Stock
│   └── Designers
├── 07 Ventures & Side Projects
│   ├── Agentic AI
│   └── Greenlush
├── 08 Software & Backups
├── Google Meet                 (tidak dipindah)
├── 99 Archive                  (rename dari ARCHIEVE)
│   ├── Work
│   ├── Ventures
│   ├── Study
│   └── Media & Personal
├── _Reorg                      (log)
└── _TO DELETE (review)         (staging; Ray yang mengosongkan)
```

---

## 5. Mapping per fase

Legenda aksi: `MOVE` pindah ke path After · `MERGE` pindahkan isinya ke folder target lalu hapus folder asal yang sudah kosong (folder kosong → `_TO DELETE`) · `RENAME` · `DELETE` = move ke `_TO DELETE (review)` · `CHECK` = jangan diapa-apakan, laporkan.

### Fase 0 – Persiapan
| # | Aksi | After |
|---|---|---|
| 0.1 | Buat folder | `01 Work & Career`, `02 Personal Admin`, `03 Study & Certificates`, `04 Plans & Lifestyle`, `05 Media & Memories`, `06 Design Assets & Templates`, `07 Ventures & Side Projects`, `08 Software & Backups`, `_Reorg`, `_TO DELETE (review)` beserta subfolder di bagian 4 |
| 0.2 | Pastikan Drive for Desktop sudah sync penuh dan tidak ada upload yang tertunda | – |
| 0.3 | Buat `_Reorg\reorg-log-2026-12.csv` | – |

**Checkpoint: tunggu OK Ray.**

### Fase 1 – Rumah arsip (ARCHIEVE → 99 Archive)
| Before | After | Aksi |
|---|---|---|
| `ARCHIEVE\NEW OIL - DATA !` | `03 Study & Certificates\Courses & Research\NEW OIL - DATA !` | MOVE |
| `ARCHIEVE\BACKUP` | – | CHECK (isi campuran: PSA Deeeplabs, slide TANGO PMO, backup Nova) |
| `ARCHIEVE\Cindy Folder` | – | CHECK [private] |
| `ARCHIEVE` | `99 Archive` | RENAME |
| `99 Archive\Business Kepiting` | `99 Archive\Ventures\Business Kepiting` | MOVE |
| `99 Archive\PT KARYA` | `99 Archive\Work\PT KARYA` | MOVE |
| (baru) | `99 Archive\Work`, `\Ventures`, `\Study`, `\Media & Personal` | Buat folder |

**Checkpoint.**

### Fase 2 – Folder top level (pindah utuh)
| Before | After | Aksi |
|---|---|---|
| `AXA MANDIRI` | `01 Work & Career\AXA Mandiri` | MOVE |
| `Dealls Mentoring Foto` | `01 Work & Career\Career\Mentoring (Dealls)` | MOVE (2 file .mkv di dalamnya → lihat Fase 6) |
| `DRAW IO` | `01 Work & Career\Diagrams` | MERGE |
| `Kartu Nama` | `01 Work & Career\Career\Business Cards` | MOVE |
| `CV Orang lain` | `01 Work & Career\Career\Other People's CVs` | MOVE [private] |
| `Job Seeker Offer` | `01 Work & Career\Career\Job Search` | MERGE |
| `ANTIGRAVITY` | `01 Work & Career\Career\Job Search\ANTIGRAVITY` | MOVE |
| `Google Form` | `01 Work & Career\Admin Tools\Google Form` | MOVE |
| `appsheet` | `01 Work & Career\Admin Tools\appsheet` | MOVE |
| `Marketing` | `01 Work & Career\Admin Tools\Marketing` | MOVE |
| `Contoh Gsuite Admin` | `01 Work & Career\Admin Tools\Contoh Gsuite Admin` | MOVE |
| `NGAJAR` | `01 Work & Career\Teaching` | MERGE |
| `Personal - Ray` | `02 Personal Admin` | MERGE [private] (folder `Passwords - pindahkan ke password manager` → CHECK, jangan dipindah) |
| `CAR INSURANCE` | `02 Personal Admin\Insurance & Car\Car Insurance` | MOVE |
| `Omoda E5 Mobil` | `02 Personal Admin\Insurance & Car\Omoda E5` | MOVE |
| `Surat Freja` | `02 Personal Admin\Home\Freja` | MERGE [private] |
| `KPR Rumah` | `02 Personal Admin\Home\KPR` | MOVE [private] |
| `Investment` | `02 Personal Admin\Finance & Tax\Investment` | MERGE |
| `IPO` | `02 Personal Admin\Finance & Tax\Investment\IPO` | MOVE |
| `BINANCE` | `02 Personal Admin\Finance & Tax\Investment\BINANCE` | MOVE |
| `NFT image` | `02 Personal Admin\Finance & Tax\Investment\NFT image` | MOVE |
| `Asset Panthera dan Coin` | `02 Personal Admin\Finance & Tax\Investment\Asset Panthera dan Coin` | MOVE |
| `DATA` | `02 Personal Admin\Finance & Tax\Investment\DATA (tabungan & saham 2019-20)` | MOVE |
| `SPT` | `02 Personal Admin\Finance & Tax\Tax\SPT` | MOVE [private] |
| `TAX RELATED` | `02 Personal Admin\Finance & Tax\Tax\TAX RELATED` | MOVE [private] |
| `CORETAX 2026` | `02 Personal Admin\Finance & Tax\Tax\CORETAX 2026` | MOVE |
| `Dokter   Reimburse   Kesehatan` | `02 Personal Admin\Health\Dokter Reimburse` | MOVE [private] |
| `Medical Check Up   health Ray` | `02 Personal Admin\Health\Medical Check Up` | MOVE [private] |
| `Surat ijin sakit halodoc` | `02 Personal Admin\Health\Surat ijin sakit halodoc` | MOVE |
| `PMP` | `03 Study & Certificates\Certifications\PMP` | MOVE |
| `PMP Contoh Soal` | `03 Study & Certificates\Certifications\PMP` | MERGE |
| `Six Sigma` | `03 Study & Certificates\Certifications\Six Sigma` | MOVE |
| `RevoU Whitebelt TDAI` | `03 Study & Certificates\Certifications\RevoU TDAI` | MOVE |
| `Microsoft Training` | `03 Study & Certificates\Certifications\Microsoft` | MOVE |
| `Prudent` | `03 Study & Certificates\Certifications\AML` | MOVE |
| `SCRUM` | `03 Study & Certificates\Courses & Research\Scrum` | MERGE |
| `MANDARIN` | `03 Study & Certificates\Courses & Research\Mandarin` | MERGE |
| `EM Easy Mandarin` | `03 Study & Certificates\Courses & Research\Mandarin` | MERGE |
| `EBOOK` | `03 Study & Certificates\Courses & Research\Ebooks` | MERGE |
| `Academia Saved Papers` | `03 Study & Certificates\Courses & Research\Papers` | MERGE |
| `UPH` | `03 Study & Certificates\Prasmul & UPH` | MERGE |
| `HOLIDAY FAMILY` | `04 Plans & Lifestyle\Trips\HOLIDAY FAMILY` | MOVE |
| `Bali with Valen` | `04 Plans & Lifestyle\Trips\Bali 2025 with Valen` | MOVE |
| `Ray & Valen Slides` | `04 Plans & Lifestyle\Ray & Valen Slides` | MOVE |
| `Jual laptop ASUS ROG G533ZM` | `04 Plans & Lifestyle\Buying & Selling\Jual laptop ASUS ROG` | MERGE |
| `Peta Jakarta Ferdie` | `04 Plans & Lifestyle\Maps & Recipes\Peta Jakarta Ferdie` | MOVE |
| `RECIPE MAKANAN SEHAT` | `04 Plans & Lifestyle\Maps & Recipes` | MERGE |
| `MEMORIES` | `05 Media & Memories\MEMORIES` | MOVE (38 GB – pastikan sync selesai sebelum lanjut) |
| `Music` | `05 Media & Memories\Music` | MOVE |
| `BACKGROUND WALLPAPER` | `05 Media & Memories\Other\Wallpapers` | MOVE |
| `Video Year End` | `05 Media & Memories\Other\Video Projects\Video Year End` | MOVE |
| `Restaurant Review with Feli` | `05 Media & Memories\Other\Restaurant Review` | MOVE (lalu lihat Fase 4) |
| `Upload` | `05 Media & Memories\MEMORIES\Photo 2022\Upload Apr 2022` | MOVE |
| `Folder transfer` | `05 Media & Memories\MEMORIES\Folder transfer 2021` | MOVE |
| `SUARA` | `05 Media & Memories\Other\Voice Notes` | MOVE |
| `PRINT` | `05 Media & Memories\Other\Valensia` | MERGE |
| `Share` | `05 Media & Memories\Other\Valensia` | MERGE |
| `Contoh photo rambut` | `05 Media & Memories\Other\Haircut` | MERGE |
| `Photo Potong Rambut` | `05 Media & Memories\Other\Haircut` | MERGE (IMG_6459 ada di dua folder, ukuran beda → jangan overwrite, pakai suffix) |
| `Template` | `06 Design Assets & Templates\Templates` | MERGE |
| `Presentation PPT Contoh` | `06 Design Assets & Templates\Templates\PPT Examples` | MOVE |
| `Designer` | `06 Design Assets & Templates\Designers` | MERGE |
| `Shutter Stock & Getty` | `06 Design Assets & Templates\Logos & Stock\Stock Photos` | MOVE |
| `KELFIN LIUS` | `06 Design Assets & Templates\Logos & Stock\KELFIN LIUS` | MOVE |
| `Agentic AI` | `07 Ventures & Side Projects\Agentic AI` | MOVE (video → Fase 6) |
| `GREENLUSH` | `07 Ventures & Side Projects\Greenlush` | MERGE |
| `METEORGARDEN GREENLUSH` | `07 Ventures & Side Projects\Greenlush` | MERGE |
| `Rupiah Cepat shared with Edwin` | `99 Archive\Work\Rupiah Cepat` | MOVE [private] (folder di-share dengan Edwin: cek dulu siapa owner-nya; kalau bukan Ray, CHECK) |
| `ASTRA` | `99 Archive\Work\Astra` | MOVE |
| `DEEEPLABS` | `99 Archive\Work\Deeeplabs` | MOVE |
| `GMG` | `99 Archive\Work\GMG` | MOVE |
| `METROMOBILE` | `99 Archive\Work\Metromobile` | MOVE |
| `RGA` | `99 Archive\Work\RGA` | MOVE |
| `Freeport` | `99 Archive\Work\Freeport` | MOVE |
| `HTII` | `99 Archive\Work\HTII` | MOVE |
| `Slash Company Profile` | `99 Archive\Work\Slash` | MOVE |
| `Test Query Shopee` | `99 Archive\Work\Assessments\Test Query Shopee` | MOVE |
| `KNOOWLY personal` | `99 Archive\Ventures\Knoowly` | MOVE |
| `METEOR.ID` | `99 Archive\Ventures\Meteor.id` | MOVE |
| `Kombucha` | `99 Archive\Ventures\Kombucha` | MOVE |
| `PLASTIK ALPHA` | `99 Archive\Ventures\Plastik Alpha` | MOVE |
| `EANNOVATE` | `99 Archive\Ventures\Eannovate` | MOVE |
| `CAMPUS!!!` | `99 Archive\Study\CAMPUS` | MOVE (6,2 GB) |
| `Travail` | `99 Archive\Media & Personal\Travail 2014-15` | MOVE |
| `FOREX` | `99 Archive\Media & Personal\Forex 2016` | MOVE |
| `Tanda Bukti   Bon` | `99 Archive\Media & Personal\Receipts 2020` | MOVE |
| `Saved Games` | `08 Software & Backups\Saved Games` | MOVE (Ray: delete kalau sudah tidak main ARK) |
| `Google Meet` | `Google Meet` | Jangan dipindah |

**Checkpoint.**

### Fase 3 – Bubarkan folder RAY
| Before (`RAY\...`) | After | Aksi |
|---|---|---|
| `INSTAGRAM` | `05 Media & Memories\Profile & Social\Instagram` | MOVE (`.tmp.driveupload` di dalamnya → Fase 6) |
| `Profile Picture` | `05 Media & Memories\Profile & Social\Profile Picture` | MOVE |
| `AI Music Generate Suno` | `05 Media & Memories\Music\AI Music Suno` | MOVE |
| `Facebook Backup` | `99 Archive\Media & Personal\Facebook Backup 2023` | MOVE [private] |
| `!!!SECRET!!!` | – | CHECK [private] |
| `Video Perkenalan intro` | `01 Work & Career\Career\Intro Videos` | MOVE |
| `CV` | `01 Work & Career\Career\CV` | MERGE (scan KK di dalamnya → CHECK, Ray pindahkan manual ke ID & Legal) |
| `Surat Kontrak` | `01 Work & Career\Career\Contracts\Surat Kontrak 2017` | MOVE [private] |
| `Adicipta Carsami Ekakarya` | `01 Work & Career\Career\Contracts\Adicipta` | MOVE |
| `Recommendation Letter` | `01 Work & Career\Career\Recommendation Letters` | MERGE |
| `XIAOMI PPT` | `01 Work & Career\Career\Assessments\Xiaomi` | MOVE |
| `CFX` | `01 Work & Career\Career\Job Search\CFX` | MOVE |
| `EFishery` | `01 Work & Career\Career\Job Search\EFishery` | MOVE |
| `Job Vacancy Lowongan Kerja` | `01 Work & Career\Career\Job Search` | MERGE |
| `Career` | `99 Archive\Work\Job Ads 2021-22` | MOVE |
| `Seminar dll` | `01 Work & Career\Career\Media & Speaking` | MERGE |
| `Liputan6` | `01 Work & Career\Career\Media & Speaking` | MERGE |
| `MAKA` | `01 Work & Career\Diagrams\MAKA` | MOVE |
| `Flow Chart` | `01 Work & Career\Diagrams\Old Flow Charts` | MOVE |
| `Deeeplabs` | `99 Archive\Work\Deeeplabs` | MERGE |
| `GMG Freelance` | `99 Archive\Work\GMG\GMG Freelance` | MOVE |
| `Photo Surat Penting Legal` | `02 Personal Admin\ID & Legal\Photo Surat Penting Legal` | MOVE [private] |
| `akte lahir.jpg` | `02 Personal Admin\ID & Legal\` | MOVE [private] |
| `SKCK 13 Nov.jpg` | `02 Personal Admin\ID & Legal\` | MOVE [private] |
| `Valensia Saputra` | `02 Personal Admin\Family\Valensia Saputra` | MOVE [private] |
| `Pajak` | `02 Personal Admin\Finance & Tax\Tax\Pajak` | MOVE [private] |
| `Tagihan CC` | `02 Personal Admin\Finance & Tax\Bank & Cards\Tagihan CC` | MOVE [private] |
| `Bill Tagihan Telkomsel` | `02 Personal Admin\Finance & Tax\Bills\Telkomsel` | MOVE |
| `FREJA` | `02 Personal Admin\Home\Freja` | MERGE [private] |
| `Asuransi Elektronik` | `02 Personal Admin\Insurance & Car\Asuransi Elektronik 2022` | MOVE |
| `Certificate` | `03 Study & Certificates\Certifications\Certificates` | MOVE |
| `PMI` | `03 Study & Certificates\Certifications\PMP\PMI` | MOVE |
| `SG PMI` | `03 Study & Certificates\Certifications\PMP\SG PMI` | MOVE |
| `Google Certification Learning - Doc Template` | `03 Study & Certificates\Certifications\Google PM` | MERGE |
| `Paper Research` | `03 Study & Certificates\Courses & Research\Papers` | MERGE |
| `Knowledge` | `03 Study & Certificates\Courses & Research\Knowledge` | MOVE |
| `SCRUM` | `03 Study & Certificates\Courses & Research\Scrum` | MERGE |
| `PRASMUL` | `03 Study & Certificates\Prasmul & UPH` | MERGE |
| `BEASISWA` | `99 Archive\Study\Scholarships 2018` | MERGE |
| `BEASISWA BELANDA` | `99 Archive\Study\Scholarships 2018` | MERGE |
| `BALI NOV 26` | `04 Plans & Lifestyle\Trips\Bali Nov 2026` | MERGE |
| `BALI 15 - 19 Nov 2026` | `04 Plans & Lifestyle\Trips\Bali Nov 2026` | MERGE |
| `LIBURAN PENANG` | `04 Plans & Lifestyle\Trips\Penang 2026` | MOVE |
| `LIBURAN BANDUNG` | `04 Plans & Lifestyle\Trips\Bandung` | MOVE |
| `ASUS ROG` | `04 Plans & Lifestyle\Buying & Selling\Jual laptop ASUS ROG` | MERGE |
| `WACOM WILLIAM TONGKI` | `04 Plans & Lifestyle\Buying & Selling\Wacom` | MERGE |
| `WACOM Tablet Tongki` | `04 Plans & Lifestyle\Buying & Selling\Wacom` | MERGE |
| `DREAM` | `04 Plans & Lifestyle\Personal Growth\DREAM` | MOVE |
| `Personal Growth` | `04 Plans & Lifestyle\Personal Growth` | MERGE |
| `Tinder` | – | CHECK [private] |
| `Project Management Template and Example` | `06 Design Assets & Templates\Templates\PM Templates` | MOVE |
| `Logo Ray` | `06 Design Assets & Templates\Logos & Stock\Logo Ray` | MOVE |
| `Promo Gagal` | `07 Ventures & Side Projects\Greenlush\Promo Gagal` | MOVE |
| `CLEVER GARDEN` | `99 Archive\Ventures\Clever Garden` | MOVE |
| `BACKUP CONTACT` | – | CHECK [private] (.vcf 2020; delete kalau Google Contacts sudah lengkap) |
| `WINDOWS 11` | – | CHECK [private] (license key → password manager dulu) |
| `JSXPRO`, `List Quistionairre`, `Hitungan Makan` | – | CHECK |
| `.tmp.driveupload` | – | Fase 6 |
| `Backup Nova`, `Internal MSI`, `WINDOWS 10 MSI`, `ERROR BPJSTKU` | – | Fase 6 (DELETE) |
| `BEASISWA SINGAPORE`, `Photo Bayaran`, `Olahraga` (kosong) | – | Fase 6 (DELETE) |
| `RAY` (setelah kosong) | – | Fase 6 (DELETE) – hanya kalau benar-benar kosong |

**Checkpoint.**

### Fase 4 – Split dan merge lainnya
| Before | After | Aksi |
|---|---|---|
| `DESIGN FROMAGE\FONT` | `06 Design Assets & Templates\Fonts & Icons\Fonts` | MOVE |
| `DESIGN FROMAGE\ICON FLATICON` | `06 Design Assets & Templates\Fonts & Icons\Flaticon` | MOVE |
| `DESIGN FROMAGE\Template PSD Mobile` | `06 Design Assets & Templates\Mockups & Backgrounds\Template PSD Mobile` | MOVE |
| `DESIGN FROMAGE\TEMPLATE APPS MOBILE` | `06 Design Assets & Templates\Mockups & Backgrounds\Template Apps Mobile` | MOVE |
| `DESIGN FROMAGE\ISOMETRIC CONTOH` | `06 Design Assets & Templates\Mockups & Backgrounds\Isometric` | MOVE |
| `DESIGN FROMAGE\Background Texture` | `06 Design Assets & Templates\Mockups & Backgrounds\Background Texture` | MOVE |
| `DESIGN FROMAGE\ASET GAMBAR` | `06 Design Assets & Templates\Logos & Stock\Aset Gambar` | MOVE |
| `DESIGN FROMAGE\GAMBAR JALANAN` | – | CHECK |
| `DESIGN FROMAGE` (sisa: TRAVAIL, PSD, Picture Jadi Final) | `99 Archive\Ventures\Design Fromage` | MOVE |
| `Restaurant Review\EVELYN - ABC COOKING` | `05 Media & Memories\Other\Restaurant Review\EVELYN - ABC COOKING` | MOVE |
| `Restaurant Review\YOLANDA SUTRISNA` | `05 Media & Memories\Other\Restaurant Review\YOLANDA SUTRISNA` | MOVE |
| `Restaurant Review` (sisa = duplicate confirmed + folder kosong) | – | Fase 6 (DELETE) |
| `05 Media & Memories\Other\Restaurant Review\COME XIA` | – | CHECK (isinya sama dengan CLUBHOUSE, mungkin foto salah) |
| `ET CETERA\PAPA` | `02 Personal Admin\Family\PAPA` | MOVE [private] |
| `ET CETERA\Hasil Test Covid` | `02 Personal Admin\Health\Hasil Test Covid` | MOVE |
| `ET CETERA\CONTACT` | `99 Archive\Work\Contact 2014` | MOVE |
| `ET CETERA\ALDO`, `ET CETERA\BACKUP` | – | Fase 6 (DELETE) |
| `ET CETERA` (sisa file lepas) | – | CHECK |
| `NOVA BACKUP`, `Nova Launcher` | – | Fase 6 (DELETE) |
| `Huawei Modem`, `Office 2019` | – | CHECK [private] (kemungkinan password/license; simpan ke password manager dulu) |
| `Opal` | – | CHECK |
| `Screenshot Temporary` | – | CHECK (Ray sortir dulu) |
| `Isabella Beatrix Designer` (top level) | – | Fase 6 (DELETE, 59/61 file identik dengan `Designer\Isabella Beatrix Designer`); 2 file sisanya (`Invoice.psd` + 1) → CHECK |

**Checkpoint.**

### Fase 5 – 85 file lepas di top level
| Before | After | Aksi |
|---|---|---|
| `AI Process Transformation Tracker.gsheet` | `01 Work & Career\` | MOVE |
| `AMFS CX Strategic Plan.gslides` | `01 Work & Career\AXA Mandiri\Strategic Plan 2027\` | MOVE |
| `AMFS CX Strategic Plan (1).gslides` | `01 Work & Career\AXA Mandiri\Strategic Plan 2027\` | MOVE (Ray cek di Drive web mana yang final) |
| `Strategic Planning & CX 2027.gslides` | `01 Work & Career\AXA Mandiri\Strategic Plan 2027\` | MOVE |
| `Strategic Planning 2027.gslides` | `01 Work & Career\AXA Mandiri\Strategic Plan 2027\` | MOVE |
| `Operation Strategic Planning 2027.gslides` | `01 Work & Career\AXA Mandiri\Strategic Plan 2027\` | MOVE |
| `Estimasi Budget Bulanan E-KYC (POS & New Business).gslides` | `01 Work & Career\AXA Mandiri\` | MOVE |
| `Intelligent OCR IDP Vendor Assessment Matrix Template.gsheet` | `01 Work & Career\AXA Mandiri\` | MOVE |
| `Medical Underwriting Document Index - AXA Mandiri.gsheet` | `01 Work & Career\AXA Mandiri\` | MOVE |
| `NBUW Project - Disease & Underwriting Category List.gsheet` | `01 Work & Career\AXA Mandiri\` | MOVE |
| `Listing Disease.xlsx` | `01 Work & Career\AXA Mandiri\` | MOVE |
| `Worksheet in Business_Case_-_Digisign__Document_Understanding_and_Fraud_Detection_X1_-_Fully_Approved.xlsx` | `01 Work & Career\AXA Mandiri\` | MOVE |
| `ROPA - AI Claim (Rey.id OLVO).xlsx` | `01 Work & Career\AXA Mandiri\ROPA AI Claim\` | MOVE |
| `ROPA - AI Claim (Rey.id OLVO) (1).xlsx` | `01 Work & Career\AXA Mandiri\ROPA AI Claim\` | MOVE (ukuran beda, mungkin versi terbaru) |
| `ROPA - AI Claim (Rey.id OLVO) (2).xlsx` | – | Fase 6 (DELETE, duplicate confirmed dari versi tanpa angka) |
| `ROPA - AI Claim (Rey.id OLVO).gsheet` dan `(1)` s/d `(4).gsheet` | `01 Work & Career\AXA Mandiri\ROPA AI Claim\` | MOVE (Ray cek di Drive web) |
| `Demands Corpsol.gsheet` | `01 Work & Career\` | MOVE |
| `Project Assessment Document.gsheet` | `01 Work & Career\` | MOVE |
| `here the updated slide,  Please help me on cost a....gsheet` | `01 Work & Career\` | MOVE (Ray rename di Drive web) |
| `InBranchPS.drawio`, `InBranchPS1.drawio.png`, `Employee Resign.drawio.png` | `01 Work & Career\Diagrams\` | MOVE |
| `Methodology v1.2.vsdx` | `99 Archive\Work\` | MOVE |
| `CV Raymond Giovadius v4.5.pdf` | `01 Work & Career\Career\CV\Old versions\` | MOVE |
| `Job Application Tracking.gsheet`, `Job Offers & Alerts Spreadsheet.gsheet`, `JobExport Email x Excel.gsheet` | `01 Work & Career\Career\Job Search\` | MOVE |
| `BMRI - Agile Project Manager.gslides` | `01 Work & Career\Career\Assessments\` | MOVE |
| `KKI - Application Form.xlsx` | `01 Work & Career\Career\Job Search\` | MOVE |
| `Employment Application Form Stealth - Raymond .xlsx` | `01 Work & Career\Career\Job Search\` | MOVE (copy kedua ada di Marketing: jangan overwrite) |
| `Employee Data Information Form Raymond Giovadius.xlsx` | `01 Work & Career\Career\Contracts\` | MOVE [private] |
| `Raymond Giovadius - Letter of Consent PT. Verihubs Inteligensia Nusantara.pdf` | `01 Work & Career\Career\Contracts\` | MOVE |
| `Passport terbaru 2023.jpg` | `02 Personal Admin\ID & Legal\` | MOVE [private] |
| `HITUNGAN PAPA - CALVIN YUMI MAKASSAR.gsheet` | `02 Personal Admin\Family\` | MOVE |
| `Ray Freja Simulasi Perhitungan KPR (Anuitas).gsheet` | `02 Personal Admin\Home\KPR\` | MOVE |
| `Asuransi Mobil.gsheet`, `Asuransi Mobil Cherry ACA.pdf` | `02 Personal Admin\Insurance & Car\Car Insurance\` | MOVE |
| `Comparison Asuransi.gsheet` | `02 Personal Admin\Insurance & Car\` | MOVE |
| `Chubb Dental List_May 2021.xlsx` | `99 Archive\Media & Personal\` | MOVE |
| `CUTI BERSAMA 2026.png` | `02 Personal Admin\` | MOVE |
| `Certificate TDAI Academy White-Belt - Raymond Giovadius.pdf` | `03 Study & Certificates\Certifications\RevoU TDAI\` | MOVE |
| `Raymond Google PM Coursera 3DVYUBFUSR6E.pdf` | `03 Study & Certificates\Certifications\Google PM\` | MOVE |
| `Raymond G. - Six Sigma.pptx` | `03 Study & Certificates\Certifications\Six Sigma\` | MOVE |
| `Copy of Template Tugas Yellow Belt.pptx` | `03 Study & Certificates\Certifications\Six Sigma\` | MOVE (CHECK vs file Six Sigma lain) |
| `Please create Develop Stakeholder Register with t....gsheet` dan `(1)` | `03 Study & Certificates\Certifications\PMP\Practice\` | MOVE |
| `give the name for all roles (such as andy, anna,....gsheet` | `03 Study & Certificates\Certifications\PMP\Practice\` | MOVE |
| `PM Survey - Project Initiation (Responses).gsheet` | `03 Study & Certificates\Courses & Research\Papers\` | MOVE |
| `Moh.Amin_Raymond Giovadius_MIT_ThesisRevisionSheet_January 2024.docx` | `03 Study & Certificates\Courses & Research\Papers\` | MOVE |
| `[Lagi di kerjain] Blockchain in Digital Rights Management (DRM) for Artists and Content Creators  A Layer 1 Protocol Approach (ETH, SOL, Tezos; 2D & 3D Media).gdoc` | `03 Study & Certificates\Courses & Research\Papers\` | MOVE |
| `Raymond G. 22151018 - Data Science Classification Clustering.gdoc`, `Q1v2.ows` | `03 Study & Certificates\Courses & Research\Data Science\` | MOVE |
| `PKM with Eugene.gdoc`, `PKM Cover v3.3.gdoc` | `99 Archive\Study\PKM 2022\` | MOVE |
| `Thailand Family June 2026.xlsx`, `Family Trip.gslides` | `04 Plans & Lifestyle\Trips\HOLIDAY FAMILY\` | MOVE |
| `Thai Cost 2025.gsheet`, `Penang Plan.gsheet`, `Bandung w  Inspectors.gsheet`, `Pemantauan Tiket Jakarta Bali PP (AirAsia, Citilink, Pelita Air).gsheet` | `04 Plans & Lifestyle\Trips\` | MOVE |
| `Compare Mobil   Hape 2025.gsheet`, `Comparison CCTV Xiaomi .gsheet`, `List earphone VALEN.gsheet` | `04 Plans & Lifestyle\Buying & Selling\` | MOVE |
| `Ferdie.gmap` | `04 Plans & Lifestyle\Maps & Recipes\Peta Jakarta Ferdie\` | MOVE |
| `Template Daily Work - To Do Note.gsheet` | `06 Design Assets & Templates\Templates\` | MOVE |
| `URL Link List Semua General.gsheet` | `04 Plans & Lifestyle\` | MOVE |
| `ray V.jpg` | `05 Media & Memories\Profile & Social\` | MOVE |
| `Medical-20261014T075307Z-1-001.zip` | – | Fase 6 (DELETE; copy-nya ada di `AXA MANDIRI\_Review - Arsip ZIP & Render Video`) |
| `.$MAKA2.drawio.bkp`, `.$MAKA3.drawio.bkp` | – | Fase 6 (DELETE) |
| `SeData Shareable.lnk` | – | Fase 6 (DELETE) |
| `MITRA TANI.xls`, `import-user-latest (1).csv`, `Question List.gsheet`, `Untitled document.gdoc`, `Untitled spreadsheet.gsheet`, `Untitled spreadsheet (1).gsheet`, `Untitled Diagram.drawio.png`, `WhatsApp Image 2024-07-17 at 19.53.16_1e4336b2.jpg`, `Gemini Export January 29, 2026 at 10 43 28 PM GMT+7.gdoc` | – | CHECK |
| `desktop.ini` | – | Jangan disentuh |

**Checkpoint.**

### Fase 6 – Kandidat delete → `_TO DELETE (review)` (bukan permanent delete)
Pindahkan dengan mempertahankan path asli di bawah `_TO DELETE (review)\`.

| Before | Ukuran | Alasan |
|---|---|---|
| `05 Media & Memories\MEMORIES\.tmp.driveupload` | 4,2 GB | Sisa upload gagal. **Hanya kalau** Drive web tidak menunjukkan upload yang tertunda |
| `RAY\.tmp.driveupload` | 1,5 GB | Sama; pindahkan dulu `Sim A dan C Lama.jpg` ke `02 Personal Admin\ID & Legal\` |
| `05 Media & Memories\Profile & Social\Instagram\.tmp.driveupload` | kecil | Sisa upload |
| `Sin Of Solar Empire Mod` | 1,1 GB | Mod game, bisa di-download ulang |
| `APPS WAJIB` | 481 MB | Installer |
| `Photoshop`, `DRIVER`, `SIMS 4`, `IOS`, `Wordpress Theme`, `NVIDIA SUPPORT` | ~60 MB | Installer, driver 2016, mod, screenshot lama |
| `Nova Launcher`, `NOVA BACKUP`, `RAY\Backup Nova` | 37 MB | Backup launcher lama |
| `RAY\Internal MSI`, `RAY\WINDOWS 10 MSI`, `RAY\ERROR BPJSTKU` | 10 MB | Foto/screenshot lama |
| `ET CETERA\ALDO`, `ET CETERA\BACKUP` | 12 MB | .exe dan file .reg 2014-16 |
| `99 Archive\Study\CAMPUS\SGU\...\autopsy-4.19.2.zip` + installer ProDiscover/CrypTool | ~1,6 GB | Installer (cari dengan nama file) |
| `07 Ventures & Side Projects\Agentic AI\Split Wise\*.apk` | 130 MB | Bisa di-build ulang |
| `99 Archive\Ventures\Eannovate\Google Drive\CAMPUS!!!` | 45 MB | Duplicate confirmed dari CAMPUS |
| `99 Archive\Work\Astra\Project CIST 9 May` | 415 MB | Possible duplicate dari `CIST 18 Des` → **CHECK dulu, jangan dipindah tanpa OK Ray** |
| `99 Archive\Work\Metromobile\SS` | 2 MB | Duplicate confirmed dari screenshot di DMS |
| `Restaurant Review` (sisa) | 35 MB | Duplicate confirmed + 6 folder kosong |
| `Isabella Beatrix Designer` (top level, kecuali 2 file CHECK) | 7 MB | Duplicate confirmed |
| `ROPA - AI Claim (Rey.id OLVO) (2).xlsx` | 9 KB | Duplicate confirmed |
| `Medical-20261014T075307Z-1-001.zip` | 74 MB | Copy sudah ada di AXA MANDIRI\_Review |
| `.$MAKA2.drawio.bkp`, `.$MAKA3.drawio.bkp`, `SeData Shareable.lnk` | <100 KB | Temporary / shortcut mati |
| Folder kosong: `Transfer data`, `DISC Test`, `INSTALL APPS BACKUP WINDOWS`, `New folder`, `RAY\BEASISWA SINGAPORE`, `RAY\Photo Bayaran`, `RAY\Olahraga`, `Designer\Yung`, `Designer\Stella`, `Designer\Audrey Subrata`, `99 Archive\Work\Deeeplabs\Slip Gaji`, `99 Archive\Work\RGA\UI UX Guide`, `99 Archive\Work\Metromobile\GG`, `02 Personal Admin\Home\Freja\Downloads` | 0 | Kosong (cek ulang kosong sebelum dipindah) |
| `RAY`, `ET CETERA`, `DESIGN FROMAGE` (kalau sudah kosong) | 0 | Folder asal yang sudah kosong |

**Tidak masuk Fase 6 (keputusan Ray dulu):** video besar (Agentic AI demo 2,2 GB, Dealls .mkv 2,0 GB, RAY\Video Perkenalan 1,0 GB, DEEEPLABS Screen Record + .mpk 0,6 GB, GMG video 0,7 GB), foto duplicate di MEMORIES (Bali 2022 with Cindy vs Photo Dec 2022 2,1 GB, View Panorama vs View_Panorama 739 MB), keputusan IMG_E vs original (7,7 GB), Music (3,2 GB), `Saved Games`.

**Checkpoint.**

---

## 6. Output akhir yang diminta dari agent
1. Ringkasan per fase: berapa item dipindah, berapa gagal, berapa dilewati.
2. Daftar baris yang tidak bisa dijalankan (path tidak ada / nama beda), dengan alasannya.
3. Daftar semua item `CHECK` dan `[private]` yang menunggu keputusan Ray.
4. Ukuran `_TO DELETE (review)` dan isi top level `G:\My Drive` setelah selesai (harus 10 item + `_Reorg` + `_TO DELETE (review)`).
5. Lokasi file log.
