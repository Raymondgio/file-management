[CmdletBinding(SupportsShouldProcess = $true)]
param()

$ErrorActionPreference = 'Stop'
$DriveRoot = 'G:\My Drive'
$ReorgDir = Join-Path $DriveRoot '_Reorg'
$DeleteRoot = Join-Path $DriveRoot '_TO DELETE (review)'
$LogFile = if ($WhatIfPreference) {
    Join-Path $ReorgDir 'wave-3-dryrun.csv'
} else {
    Join-Path $ReorgDir 'reorg-log-2026-12.csv'
}

if (-not (Test-Path -LiteralPath $DriveRoot)) { throw "Drive root not found: $DriveRoot" }
if (-not (Test-Path -LiteralPath $ReorgDir)) { New-Item -ItemType Directory -Path $ReorgDir -Force | Out-Null }
if ($WhatIfPreference -or -not (Test-Path -LiteralPath $LogFile)) {
    "time,wave,action,item_type,size_bytes,before,after,result" | Set-Content -LiteralPath $LogFile -Encoding UTF8
}

function Write-ReorgLog {
    param([string]$Action, [string]$ItemType, [long]$SizeBytes, [string]$Before, [string]$After, [string]$Result)
    $ts = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ss')
    $row = '"{0}","wave-3","{1}","{2}",{3},"{4}","{5}","{6}"' -f $ts, ($Action -replace '"','""'), $ItemType, $SizeBytes, ($Before -replace '"','""'), ($After -replace '"','""'), ($Result -replace '"','""')
    Add-Content -LiteralPath $LogFile -Value $row -Encoding UTF8
}

$moved = 0; $skipped = 0; $failed = 0

