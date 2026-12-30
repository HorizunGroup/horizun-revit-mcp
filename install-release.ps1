#Requires -Version 5.1
<#
  Download the official Horizun setup from GitHub Releases, verify it against
  SHA256SUMS.txt from the SAME release, check its Authenticode signature, then
  launch it. No Git or .NET SDK.

  Releases since v4.0.1 sign Setup with Authenticode by HORIZUN GROUP S.A.S. A
  signed Setup is launched only when its signature is Valid, its signer's O= is
  HORIZUN GROUP S.A.S. and it is timestamped; -AllowUnsigned is not needed for
  it and relaxes nothing. An older, unsigned Setup still needs the explicit
  -AllowUnsigned acknowledgement (read README.md first).

  Usage:
    powershell -ExecutionPolicy Bypass -File .\install-release.ps1
    powershell -ExecutionPolicy Bypass -File .\install-release.ps1 -Version vX.Y.Z
    Also accepts an older unsigned release:
    & ([scriptblock]::Create((irm https://raw.githubusercontent.com/HorizunGroup/horizun-revit-mcp/main/install-release.ps1))) -AllowUnsigned

  `irm ... | iex` alone cannot pass -AllowUnsigned, so it can never complete an
  unsigned install. This file is kept PURE ASCII on purpose: Windows PowerShell 5.1
  reads a BOM-less file as the ANSI code page, and a BOM would break the irm form
  (it reaches the parser as U+FEFF before the first token).

  The default is a quiet CLI install. It then registers Horizun immediately when
  the selected client is closed, or schedules the registration safely after the
  active client exits. Live verification completes automatically after Revit's
  first start. Pass -Interactive only when the Setup wizard itself is wanted.
#>
[CmdletBinding()]
param(
    [string]$Version = 'latest',
    [ValidateSet('Auto', 'Claude', 'Codex', 'Both', 'None')]
    [string]$Client = 'Both',
    [switch]$KeepDownloadedFiles,
    [switch]$Interactive,
    # Retained for compatibility. Quiet is the 0.9+ default.
    [switch]$Silent,
    [switch]$VerifyOnly,
    [switch]$NoClientCompletion,
    [switch]$NoLiveVerification,
    # Needed only for an older release whose Setup is unsigned: the explicit
    # acknowledgement that the hash detects byte changes but Windows cannot
    # authenticate the publisher. A signed Setup does not need it, and it
    # relaxes no check on a signed Setup.
    [switch]$AllowUnsigned
)
$ErrorActionPreference = 'Stop'

if ($Interactive -and $Silent) { throw '-Interactive and -Silent are mutually exclusive.' }

# Kept in this file deliberately: the documented bootstrap downloads this ONE
# script to a temp folder. A helper beside the repository copy would not exist
# there, so depending on one makes the no-Git installation fail before download.
function Read-HorizunInstallResult {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)][string]$Path,
        [Parameter(Mandatory=$true)][datetime]$StartedLocal,
        [Parameter(Mandatory=$true)][datetime]$FinishedLocal,
        [string]$ExpectedVersion
    )
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Setup returned but wrote no result for this run at $Path. Exit code 0 alone is not proof of a complete install."
    }
    $values = @{}
    foreach ($line in Get-Content -LiteralPath $Path) {
        $at = $line.IndexOf('=')
        if ($at -le 0) { continue }
        $key = $line.Substring(0, $at).Trim()
        if ($values.ContainsKey($key)) { throw "Install result repeats '$key'; refusing an ambiguous report." }
        $values[$key] = $line.Substring($at + 1).Trim()
    }
    foreach ($required in 'version','installed_local','server_installed','any_revit_found','succeeded','failed','fully_installed') {
        if (-not $values.ContainsKey($required)) { throw "Install result is missing '$required'." }
    }
    $stamp = [datetime]::MinValue
    if (-not [datetime]::TryParseExact($values.installed_local, 'yyyy-MM-dd HH:mm:ss',
            [Globalization.CultureInfo]::InvariantCulture,
            [Globalization.DateTimeStyles]::AssumeLocal, [ref]$stamp)) {
        throw "Install result has an invalid installed_local stamp: '$($values.installed_local)'."
    }
    if ($stamp -lt $StartedLocal.AddSeconds(-2) -or $stamp -gt $FinishedLocal.AddMinutes(1)) {
        throw "Install result is not from this run: stamp $stamp, launch $StartedLocal, return $FinishedLocal."
    }
    if ($ExpectedVersion) {
        $want = $ExpectedVersion.TrimStart('v')
        if ($values.version.TrimStart('v') -ne $want) {
            throw "Install result is for version '$($values.version)', expected '$ExpectedVersion'."
        }
    }
    if ($values.server_installed -ne 'yes') { throw "The MCP server was not installed: $($values.server_failure)" }
    if ($values.any_revit_found -ne 'yes') { throw 'No supported Revit installation was found; the add-in was not installed.' }
    if ($values.fully_installed -ne 'yes' -or -not [string]::IsNullOrWhiteSpace($values.failed)) {
        throw "Setup completed only partially. Succeeded: '$($values.succeeded)'. Failed: '$($values.failed)'."
    }
    if ([string]::IsNullOrWhiteSpace($values.succeeded)) {
        throw 'Setup claimed fully_installed=yes but named no successfully installed Revit year.'
    }
    [pscustomobject]$values
}

