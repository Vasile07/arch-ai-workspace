<#
.SYNOPSIS
    Clones or updates the repositories listed in repos.json into repos\.
.PARAMETER Repo
    Only this repository (by name).
.PARAMETER Setup
    Also run each repository's setup commands (for example create a virtual environment and install).
.PARAMETER Verify
    Also run each repository's checks (lint, tests, ...). Repositories without checks are reported as such.
.NOTES
    Existing clones are only fetched, never pulled or reset, so local work is never overwritten.
    Optional repositories that cannot be cloned (for example no access) are skipped.
#>
[CmdletBinding()]
param(
    [string]$Repo,
    [switch]$Setup,
    [switch]$Verify
)

$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
$manifestPath = Join-Path $root 'repos.json'
if (-not (Test-Path $manifestPath)) { Write-Host "repos.json not found at $manifestPath" -ForegroundColor Red; exit 1 }
$manifest = Get-Content -Raw -Path $manifestPath | ConvertFrom-Json
$reposDir = Join-Path $root 'repos'
if (-not (Test-Path $reposDir)) { New-Item -ItemType Directory -Path $reposDir | Out-Null }

function Invoke-InRepo {
    # Runs a command in the repository folder, using its .venv when env is "venv". Returns the exit code.
    param([string]$Path, [string]$EnvKind, [string]$Command)
    Push-Location $Path
    $oldPath = $env:PATH
    try {
        $venvScripts = Join-Path $Path '.venv\Scripts'
        if ($EnvKind -eq 'venv' -and (Test-Path $venvScripts)) { $env:PATH = "$venvScripts;$env:PATH" }
        $global:LASTEXITCODE = 0
        try {
            # Out-Host keeps the command output on screen and out of this function's return value.
            Invoke-Expression $Command | Out-Host
        }
        catch {
            # For example: the command was not found.
            Write-Host "  error: $($_.Exception.Message)" -ForegroundColor Red
            return 1
        }
        return [int]$LASTEXITCODE
    }
    finally {
        $env:PATH = $oldPath
        Pop-Location
    }
}

$summary = @()
$requiredFailed = $false

foreach ($r in $manifest.repos) {
    if ($Repo -and $r.name -ne $Repo) { continue }
    $dest = Join-Path $reposDir $r.name
    $state = ''
    $present = $false

    if (Test-Path (Join-Path $dest '.git')) {
        Write-Host "[$($r.name)] exists, fetching..."
        & git -C $dest fetch --quiet
        $state = if ($LASTEXITCODE -eq 0) { 'fetched' } else { 'fetch failed' }
        $present = $true
    }
    else {
        Write-Host "[$($r.name)] cloning..."
        $env:GIT_TERMINAL_PROMPT = '0'
        & git clone --quiet $r.url $dest
        $cloneCode = $LASTEXITCODE
        Remove-Item Env:\GIT_TERMINAL_PROMPT -ErrorAction SilentlyContinue
        if ($cloneCode -eq 0) { $state = 'cloned'; $present = $true }
        elseif ($r.optional) { $state = 'skipped (optional, no access)' }
        else { $state = 'CLONE FAILED'; $requiredFailed = $true }
    }

    $branch = ''; $default = ''; $dirty = ''
    if ($present) {
        $branch = (& git -C $dest rev-parse --abbrev-ref HEAD 2>$null)
        $default = (& git -C $dest symbolic-ref --short refs/remotes/origin/HEAD 2>$null)
        $dirty = if ((& git -C $dest status --porcelain 2>$null)) { 'dirty' } else { 'clean' }
    }

    $setupResult = '-'
    if ($Setup -and $present) {
        if (@($r.setup).Count -eq 0) { $setupResult = 'none defined' }
        else {
            $setupResult = 'ok'
            foreach ($cmd in $r.setup) {
                Write-Host "[$($r.name)] setup: $cmd"
                if ((Invoke-InRepo -Path $dest -EnvKind $r.env -Command $cmd) -ne 0) { $setupResult = 'FAILED'; break }
            }
        }
    }

    $verifyResult = '-'
    if ($Verify -and $present) {
        if (@($r.checks).Count -eq 0) { $verifyResult = 'no checks defined' }
        else {
            $failedChecks = @()
            foreach ($check in $r.checks) {
                Write-Host "[$($r.name)] check '$($check.name)': $($check.run)"
                if ((Invoke-InRepo -Path $dest -EnvKind $r.env -Command $check.run) -ne 0) { $failedChecks += $check.name }
            }
            $verifyResult = if ($failedChecks.Count -eq 0) { 'all passed' } else { 'FAILED: ' + ($failedChecks -join ', ') }
        }
    }

    $summary += [pscustomobject]@{
        Repo    = $r.name
        State   = $state
        Branch  = $branch
        Default = $default
        Tree    = $dirty
        Setup   = $setupResult
        Checks  = $verifyResult
    }
}

if (-not $summary) {
    Write-Host "No repository matched '$Repo'." -ForegroundColor Red
    exit 1
}

Write-Host ''
# Out-String keeps the table visible when output is captured (for example by a coding agent).
Write-Host ($summary | Format-Table -AutoSize | Out-String -Width 200)

if ($requiredFailed) {
    Write-Host 'A required repository could not be cloned. Check your network and `gh auth status`.' -ForegroundColor Red
    exit 1
}
$failedSteps = @($summary | Where-Object { $_.Setup -like 'FAILED*' -or $_.Checks -like 'FAILED*' })
if ($failedSteps.Count -gt 0) {
    Write-Host 'Setup or checks failed for: ' ($failedSteps.Repo -join ', ') -ForegroundColor Red
    exit 1
}
exit 0