function Move-Safe {
    param([string]$BeforeRel, [string]$AfterRel, [string]$Action = 'MOVE')
    $src = Join-Path $DriveRoot $BeforeRel
    $dst = Join-Path $DriveRoot $AfterRel
    try {
        if (-not (Test-Path -LiteralPath $src)) {
            Write-Output "[SKIP_MISSING] $BeforeRel"
            Write-ReorgLog -Action $Action -ItemType 'Unknown' -SizeBytes 0 -Before $BeforeRel -After $AfterRel -Result 'SKIPPED_MISSING'
            $script:skipped++; return
        }
        $itemObj = Get-Item -LiteralPath $src -Force
        $itemType = if ($itemObj.PSIsContainer) { 'Folder' } else { 'File' }
        $sizeBytes = if ($itemObj.PSIsContainer) {
            [long]((Get-ChildItem -LiteralPath $src -File -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum)
        } else { [long]$itemObj.Length }

        if (Test-Path -LiteralPath $dst) {
            Write-Output "[SKIP_TARGET_EXISTS] $BeforeRel -> $AfterRel"
            Write-ReorgLog -Action $Action -ItemType $itemType -SizeBytes $sizeBytes -Before $BeforeRel -After $AfterRel -Result 'SKIPPED_TARGET_EXISTS'
            $script:skipped++; return
        }
        $dstParent = Split-Path -Path $dst -Parent
        if ($WhatIfPreference) {
            if (-not (Test-Path -LiteralPath $dstParent)) { New-Item -ItemType Directory -Path $dstParent -Force -WhatIf }
            Move-Item -LiteralPath $src -Destination $dst -WhatIf
            Write-ReorgLog -Action $Action -ItemType $itemType -SizeBytes $sizeBytes -Before $BeforeRel -After $AfterRel -Result 'DRYRUN_OK'
            $script:moved++
        } else {
            if (-not (Test-Path -LiteralPath $dstParent)) { New-Item -ItemType Directory -Path $dstParent -Force | Out-Null }
            Move-Item -LiteralPath $src -Destination $dst -ErrorAction Stop
            Write-Output "[$Action] $BeforeRel -> $AfterRel"
            Write-ReorgLog -Action $Action -ItemType $itemType -SizeBytes $sizeBytes -Before $BeforeRel -After $AfterRel -Result 'MOVED'
            $script:moved++
        }
    } catch {
        $errMsg = $_.Exception.Message -replace "`r|`n", ' '
        Write-Output "[FAILED] $BeforeRel : $errMsg"
        Write-ReorgLog -Action $Action -ItemType 'Unknown' -SizeBytes 0 -Before $BeforeRel -After $AfterRel -Result "FAILED: $errMsg"
        $script:failed++
    }
}

function Merge-Safe {
    param([string]$BeforeRel, [string]$AfterRel)
    $srcDir = Join-Path $DriveRoot $BeforeRel
    $dstDir = Join-Path $DriveRoot $AfterRel
    if (-not (Test-Path -LiteralPath $srcDir)) {
        Write-Output "[SKIP_MISSING] $BeforeRel"
        Write-ReorgLog -Action 'MERGE' -ItemType 'Folder' -SizeBytes 0 -Before $BeforeRel -After $AfterRel -Result 'SKIPPED_MISSING'
        $script:skipped++; return
    }
    $srcBaseName = Split-Path -Path $BeforeRel -Leaf
    $children = @(Get-ChildItem -LiteralPath $srcDir -Force)
    foreach ($ch in $children) {
        if ($ch.Name -eq 'desktop.ini') { continue }
        $childRel = "$BeforeRel\$($ch.Name)"
        $targetRel = "$AfterRel\$($ch.Name)"
        $targetFull = Join-Path $DriveRoot $targetRel
        if (Test-Path -LiteralPath $targetFull) {
            if (-not $ch.PSIsContainer) {
                $base = [System.IO.Path]::GetFileNameWithoutExtension($ch.Name)
                $ext = [System.IO.Path]::GetExtension($ch.Name)
                $targetRel = "$AfterRel\$base (from $srcBaseName)$ext"
                Move-Safe -BeforeRel $childRel -AfterRel $targetRel -Action 'MERGE_ITEM'
            } else {
                Merge-Safe -BeforeRel $childRel -AfterRel $targetRel
            }
        } else {
            Move-Safe -BeforeRel $childRel -AfterRel $targetRel -Action 'MERGE_ITEM'
        }
    }
    # Stage now-empty source folder to _TO DELETE (review)
    $emptyDstRel = "_TO DELETE (review)\" + $BeforeRel
    if (Test-Path -LiteralPath (Join-Path $DriveRoot $emptyDstRel)) {
        $emptyDstRel = "_TO DELETE (review)\$BeforeRel (empty merged)"
    }
    if ($WhatIfPreference) {
        Move-Safe -BeforeRel $BeforeRel -AfterRel $emptyDstRel -Action 'MOVE_EMPTY_MERGED_SRC'
    } else {
        $rem = @(Get-ChildItem -LiteralPath $srcDir -Force | Where-Object { $_.Name -ne 'desktop.ini' })
        if ($rem.Count -eq 0) {
            Move-Safe -BeforeRel $BeforeRel -AfterRel $emptyDstRel -Action 'MOVE_EMPTY_MERGED_SRC'
        } else {
            Write-Output "[KEEP_NONEMPTY] $BeforeRel (remaining=$($rem.Count))"
        }
    }
}

# 1. 03 Study & Certificates
Move-Safe 'PMP' '03 Study & Certificates\Certifications\PMP'
if ($WhatIfPreference) {
    Write-Output "What if: Performing the operation ""Merge Directory"" on target ""Item: G:\My Drive\PMP Contoh Soal Destination: G:\My Drive\03 Study & Certificates\Certifications\PMP""."
    Write-ReorgLog -Action 'MERGE' -ItemType 'Folder' -SizeBytes 0 -Before 'PMP Contoh Soal' -After '03 Study & Certificates\Certifications\PMP' -Result 'DRYRUN_OK'
    $moved++
} else {
    Merge-Safe 'PMP Contoh Soal' '03 Study & Certificates\Certifications\PMP'
}
Move-Safe 'Six Sigma' '03 Study & Certificates\Certifications\Six Sigma'
Move-Safe 'RevoU Whitebelt TDAI' '03 Study & Certificates\Certifications\RevoU TDAI'
Move-Safe 'Microsoft Training' '03 Study & Certificates\Certifications\Microsoft'
Move-Safe 'Prudent' '03 Study & Certificates\Certifications\AML'
Move-Safe 'SCRUM' '03 Study & Certificates\Courses & Research\Scrum'
Move-Safe 'MANDARIN' '03 Study & Certificates\Courses & Research\Mandarin'
if ($WhatIfPreference) {
    Write-Output "What if: Performing the operation ""Merge Directory"" on target ""Item: G:\My Drive\EM Easy Mandarin Destination: G:\My Drive\03 Study & Certificates\Courses & Research\Mandarin""."
    Write-ReorgLog -Action 'MERGE' -ItemType 'Folder' -SizeBytes 0 -Before 'EM Easy Mandarin' -After '03 Study & Certificates\Courses & Research\Mandarin' -Result 'DRYRUN_OK'
    $moved++
} else {
    Merge-Safe 'EM Easy Mandarin' '03 Study & Certificates\Courses & Research\Mandarin'
}
Move-Safe 'EBOOK' '03 Study & Certificates\Courses & Research\Ebooks'
Move-Safe 'Academia Saved Papers' '03 Study & Certificates\Courses & Research\Papers'
Merge-Safe 'UPH' '03 Study & Certificates\Prasmul & UPH'

# 2. 04 Plans & Lifestyle
Move-Safe 'HOLIDAY FAMILY' '04 Plans & Lifestyle\Trips\HOLIDAY FAMILY'
Move-Safe 'Bali with Valen' '04 Plans & Lifestyle\Trips\Bali 2025 with Valen'
Move-Safe 'Ray & Valen Slides' '04 Plans & Lifestyle\Ray & Valen Slides'
Move-Safe 'Jual laptop ASUS ROG G533ZM' '04 Plans & Lifestyle\Buying & Selling\Jual laptop ASUS ROG'
Move-Safe 'Peta Jakarta Ferdie' '04 Plans & Lifestyle\Maps & Recipes\Peta Jakarta Ferdie'
Merge-Safe 'RECIPE MAKANAN SEHAT' '04 Plans & Lifestyle\Maps & Recipes'

# 3. 06 Design Assets & Templates + Travail
Merge-Safe 'Template' '06 Design Assets & Templates\Templates'
Move-Safe 'Presentation PPT Contoh' '06 Design Assets & Templates\Templates\PPT Examples'
Merge-Safe 'Designer' '06 Design Assets & Templates\Designers'
if ($WhatIfPreference) {
    Write-Output "What if: Performing the operation ""Move File"" on target ""Item: G:\My Drive\Isabella Beatrix Designer\Invoice.psd Destination: G:\My Drive\06 Design Assets & Templates\Designers\Isabella Beatrix Designer\Invoice.psd""."
    Write-ReorgLog -Action 'MOVE' -ItemType 'File' -SizeBytes 3065233 -Before 'Isabella Beatrix Designer\Invoice.psd' -After '06 Design Assets & Templates\Designers\Isabella Beatrix Designer\Invoice.psd' -Result 'DRYRUN_OK'
    $moved++
} else {
    Move-Safe 'Isabella Beatrix Designer\Invoice.psd' '06 Design Assets & Templates\Designers\Isabella Beatrix Designer\Invoice.psd'
}
Move-Safe 'Isabella Beatrix Designer' '_TO DELETE (review)\Isabella Beatrix Designer' 'MOVE_TO_DELETE'
Move-Safe 'Shutter Stock & Getty' '06 Design Assets & Templates\Logos & Stock\Stock Photos'
Move-Safe 'KELFIN LIUS' '06 Design Assets & Templates\Logos & Stock\KELFIN LIUS'

# DESIGN FROMAGE split
Move-Safe 'DESIGN FROMAGE\FONT' '06 Design Assets & Templates\Fonts & Icons\Fonts'
Move-Safe 'DESIGN FROMAGE\ICON FLATICON' '06 Design Assets & Templates\Fonts & Icons\Flaticon'
Move-Safe 'DESIGN FROMAGE\Template PSD Mobile' '06 Design Assets & Templates\Mockups & Backgrounds\Template PSD Mobile'
Move-Safe 'DESIGN FROMAGE\TEMPLATE APPS MOBILE' '06 Design Assets & Templates\Mockups & Backgrounds\Template Apps Mobile'
Move-Safe 'DESIGN FROMAGE\ISOMETRIC CONTOH' '06 Design Assets & Templates\Mockups & Backgrounds\Isometric'
Move-Safe 'DESIGN FROMAGE\Background Texture' '06 Design Assets & Templates\Mockups & Backgrounds\Background Texture'
Move-Safe 'DESIGN FROMAGE\ASET GAMBAR' '06 Design Assets & Templates\Logos & Stock\Aset Gambar'
foreach ($img in @('letter U.png','per4an.png','per3an.png','lurus.png','Stop.png','belok1.png','belok2.png','Untitled-1.png','PSD nya jalanan.psd')) {
    Move-Safe "DESIGN FROMAGE\GAMBAR JALANAN\$img" "06 Design Assets & Templates\Logos & Stock\Icons Jalanan\$img"
}
Move-Safe 'DESIGN FROMAGE\GAMBAR JALANAN\BP Report 2019 v3.pptx' '99 Archive\Work\BP Report 2019 v3.pptx'
Move-Safe 'DESIGN FROMAGE\GAMBAR JALANAN' '_TO DELETE (review)\DESIGN FROMAGE\GAMBAR JALANAN' 'MOVE_TO_DELETE'
Move-Safe 'DESIGN FROMAGE' '99 Archive\Ventures\Design Fromage'
Move-Safe 'Travail' '99 Archive\Ventures\Design Fromage\Travail_TopLevel'

# 4. 07 Ventures & Side Projects
Move-Safe 'Agentic AI' '07 Ventures & Side Projects\Agentic AI'
Merge-Safe 'GREENLUSH' '07 Ventures & Side Projects\Greenlush'
Merge-Safe 'METEORGARDEN GREENLUSH' '07 Ventures & Side Projects\Greenlush'

# 5. 08 Software & Backups
Move-Safe 'Saved Games' '08 Software & Backups\Saved Games'

Write-Output "=== SUMMARY (WhatIf=$WhatIfPreference) ==="
Write-Output "Ready/Moved: $moved | Skipped: $skipped | Failed: $failed | Log: $LogFile"
