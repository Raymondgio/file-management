[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$Wave = 'wave-1',
    [string]$FilterBefore = '',
    [string]$LogPath = 'G:\My Drive\_Reorg\reorg-log-2026-12.csv'
)

$ErrorActionPreference = 'Stop'
$DriveRoot = 'G:\My Drive'

if (-not (Test-Path -LiteralPath $LogPath)) {
    throw "Log file not found: $LogPath"
}

$rows = Import-Csv -LiteralPath $LogPath | Where-Object {
    $_.wave -eq $Wave -and $_.result -eq 'MOVED' -and ($FilterBefore -eq '' -or $_.before -like "*$FilterBefore*")
}

# Reverse order so nested/dependent moves undo safely
[array]::Reverse($rows)

$restored = 0; $skipped = 0; $failed = 0
foreach ($r in $rows) {
    $src = Join-Path $DriveRoot $r.after
    $dst = Join-Path $DriveRoot $r.before
    try {
        if (-not (Test-Path -LiteralPath $src)) {
            Write-Output "[SKIP_MISSING] $($r.after)"
            $skipped++
            continue
        }
        if (Test-Path -LiteralPath $dst) {
            Write-Output "[SKIP_TARGET_EXISTS] $($r.before)"
            $skipped++
            continue
        }
        $dstParent = Split-Path -Path $dst -Parent
        if ($WhatIfPreference) {
            Move-Item -LiteralPath $src -Destination $dst -WhatIf
            $restored++
        } else {
            if (-not (Test-Path -LiteralPath $dstParent)) {
                New-Item -ItemType Directory -Path $dstParent -Force | Out-Null
            }
            Move-Item -LiteralPath $src -Destination $dst -ErrorAction Stop
            Write-Output "[RESTORED] $($r.after) -> $($r.before)"
            $restored++
        }
    } catch {
        Write-Output "[FAILED] $($r.after) : $($_.Exception.Message)"
        $failed++
    }
}
Write-Output "=== RECOVERY SUMMARY (WhatIf=$WhatIfPreference) ==="
Write-Output "Restored: $restored | Skipped: $skipped | Failed: $failed"
