<#
.SYNOPSIS
    Checks that the tools needed by the workspace are installed.
.DESCRIPTION
    Required: git, gh (logged in). Needed per repository: Python 3.14, .NET SDK, Node.js.
    Optional: codex. Exits with code 1 if a required tool is missing.
#>
$ErrorActionPreference = 'Continue'

function Get-ToolVersion {
    param([string]$Command, [string[]]$Arguments)
    if (-not (Get-Command $Command -ErrorAction SilentlyContinue)) { return $null }
    $out = & $Command @Arguments 2>&1
    if ($LASTEXITCODE -ne 0) { return $null }
    return ("$(@($out)[0])").Trim()
}

$rows = @()
$missingRequired = $false

function Add-Row {
    param([string]$Name, [string]$Needed, [bool]$Required, $Version, [string]$Hint)
    $ok = [bool]$Version
    if (-not $ok -and $Required) { $script:missingRequired = $true }
    $state = if ($ok) { 'OK' } elseif ($Required) { 'MISSING' } else { 'missing' }
    $script:rows += [pscustomobject]@{
        Tool    = $Name
        Status  = $state
        Version = if ($ok) { $Version } else { $Hint }
        Needed  = $Needed
    }
}

Add-Row 'git' 'everything' $true (Get-ToolVersion 'git' @('--version')) 'install Git for Windows'
Add-Row 'gh' 'pull requests, review comments' $true (Get-ToolVersion 'gh' @('--version')) 'install the GitHub CLI'

# gh login state
if (Get-Command gh -ErrorAction SilentlyContinue) {
    & gh auth status *> $null
    $authOk = ($LASTEXITCODE -eq 0)
    Add-Row 'gh login' 'pull requests, private repos' $true $(if ($authOk) { 'logged in' } else { $null }) 'run: gh auth login'
}

# Python 3.14 via the py launcher, or python on PATH
$py = $null
if (Get-Command py -ErrorAction SilentlyContinue) {
    $py = Get-ToolVersion 'py' @('-3.14', '--version')
}
if (-not $py) {
    $candidate = Get-ToolVersion 'python' @('--version')
    if ($candidate -and $candidate -match '^Python 3\.14') { $py = $candidate }
}
Add-Row 'python 3.14' 'arch-ai-model' $false $py 'install Python 3.14 (python.org) and the py launcher'

Add-Row 'dotnet' 'arch-ai-api' $false (Get-ToolVersion 'dotnet' @('--version')) 'install the .NET SDK'
Add-Row 'node' 'arch-ai-fe' $false (Get-ToolVersion 'node' @('--version')) 'install Node.js'
Add-Row 'npm' 'arch-ai-fe' $false (Get-ToolVersion 'npm' @('--version')) 'comes with Node.js'
Add-Row 'codex' 'coding agent (optional)' $false (Get-ToolVersion 'codex' @('--version')) 'install Codex CLI if you use it'

# Out-String keeps the table visible when output is captured (for example by a coding agent).
Write-Host ($rows | Format-Table -AutoSize | Out-String -Width 200)

if ($missingRequired) {
    Write-Host 'Required tools are missing. Fix them before running onboard.ps1.' -ForegroundColor Red
    exit 1
}
Write-Host 'Required tools are present.' -ForegroundColor Green
exit 0
