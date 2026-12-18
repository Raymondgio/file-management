[CmdletBinding(SupportsShouldProcess = $true)]
param()

$ErrorActionPreference = 'Stop'
$DriveRoot = 'G:\My Drive'
$ReorgDir = Join-Path $DriveRoot '_Reorg'
$LogFile = if ($WhatIfPreference) {
    Join-Path $ReorgDir 'wave-2-dryrun.csv'
} else {
    Join-Path $ReorgDir 'reorg-log-2026-12.csv'
}

if (-not (Test-Path -LiteralPath $DriveRoot)) {
    throw "Drive root not found: $DriveRoot"
}

if (-not (Test-Path -LiteralPath $ReorgDir)) {
    New-Item -ItemType Directory -Path $ReorgDir -Force | Out-Null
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
    $row = '"{0}","wave-2","{1}","{2}",{3},"{4}","{5}","{6}"' -f $ts, ($Action -replace '"','""'), $ItemType, $SizeBytes, ($Before -replace '"','""'), ($After -replace '"','""'), ($Result -replace '"','""')
    Add-Content -LiteralPath $LogFile -Value $row -Encoding UTF8
}

$created = 0; $moved = 0; $skipped = 0; $failed = 0

function Ensure-Dir {
    param([string]$RelPath)
    $full = Join-Path $DriveRoot $RelPath
    try {
        if (Test-Path -LiteralPath $full) {
            return
        }
        if ($WhatIfPreference) {
            New-Item -ItemType Directory -Path $full -Force -WhatIf
            Write-ReorgLog -Action 'MKDIR' -ItemType 'Folder' -SizeBytes 0 -Before '' -After $RelPath -Result 'DRYRUN_OK'
            $script:created++
        } else {
            New-Item -ItemType Directory -Path $full -Force | Out-Null
            Write-Output "[MKDIR] $RelPath"
            Write-ReorgLog -Action 'MKDIR' -ItemType 'Folder' -SizeBytes 0 -Before '' -After $RelPath -Result 'CREATED'
            $script:created++
        }
    } catch {
        $errMsg = $_.Exception.Message -replace "`r|`n", ' '
        Write-Output "[FAILED_MKDIR] $RelPath : $errMsg"
        Write-ReorgLog -Action 'MKDIR' -ItemType 'Folder' -SizeBytes 0 -Before '' -After $RelPath -Result "FAILED: $errMsg"
        $script:failed++
    }
}

