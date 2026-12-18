[CmdletBinding(SupportsShouldProcess = $true)]
param()

$ErrorActionPreference = 'Stop'
$DriveRoot = 'G:\My Drive'
$ReorgDir = Join-Path $DriveRoot '_Reorg'
$DeleteRoot = Join-Path $DriveRoot '_TO DELETE (review)'
$LogFile = if ($WhatIfPreference) {
    Join-Path $ReorgDir 'wave-1-dryrun.csv'
} else {
    Join-Path $ReorgDir 'reorg-log-2026-12.csv'
}

if (-not (Test-Path -LiteralPath $DriveRoot)) {
    throw "Drive root not found: $DriveRoot"
}

if (-not (Test-Path -LiteralPath $ReorgDir)) {
    New-Item -ItemType Directory -Path $ReorgDir -Force | Out-Null
}

if (-not $WhatIfPreference -and -not (Test-Path -LiteralPath $DeleteRoot)) {
    New-Item -ItemType Directory -Path $DeleteRoot -Force | Out-Null
}

if ($WhatIfPreference -or -not (Test-Path -LiteralPath $LogFile)) {
    "time,wave,action,item_type,size_bytes,before,after,result" | Set-Content -LiteralPath $LogFile -Encoding UTF8
}

function Write-ReorgLog {
    param(
        [string]$Action,
        [string]$ItemType,
        [long]$SizeBytes,
        [string]$Before,
        [string]$After,
        [string]$Result
    )
    $ts = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ss')
    $row = '"{0}","wave-1","{1}","{2}",{3},"{4}","{5}","{6}"' -f $ts, ($Action -replace '"','""'), $ItemType, $SizeBytes, ($Before -replace '"','""'), ($After -replace '"','""'), ($Result -replace '"','""')
    Add-Content -LiteralPath $LogFile -Value $row -Encoding UTF8
}

# Wave 1 items (38 move operations; Sin Of Solar Empire Mod\Guide.txt moves inside its parent folder)
$Items = @(
    # 1. Empty folders (must still have 0 items including hidden)
    @{ Path = 'New folder'; Rule = 'empty' },
    @{ Path = 'Transfer data'; Rule = 'empty' },
    @{ Path = 'DISC Test'; Rule = 'empty' },
    @{ Path = 'INSTALL APPS BACKUP WINDOWS'; Rule = 'empty' },
    @{ Path = 'Designer\Audrey Subrata'; Rule = 'empty' },
    @{ Path = 'Designer\Stella'; Rule = 'empty' },
    @{ Path = 'Designer\Yung'; Rule = 'empty' },
    @{ Path = 'RAY\BEASISWA SINGAPORE'; Rule = 'empty' },
    @{ Path = 'RAY\Olahraga'; Rule = 'empty' },
    @{ Path = 'RAY\Photo Bayaran'; Rule = 'empty' },
    @{ Path = 'RAY\CV\CV Valen'; Rule = 'empty' },
    @{ Path = 'DEEEPLABS\Slip Gaji'; Rule = 'empty' },
    @{ Path = 'RGA\UI UX Guide'; Rule = 'empty' },
    @{ Path = 'METROMOBILE\GG'; Rule = 'empty' },
    @{ Path = 'Surat Freja\Downloads'; Rule = 'empty' },

    # 2. Temp / Draw.io backup / 0-byte files
    @{ Path = '.$MAKA2.drawio.bkp'; Rule = 'file' },
    @{ Path = '.$MAKA3.drawio.bkp'; Rule = 'file' },
    @{ Path = 'CAR INSURANCE\Zurich dari Rama 2.pdf'; Rule = 'zerobyte' },
    @{ Path = 'Investment\New_Formulir_Pindah_Efek_2022.pdf'; Rule = 'zerobyte' },
    @{ Path = 'RGA\debug.log'; Rule = 'zerobyte' },
    @{ Path = 'Agentic AI\New Text Document.txt'; Rule = 'zerobyte' },
    @{ Path = 'appsheet\data\ProjectTracker-971392414\empty.txt'; Rule = 'zerobyte' },

    # 3. Confirmed SHA-256 identical duplicates already inside AXA MANDIRI
    @{ Path = 'Medical-20261014T075307Z-1-001.zip'; Rule = 'file' },
    @{ Path = 'Worksheet in Business_Case_-_Digisign__Document_Understanding_and_Fraud_Detection_X1_-_Fully_Approved.xlsx'; Rule = 'file' },
    @{ Path = 'Listing Disease.xlsx'; Rule = 'file' },

    # 4. Old installers, game mods, drivers & launcher backups
    @{ Path = 'Sin Of Solar Empire Mod'; Rule = 'dir' },
    @{ Path = 'APPS WAJIB'; Rule = 'dir' },
    @{ Path = 'Photoshop'; Rule = 'dir' },
    @{ Path = 'Nova Launcher'; Rule = 'dir' },
    @{ Path = 'NOVA BACKUP'; Rule = 'dir' },
    @{ Path = 'RAY\Backup Nova'; Rule = 'dir' },
    @{ Path = 'IOS'; Rule = 'dir' },
    @{ Path = 'Wordpress Theme'; Rule = 'dir' },
    @{ Path = 'DRIVER'; Rule = 'dir' },
    @{ Path = 'SIMS 4'; Rule = 'dir' },
    @{ Path = 'NVIDIA SUPPORT'; Rule = 'dir' },
    @{ Path = 'ET CETERA\ALDO'; Rule = 'dir' },
    @{ Path = 'ET CETERA\BACKUP'; Rule = 'dir' }
)