function Get-HorizunAuthoritativeCompletionStatus([string]$BasePath) {
    $pointer = "$BasePath.current"
    if (Test-Path -LiteralPath $pointer -PathType Leaf) {
        try {
            $generation = (Get-Content -LiteralPath $pointer -Raw).Trim()
            if ($generation -match '^[A-Za-z0-9_-]{8,80}$') {
                $candidate = "$BasePath.generation-$generation.json"
                if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
            }
        } catch { }
    }
    return $BasePath
}

# What the durable completion state means for the bootstrap's own exit. A fresh status
# file is not success by itself: the finisher writes registration_failed just as
# promptly as live_verified. Unknown states are not success either.
function Get-HorizunCompletionOutcome([string]$State) {
    switch ($State) {
        { $_ -in 'installed_and_registered', 'live_verified', 'awaiting_revit', 'waiting_for_client_exit', 'registration_pending' } { return 'ok' }
        'failed_no_client' { return 'no_client' }
        default { return 'failed' }
    }
}

# The trust decision, separated from the file so tests can feed it every
# Authenticode state. A signed Setup is accepted only when it is Valid, its
# signer's O= is HORIZUN GROUP S.A.S. and it is timestamped; an unsigned Setup
# (older releases) only with -AllowUnsigned. Anything else - HashMismatch,
# NotTrusted, another signer, no timestamp - is refused. Both kinds must carry
# the Horizun product metadata.
function Get-HorizunSetupTrust($Signature, $VersionInfo, [bool]$UnsignedAllowed) {
    $publisher = 'HORIZUN GROUP S.A.S.'
    if (([string]$VersionInfo.CompanyName).Trim() -ne 'Horizun Group' -or ([string]$VersionInfo.ProductName).Trim() -ne 'Horizun Revit MCP') {
        throw "Setup does not carry the expected Horizun product metadata. Company='$($VersionInfo.CompanyName)' Product='$($VersionInfo.ProductName)'"
    }
    $status = [string]$Signature.Status
    if ($status -eq 'NotSigned') {
        if (-not $UnsignedAllowed) {
            throw 'Setup is unsigned. Re-run with -AllowUnsigned only if you accept that Windows cannot authenticate the publisher.'
        }
        return [pscustomobject]@{ Signed = $false; Signer = $null }
    }
    if ($status -ne 'Valid') {
        throw "Setup signature is not Valid; refused Authenticode state '$status'. The installer was NOT launched."
    }
    $subject = [string]$Signature.SignerCertificate.Subject
    # One decoded O= component, compared exactly: a substring match would accept
    # a CN or another field that merely contains the text.
    $organisations = @()
    if ($subject) {
        $name = New-Object Security.Cryptography.X509Certificates.X500DistinguishedName ($subject)
        $organisations = @($name.Format($true) -split "`r?`n" | Where-Object { $_ -like 'O=*' } | ForEach-Object { $_.Substring(2) })
    }
    if ($organisations.Count -ne 1 -or $organisations[0] -cne $publisher) {
        throw "Setup is signed by '$subject', not by $publisher. The installer was NOT launched."
    }
    if ($null -eq $Signature.TimeStamperCertificate) {
        throw 'Setup signature carries no timestamp. The installer was NOT launched.'
    }
    return [pscustomobject]@{ Signed = $true; Signer = $subject }
}

function Assert-HorizunSetupTrust([string]$Path, [bool]$UnsignedAllowed) {
    $signature = Get-AuthenticodeSignature -LiteralPath $Path
    $version = (Get-Item -LiteralPath $Path).VersionInfo
    Get-HorizunSetupTrust $signature $version $UnsignedAllowed
}