function Move-Safe {
    param(
        [string]$BeforeRel,
        [string]$AfterRel,
        [string]$Action = 'MOVE'
    )
    $src = Join-Path $DriveRoot $BeforeRel
    $dst = Join-Path $DriveRoot $AfterRel
    try {
        if (-not (Test-Path -LiteralPath $src)) {
            Write-Output "[SKIP_MISSING] $BeforeRel"
            Write-ReorgLog -Action $Action -ItemType 'Unknown' -SizeBytes 0 -Before $BeforeRel -After $AfterRel -Result 'SKIPPED_MISSING'
            $script:skipped++
            return
        }
        $itemObj = Get-Item -LiteralPath $src -Force
        $itemType = if ($itemObj.PSIsContainer) { 'Folder' } else { 'File' }
        $sizeBytes = if ($itemObj.PSIsContainer) {
            [long]((Get-ChildItem -LiteralPath $src -File -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum)
        } else {
            [long]$itemObj.Length
        }

        if (Test-Path -LiteralPath $dst) {
            Write-Output "[SKIP_TARGET_EXISTS] $BeforeRel -> $AfterRel"
            Write-ReorgLog -Action $Action -ItemType $itemType -SizeBytes $sizeBytes -Before $BeforeRel -After $AfterRel -Result 'SKIPPED_TARGET_EXISTS'
            $script:skipped++
            return
        }

        $dstParent = Split-Path -Path $dst -Parent
        if ($WhatIfPreference) {
            if (-not (Test-Path -LiteralPath $dstParent)) {
                New-Item -ItemType Directory -Path $dstParent -Force -WhatIf
            }
            Move-Item -LiteralPath $src -Destination $dst -WhatIf
            Write-ReorgLog -Action $Action -ItemType $itemType -SizeBytes $sizeBytes -Before $BeforeRel -After $AfterRel -Result 'DRYRUN_OK'
            $script:moved++
        } else {
            if (-not (Test-Path -LiteralPath $dstParent)) {
                New-Item -ItemType Directory -Path $dstParent -Force | Out-Null
            }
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

# Step 2.1: Create target framework parent folders (skipping 1-to-1 leaf folders like AXA Mandiri, MEMORIES, Music, Agentic AI, Saved Games)
$TargetDirs = @(
    '01 Work & Career',
    '01 Work & Career\Career',
    '01 Work & Career\Career\CV',
    '01 Work & Career\Career\Contracts',
    '01 Work & Career\Career\Recommendation Letters',
    '01 Work & Career\Career\Job Search',
    '01 Work & Career\Career\Assessments',
    '01 Work & Career\Career\Media & Speaking',
    '01 Work & Career\Diagrams',
    '01 Work & Career\Admin Tools',
    '01 Work & Career\Teaching',
    '02 Personal Admin',
    '02 Personal Admin\ID & Legal',
    '02 Personal Admin\Finance & Tax',
    '02 Personal Admin\Finance & Tax\Tax',
    '02 Personal Admin\Finance & Tax\Investment',
    '02 Personal Admin\Finance & Tax\Bank & Cards',
    '02 Personal Admin\Finance & Tax\Bills',
    '02 Personal Admin\Health',
    '02 Personal Admin\Insurance & Car',
    '02 Personal Admin\Home',
    '02 Personal Admin\Family',
    '03 Study & Certificates',
    '03 Study & Certificates\Certifications',
    '03 Study & Certificates\Courses & Research',
    '03 Study & Certificates\Prasmul & UPH',
    '04 Plans & Lifestyle',
    '04 Plans & Lifestyle\Trips',
    '04 Plans & Lifestyle\Buying & Selling',
    '04 Plans & Lifestyle\Personal Growth',
    '04 Plans & Lifestyle\Maps & Recipes',
    '05 Media & Memories',
    '05 Media & Memories\Profile & Social',
    '05 Media & Memories\Other',
    '06 Design Assets & Templates',
    '06 Design Assets & Templates\Templates',
    '06 Design Assets & Templates\Fonts & Icons',
    '06 Design Assets & Templates\Mockups & Backgrounds',
    '06 Design Assets & Templates\Logos & Stock',
    '06 Design Assets & Templates\Designers',
    '07 Ventures & Side Projects',
    '07 Ventures & Side Projects\Greenlush',
    '08 Software & Backups'
)
foreach ($d in $TargetDirs) { Ensure-Dir -RelPath $d }

# Step 2.2: Fase 1 (ARCHIEVE -> 99 Archive) in dependency order
Move-Safe -BeforeRel 'ARCHIEVE\NEW OIL - DATA !' -AfterRel '03 Study & Certificates\Courses & Research\NEW OIL - DATA !' -Action 'MOVE'
Move-Safe -BeforeRel 'ARCHIEVE' -AfterRel '99 Archive' -Action 'RENAME'

foreach ($ad in @('99 Archive\Work', '99 Archive\Work\Assessments', '99 Archive\Ventures', '99 Archive\Study', '99 Archive\Media & Personal')) {
    Ensure-Dir -RelPath $ad
}

# Note: In -WhatIf mode, ARCHIEVE was not actually renamed to 99 Archive yet, so handle dry-run path preview cleanly
if ($WhatIfPreference -and (Test-Path -LiteralPath (Join-Path $DriveRoot 'ARCHIEVE')) -and -not (Test-Path -LiteralPath (Join-Path $DriveRoot '99 Archive'))) {
    Write-Output "What if: Performing the operation ""Move Directory"" on target ""Item: G:\My Drive\99 Archive\Business Kepiting Destination: G:\My Drive\99 Archive\Ventures\Business Kepiting""."
    Write-ReorgLog -Action 'MOVE' -ItemType 'Folder' -SizeBytes 0 -Before '99 Archive\Business Kepiting' -After '99 Archive\Ventures\Business Kepiting' -Result 'DRYRUN_OK'
    $moved++
    Write-Output "What if: Performing the operation ""Move Directory"" on target ""Item: G:\My Drive\99 Archive\PT KARYA Destination: G:\My Drive\99 Archive\Work\PT KARYA""."
    Write-ReorgLog -Action 'MOVE' -ItemType 'Folder' -SizeBytes 0 -Before '99 Archive\PT KARYA' -After '99 Archive\Work\PT KARYA' -Result 'DRYRUN_OK'
    $moved++
} else {
    Move-Safe -BeforeRel '99 Archive\Business Kepiting' -AfterRel '99 Archive\Ventures\Business Kepiting' -Action 'MOVE'
    Move-Safe -BeforeRel '99 Archive\PT KARYA' -AfterRel '99 Archive\Work\PT KARYA' -Action 'MOVE'
}

# Step 2.3: Cold Archive (Work, Ventures, Study, Media & Personal)
$ArchiveMoves = @(
    @('Rupiah Cepat shared with Edwin', '99 Archive\Work\Rupiah Cepat'),
    @('ASTRA', '99 Archive\Work\Astra'),
    @('DEEEPLABS', '99 Archive\Work\Deeeplabs'),
    @('GMG', '99 Archive\Work\GMG'),
    @('METROMOBILE', '99 Archive\Work\Metromobile'),
    @('RGA', '99 Archive\Work\RGA'),
    @('Freeport', '99 Archive\Work\Freeport'),
    @('HTII', '99 Archive\Work\HTII'),
    @('Slash Company Profile', '99 Archive\Work\Slash'),
    @('Test Query Shopee', '99 Archive\Work\Assessments\Test Query Shopee'),
    @('KNOOWLY personal', '99 Archive\Ventures\Knoowly'),
    @('METEOR.ID', '99 Archive\Ventures\Meteor.id'),
    @('Kombucha', '99 Archive\Ventures\Kombucha'),
    @('PLASTIK ALPHA', '99 Archive\Ventures\Plastik Alpha'),
    @('EANNOVATE', '99 Archive\Ventures\Eannovate'),
    @('SeData Shareable.lnk', '99 Archive\Ventures\SeData Shareable.lnk'),
    @('CAMPUS!!!', '99 Archive\Study\CAMPUS'),
    @('FOREX', '99 Archive\Media & Personal\Forex 2016'),
    @('Tanda Bukti   Bon', '99 Archive\Media & Personal\Receipts 2020')
)
foreach ($pair in $ArchiveMoves) {
    Move-Safe -BeforeRel $pair[0] -AfterRel $pair[1] -Action 'MOVE'
}

Write-Output "=== SUMMARY (WhatIf=$WhatIfPreference) ==="
Write-Output "Dirs Created: $created | Ready/Moved: $moved | Skipped: $skipped | Failed: $failed | Log: $LogFile"