$moved = 0; $skipped = 0; $failed = 0

foreach ($entry in $Items) {
    $rel = $entry.Path
    $rule = $entry.Rule
    $src = Join-Path $DriveRoot $rel
    $dst = Join-Path $DeleteRoot $rel

    try {
        if (-not (Test-Path -LiteralPath $src)) {
            Write-Output "[SKIP_MISSING] $rel"
            Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType 'Unknown' -SizeBytes 0 -Before $rel -After ("_TO DELETE (review)\" + $rel) -Result 'SKIPPED_MISSING'
            $skipped++
            continue
        }

        $itemObj = Get-Item -LiteralPath $src -Force
        $itemType = if ($itemObj.PSIsContainer) { 'Folder' } else { 'File' }
        $sizeBytes = if ($itemObj.PSIsContainer) {
            [long]((Get-ChildItem -LiteralPath $src -File -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum)
        } else {
            [long]$itemObj.Length
        }

        if ($rule -eq 'empty') {
            $children = @(Get-ChildItem -LiteralPath $src -Force)
            if ($children.Count -gt 0) {
                Write-Output "[SKIP_NOT_EMPTY] $rel (items=$($children.Count))"
                Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType $itemType -SizeBytes $sizeBytes -Before $rel -After ("_TO DELETE (review)\" + $rel) -Result "SKIPPED_NOT_EMPTY_$($children.Count)"
                $skipped++
                continue
            }
        } elseif ($rule -eq 'zerobyte') {
            if ($itemObj.Length -ne 0) {
                Write-Output "[SKIP_NONZERO] $rel (size=$($itemObj.Length))"
                Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType $itemType -SizeBytes $sizeBytes -Before $rel -After ("_TO DELETE (review)\" + $rel) -Result "SKIPPED_NONZERO_$($itemObj.Length)"
                $skipped++
                continue
            }
        }

        $dstParent = Split-Path -Path $dst -Parent
        if (Test-Path -LiteralPath $dst) {
            if (-not $itemObj.PSIsContainer) {
                $base = [System.IO.Path]::GetFileNameWithoutExtension($dst)
                $ext = [System.IO.Path]::GetExtension($dst)
                $dst = Join-Path $dstParent ("$base (dup $(Get-Date -Format 'yyyyMMdd-HHmmss'))$ext")
            } else {
                Write-Output "[SKIP_TARGET_EXISTS] $rel -> $dst"
                Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType $itemType -SizeBytes $sizeBytes -Before $rel -After ("_TO DELETE (review)\" + $rel) -Result 'SKIPPED_TARGET_EXISTS'
                $skipped++
                continue
            }
        }

        $dstRel = $dst.Substring($DriveRoot.Length + 1)

        if ($WhatIfPreference) {
            if (-not (Test-Path -LiteralPath $dstParent)) {
                New-Item -ItemType Directory -Path $dstParent -Force -WhatIf
            }
            Move-Item -LiteralPath $src -Destination $dst -WhatIf
            Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType $itemType -SizeBytes $sizeBytes -Before $rel -After $dstRel -Result 'DRYRUN_OK'
            $moved++
        } else {
            if (-not (Test-Path -LiteralPath $dstParent)) {
                New-Item -ItemType Directory -Path $dstParent -Force | Out-Null
            }
            Move-Item -LiteralPath $src -Destination $dst -ErrorAction Stop
            Write-Output "[MOVED] $rel -> $dstRel"
            Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType $itemType -SizeBytes $sizeBytes -Before $rel -After $dstRel -Result 'MOVED'
            $moved++
        }
    } catch {
        $errMsg = $_.Exception.Message -replace "`r|`n", ' '
        Write-Output "[FAILED] $rel : $errMsg"
        Write-ReorgLog -Action 'MOVE_TO_DELETE' -ItemType 'Unknown' -SizeBytes 0 -Before $rel -After ("_TO DELETE (review)\" + $rel) -Result "FAILED: $errMsg"
        $failed++
    }
}

Write-Output "=== SUMMARY (WhatIf=$WhatIfPreference) ==="
Write-Output "Ready/Moved: $moved | Skipped: $skipped | Failed: $failed | Log: $LogFile"