function Invoke-HorizunSetupProcess([string]$FilePath, [string[]]$Arguments) {
    # Waits for SETUP, not for what Setup leaves behind. The -Wait switch waits for
    # the whole process tree (a job object on 5.1), and Setup deliberately starts the
    # completion helper, which can wait hours for a client to close or for Revit's
    # first start - so the bootstrap hung long after Setup had finished.
    $process = Start-Process -FilePath $FilePath -ArgumentList $Arguments -PassThru
    $null = $process.Handle    # cache the handle: without it 5.1 can report ExitCode as $null
    $process.WaitForExit()
    return $process.ExitCode
}

function Get-HorizunInstalledAppDir([string[]]$UninstallKeys) {
    # Where Setup really installed {app}: its own uninstall record, per-user first
    # (PrivilegesRequired=lowest), then machine-wide. The per-user default is only
    # the fallback when no record exists.
    if (-not $UninstallKeys) {
        $id = '{8F3B6A21-9E44-4E77-A0C5-6C1D2E9A7B10}_is1'
        $UninstallKeys = @(
            "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\$id",
            "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\$id",
            "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\$id")
    }
    foreach ($key in $UninstallKeys) {
        if (-not (Test-Path -LiteralPath $key)) { continue }
        $location = [string](Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue).InstallLocation
        if ($location) { return $location.TrimEnd('\') }
    }
    return (Join-Path $env:LOCALAPPDATA 'Programs\Horizun\MCP')
}

# ---- Community must never silently replace an installed Pro -------------------
# Both editions share the AppId, install folder, add-in folder and MCP name, so a
# Community Setup over a Pro would overwrite it. Signals, in this order (the same
# ones installer/horizun-mcp.iss reads):
#   1. manifest.json 'Edition' ('community' = Community; any other value = Pro).
#   2. no 'Edition' and manifest.json has 'LicenseTestKey' (written by Pro packaging).
#   3. no 'Edition' and a Pro-only type name inside an installed Horizun.Revit.dll
#      (covers Pro builds from before the stamp, and source installs). Markers: the Pro
#      licence gate (Pro 5.0.5 onwards) and three Pro-only rule types that every Pro from
#      v3.2.0 carries. None is in any public Community release; ElectricalCommand /
#      PlanMepCommand are not used: they were in every Community from v1.1.0 to v4.0.1.
# No signal at all but something installed = an older Community. Unknown is not Pro.
$script:HorizunProMarkers = @('ProLicenseGate', 'FaceLockRules', 'FamilyAnchorRules', 'EnsureTypeRules')

function Get-HorizunInstalledEdition([string]$AppDir, [string[]]$AddinRoots) {
    if (-not $AddinRoots) {
        $AddinRoots = @(2023..2027 | ForEach-Object { Join-Path $env:APPDATA "Autodesk\Revit\Addins\$_\Horizun" })
    }
    $signals = New-Object System.Collections.Generic.List[string]
    $found = $false
    $explicit = $null
    $manifestPath = Join-Path $AppDir 'manifest.json'
    if (Test-Path -LiteralPath $manifestPath -PathType Leaf) {
        $found = $true
        try {
            $doc = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
            $names = @($doc.PSObject.Properties.Name)
            if ($names -contains 'Edition') {
                $explicit = ([string]$doc.Edition).Trim().ToLowerInvariant()
                # Present but empty or null is not 'community': like the Setup, it reads as Pro.
                if (-not $explicit) { $explicit = '?' }
                $signals.Add("manifest Edition='$explicit'")
            }
            elseif ($names -contains 'LicenseTestKey') { $signals.Add('manifest has LicenseTestKey (Pro packaging)') }
        } catch { $signals.Add('manifest.json unreadable') }
    }
    $dllHit = $false
    $latin1 = [Text.Encoding]::GetEncoding(28591)
    foreach ($root in $AddinRoots) {
        $dll = Join-Path $root 'Horizun.Revit.dll'
        if (-not (Test-Path -LiteralPath $dll -PathType Leaf)) { continue }
        $found = $true
        try {
            $text = $latin1.GetString([IO.File]::ReadAllBytes($dll))
            foreach ($marker in $script:HorizunProMarkers) {
                if ($text.Contains($marker)) { $dllHit = $true; $signals.Add("Pro-only type '$marker' in $dll"); break }
            }
        } catch { $signals.Add("could not read $dll") }
    }
    $edition = 'none'
    if ($found) {
        if ($explicit -eq 'community') { $edition = 'community' }
        elseif ($explicit) { $edition = 'pro' }
        elseif ($dllHit -or ($signals -match 'LicenseTestKey')) { $edition = 'pro' }
        else { $edition = 'community' }
    }
    [pscustomobject]@{ Edition = $edition; Signals = @($signals) }
}

function Get-HorizunProInstalledMessage {
    'Ya hay una edicion Pro de Horizun Revit MCP instalada. Community la reemplazaria, y Pro ya incluye todo lo que trae Community. ' +
    'Para cambiar de todos modos, desinstala primero Horizun Revit MCP desde Aplicaciones instaladas de Windows y vuelve a ejecutar este instalador. No se descargo ni cambio nada.' +
    [Environment]::NewLine +
    'A Horizun Revit MCP Pro edition is already installed. Community would replace it, and Pro already contains everything Community has. ' +
    'To switch anyway, first uninstall Horizun Revit MCP from Windows Installed apps, then run this installer again. Nothing was downloaded or changed.'
}

function Write-HorizunPrecheck([string]$Cause, [int]$ExitCode, [string]$Evidence) {
    # The JSON the Setup writes (installer/horizun-mcp.iss WritePrecheck), from the bootstrap.
    try {
        $dir = Join-Path $env:LOCALAPPDATA 'Horizun'
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        $report = [ordered]@{
            version = 'install-release.ps1'; cause = $Cause; exit_code = $ExitCode
            evidence = @($Evidence); utc = [DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ')
        }
        $json = $report | ConvertTo-Json -Compress
        [IO.File]::WriteAllText((Join-Path $dir 'install-precheck.json'), $json, (New-Object Text.UTF8Encoding($false)))
    } catch { Write-Host ('[Horizun] could not write install-precheck.json: ' + $_.Exception.Message) -ForegroundColor Yellow }
}

function New-HorizunSetupArguments([string]$ResultPath, [string]$InstallerClient) {
    $resultArgument = '/HORIZUNRESULT="' + $ResultPath.Replace('"', '""') + '"'
    @($resultArgument, "/HORIZUNCLIENT=$InstallerClient", '/NORESTART')
}

# Tests dot-source the standalone bootstrap to exercise the exact parser that
# ships. Dot-sourcing defines functions and performs no network or installation.
if ($MyInvocation.InvocationName -eq '.') { return }
$repo = 'HorizunGroup/horizun-revit-mcp'
$encodedVersion = [Uri]::EscapeDataString($Version)
$api = if ($Version -eq 'latest') {
    "https://api.github.com/repos/$repo/releases/latest"
} else {
    "https://api.github.com/repos/$repo/releases/tags/$encodedVersion"
}
$temporary = Join-Path ([IO.Path]::GetTempPath()) ('horizun-release-install-' + [Guid]::NewGuid().ToString('N'))

try {
    if (@(Get-Process -Name Revit -ErrorAction SilentlyContinue).Count -gt 0) {
        throw 'Revit is running. Close every Revit window and run this installer again. Nothing was downloaded or changed.'
    }
    $installed = Get-HorizunInstalledEdition (Get-HorizunInstalledAppDir)
    if ($installed.Edition -eq 'pro') {
        Write-Host ('[Horizun] Pro detected: ' + ($installed.Signals -join '; ')) -ForegroundColor Yellow
        # Same contract as the Setup: cause pro_installed in install-precheck.json and exit code 14,
        # so an unattended deployment can tell 'a Pro is installed' from any other failure.
        Write-HorizunPrecheck -Cause 'pro_installed' -ExitCode 14 -Evidence ($installed.Signals -join '; ')
        Write-Host (Get-HorizunProInstalledMessage) -ForegroundColor Red
        # Run as a file (-File): end the process with 14. Run as the README's scriptblock
        # (& ([scriptblock]::Create($s))): exit would close the person's console before they
        # read the message, so set the exit code and return instead.
        $global:LASTEXITCODE = 14
        if ($PSCommandPath) { exit 14 }
        return
    }
    New-Item -ItemType Directory -Path $temporary | Out-Null
    Write-Host "[Horizun] reading release metadata from $api" -ForegroundColor Cyan
    $headers = @{ 'User-Agent' = 'Horizun-Revit-MCP-Verified-Installer' }
    $release = Invoke-RestMethod -Uri $api -Headers $headers
    if ($release.draft -or $release.prerelease) {
        Write-Host "[Horizun] selected release $($release.tag_name) is marked prerelease/draft." -ForegroundColor Yellow
    }
    $setupAssets = @($release.assets | Where-Object { $_.name -match '^horizun-mcp-.+-setup\.exe$' })
    $sumAssets = @($release.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' })
    if ($setupAssets.Count -ne 1) { throw "Release $($release.tag_name) must contain exactly one setup.exe asset; found $($setupAssets.Count)." }
    if ($sumAssets.Count -ne 1) { throw "Release $($release.tag_name) has no unique SHA256SUMS.txt. Refusing an unverified download." }
    foreach ($asset in @($setupAssets[0], $sumAssets[0])) {
        if ([IO.Path]::GetFileName($asset.name) -ne $asset.name) { throw "Release asset name contains a path: $($asset.name)" }
        $assetUri = [Uri]$asset.browser_download_url
        if ($assetUri.Scheme -ne 'https' -or $assetUri.Host -ne 'github.com' -or
            -not $assetUri.AbsolutePath.StartsWith("/$repo/releases/download/", [StringComparison]::OrdinalIgnoreCase)) {
            throw "Release asset URL is outside the fixed Horizun GitHub release path: $($asset.browser_download_url)"
        }
    }

    $setupPath = Join-Path $temporary $setupAssets[0].name
    $sumsPath = Join-Path $temporary 'SHA256SUMS.txt'
    Invoke-WebRequest -Uri $setupAssets[0].browser_download_url -Headers $headers -OutFile $setupPath
    Invoke-WebRequest -Uri $sumAssets[0].browser_download_url -Headers $headers -OutFile $sumsPath

    $escapedName = [Regex]::Escape($setupAssets[0].name)
    $matches = @(Get-Content -LiteralPath $sumsPath | Where-Object { $_ -match "^([0-9a-fA-F]{64})\s+\*?$escapedName$" })
    if ($matches.Count -ne 1) { throw "SHA256SUMS.txt does not contain exactly one hash for $($setupAssets[0].name)." }
    [void]($matches[0] -match '^([0-9a-fA-F]{64})')
    $expected = $Matches[1].ToLowerInvariant()
    $actual = (Get-FileHash -LiteralPath $setupPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $expected) {
        throw "SHA-256 mismatch. Expected $expected but downloaded $actual. The installer was NOT launched."
    }

    $trust = Assert-HorizunSetupTrust $setupPath ([bool]$AllowUnsigned)
    if ($trust.Signed) {
        Write-Host '[Horizun] SHA-256 matched and Setup is signed (Authenticode Valid, timestamped) by:' -ForegroundColor Green
        Write-Host "          $($trust.Signer)" -ForegroundColor Green
    }
    else {
        Write-Host "[Horizun] WARNING: $($release.tag_name) is an official but UNSIGNED release." -ForegroundColor Yellow
        Write-Host "          SHA-256 matched the release, but Windows cannot authenticate its publisher." -ForegroundColor Yellow
    }
    if ($VerifyOnly) {
        Write-Host '[Horizun] verification-only requested; Setup was NOT launched.' -ForegroundColor Green
        return
    }

    $resultPath = Join-Path $temporary 'install-result.txt'
    $installerClient = if ($NoClientCompletion) { 'None' } else { $Client }
    # Start-Process joins ArgumentList into one Windows command line. Preserve the
    # quotes as command-line syntax or a profile/TEMP path containing a space is
    # split after Setup has already changed the machine.
    $arguments = @(New-HorizunSetupArguments $resultPath $installerClient)
    if ($NoLiveVerification) { $arguments += '/HORIZUNNOLIVE=-NoLiveWait' }
    if (-not $Interactive) {
        $arguments += '/VERYSILENT'
        $arguments += '/SUPPRESSMSGBOXES'
    }
    $startedLocal = Get-Date
    $setupExit = Invoke-HorizunSetupProcess $setupPath $arguments
    $finishedLocal = Get-Date
    if ($setupExit -ne 0) { throw "The setup exited with code $setupExit. Review its on-screen report." }
    $installResult = Read-HorizunInstallResult -Path $resultPath -StartedLocal $startedLocal `
        -FinishedLocal $finishedLocal -ExpectedVersion $release.tag_name
    Write-Host ("[Horizun] setup completed successfully for Revit " + $installResult.succeeded + '.') -ForegroundColor Green

    if (-not $NoClientCompletion -and $Client -ne 'None') {
        $serverRoot = Join-Path (Get-HorizunInstalledAppDir) 'server'
        $complete = Join-Path $serverRoot 'client-tools\complete-install.ps1'
        if (Test-Path -LiteralPath $complete -PathType Leaf) {
            # The 0.9+ Setup itself launches the same finisher so double-clicking
            # the EXE is as complete as using this bootstrap. Give it a moment to
            # publish fresh durable state; only invoke it here for a package that
            # installed the helper but did not launch it. Two concurrent writers
            # are not a convenience feature.
            $statusPath = Join-Path $env:LOCALAPPDATA 'Horizun\install-status.json'
            $freshCompletion = $false
            $freshState = $null
            for ($attempt = 1; $attempt -le 20; $attempt++) {
                $authoritativeStatus = Get-HorizunAuthoritativeCompletionStatus $statusPath
                if (Test-Path -LiteralPath $authoritativeStatus) {
                    try {
                        $status = Get-Content -LiteralPath $authoritativeStatus -Raw | ConvertFrom-Json
                        $updated = [datetime]::Parse([string]$status.updated_utc).ToUniversalTime()
                        if ($updated -ge $startedLocal.ToUniversalTime().AddSeconds(-2)) { $freshCompletion = $true; $freshState = [string]$status.state; break }
                    }
                    catch { }
                }
                Start-Sleep -Milliseconds 250
            }
            $completionExit = 0
            if ($freshCompletion) {
                # Read the state the finisher published; exit 0 alone was never enough.
                switch (Get-HorizunCompletionOutcome $freshState) {
                    'failed' { $completionExit = 1 }
                    'no_client' { $completionExit = 2 }
                }
                if ($freshState -eq 'waiting_for_client_exit') { $completionExit = 3 }
                Write-Host ("[Horizun] completion state: " + $(if ($freshState) { $freshState } else { '(none)' })) -ForegroundColor DarkGray
            }
            if (-not $freshCompletion) {
                # In this process: a second powershell.exe started with a bypassed
                # policy is one of the behaviours an antivirus reads as malware.
                $completionArgs = @{ Client = $Client; ServerPath = (Join-Path $serverRoot 'horizun-mcp.exe') }
                if ($NoLiveVerification) { $completionArgs.NoLiveWait = $true }
                $global:LASTEXITCODE = 0
                & $complete @completionArgs
                $completionExit = $LASTEXITCODE
            }
            if ($completionExit -eq 1) {
                throw 'The release installed, but automatic client completion failed. Review %LOCALAPPDATA%\Horizun\install-status.json.'
            }
            elseif ($completionExit -eq 2) {
                Write-Host '[Horizun] binaries are installed, but no Claude/Codex configuration exists yet.' -ForegroundColor Yellow
                Write-Host '          Start the intended client once, close it, then run:' -ForegroundColor Yellow
                Write-Host ('          powershell -ExecutionPolicy RemoteSigned -File "' + $complete + '"') -ForegroundColor Yellow
            }
            elseif ($completionExit -eq 3) {
                Write-Host '[Horizun] binaries are installed; registration waits for Claude Code / Codex to be closed.' -ForegroundColor Yellow
                Write-Host '          Close them, then run "Horizun - complete installation" from the Start menu, or:' -ForegroundColor Yellow
                Write-Host ('          powershell -ExecutionPolicy RemoteSigned -File "' + $complete + '"') -ForegroundColor Yellow
            }
            else {
                Write-Host '[Horizun] client registration is complete; horizun_health from the client is the live check.' -ForegroundColor Green
                Write-Host ("          status: " + $statusPath) -ForegroundColor DarkGray
            }
        }
        else {
            # v0.8 and older releases predate the deferred completion helper. A
            # current bootstrap may legitimately be used to pin one of them; do
            # not claim automation that artifact cannot provide.
            Write-Host "[Horizun] $($release.tag_name) predates automatic client completion." -ForegroundColor Yellow
            Write-Host '          Close the client and register the installed server manually:' -ForegroundColor Yellow
            $serverExe = Join-Path $serverRoot 'horizun-mcp.exe'
            Write-Host "          claude mcp add --scope user horizun-revit -- `"$serverExe`""
            Write-Host "          codex mcp add horizun-revit -- `"$serverExe`""
        }
    }
}
finally {
    if ($KeepDownloadedFiles) {
        if (Test-Path -LiteralPath $temporary) { Write-Host "Downloaded files kept at $temporary" -ForegroundColor DarkYellow }
    }
    elseif (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary -Recurse -Force }
}
