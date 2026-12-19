#Requires -Version 5.1
<#
  The Community Setup and bootstrap must never silently replace an installed Pro.
  Both editions share the AppId, install folder, add-in folder and MCP name, so
  the check is on what is INSTALLED. This file:
    * runs the bootstrap's Get-HorizunInstalledEdition against fixture installs
      (explicit stamp, Pro packaging key, Pro-only type in the add-in, legacy
      unmarked Community, nothing installed);
    * holds installer/horizun-mcp.iss, install-release.ps1 and pack.ps1 to the
      same signals, the same markers, the refusal before any change, the silent
      non-zero exit and the absence of an override switch.
  The Inno code itself cannot run here: compile it with ISCC (see CHANGELOG).
#>
$ErrorActionPreference = 'Stop'
$failed = 0
function Assert([string]$Name, [bool]$Condition, [string]$Detail) {
    if ($Condition) { Write-Host "  PASS  $Name" -ForegroundColor Green }
    else { Write-Host "  FAIL  $Name" -ForegroundColor Red; if ($Detail) { Write-Host "        $Detail" }; $script:failed++ }
}

$repo = Split-Path -Parent $PSScriptRoot
. (Join-Path $repo 'install-release.ps1')
$root = Join-Path ([IO.Path]::GetTempPath()) ('horizun-over-pro-' + [guid]::NewGuid().ToString('N'))

function New-Fixture([string]$Name, $ManifestJson, $DllText) {
    $dir = Join-Path $root $Name
    $app = Join-Path $dir 'app'; $addin = Join-Path $dir 'addin'
    New-Item -ItemType Directory -Path $app, $addin -Force | Out-Null
    if ($null -ne $ManifestJson) { [IO.File]::WriteAllText((Join-Path $app 'manifest.json'), $ManifestJson) }
    if ($null -ne $DllText) { [IO.File]::WriteAllBytes((Join-Path $addin 'Horizun.Revit.dll'), [Text.Encoding]::GetEncoding(28591).GetBytes("MZ`0`0$DllText`0`0")) }
    [pscustomobject]@{ App = $app; Addin = $addin }
}

try {
    Write-Host "community-over-pro under PowerShell $($PSVersionTable.PSVersion)"

    $f = New-Fixture 'pro-stamped' '{"Schema":2,"Edition":"pro","Commit":"abc"}' 'Horizun.Commands.ElectricalCommand'
    $r = Get-HorizunInstalledEdition $f.App @($f.Addin)
    Assert 'explicit Edition=pro is Pro' ($r.Edition -eq 'pro') ($r.Signals -join '; ')

    $f = New-Fixture 'weird-edition' '{"Schema":2,"Edition":"enterprise"}' $null
    Assert 'any non-community Edition fails closed as Pro' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'pro')

    $f = New-Fixture 'community-stamped' '{"Schema":2,"Edition":"community"}' 'PlanMepCommand'
    Assert 'explicit Edition=community wins over the add-in scan' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'community')

    $f = New-Fixture 'pro-licensekey' '{"Schema":2,"Commit":"abc","LicenseTestKey":false,"Config":"Release"}' $null
    $r = Get-HorizunInstalledEdition $f.App @($f.Addin)
    Assert 'manifest without Edition but with LicenseTestKey is Pro' ($r.Edition -eq 'pro') ($r.Signals -join '; ')

    $f = New-Fixture 'pro-dll-only' '{"Schema":2,"Commit":"abc","Config":"Release"}' 'x Horizun.Revit.Transport.ProLicenseGate y'
    $r = Get-HorizunInstalledEdition $f.App @($f.Addin)
    Assert 'unstamped manifest with a Pro-only type in the add-in is Pro' ($r.Edition -eq 'pro') ($r.Signals -join '; ')

    $f = New-Fixture 'pro-source-install' $null 'ClashCommand ProLicenseGate'
    Assert 'no manifest but a Pro add-in (source install) is Pro' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'pro')

    $f = New-Fixture 'legacy-community' '{"Schema":2,"Commit":"abc","Config":"Release"}' 'Horizun.Commands.QueryModelCommand'
    Assert 'unmarked Community 6.0.0 upgrades (Community over Community)' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'community')

    # Every public Community release from v1.1.0 to v4.0.1 carried ElectricalCommand and PlanMepCommand and
    # stamped no Edition: it must upgrade, not be refused as a Pro (review of PR #81, B1).
    $f = New-Fixture 'public-community-4.0.1' '{"Schema":2,"Commit":"f0384484","Config":"Release"}' 'Horizun.Revit.Commands.ElectricalCommand Horizun.Revit.Commands.PlanMepCommand QueryModelCommand'
    $r = Get-HorizunInstalledEdition $f.App @($f.Addin)
    Assert 'a public Community 1.1-4.0.1 (ElectricalCommand, PlanMepCommand, no Edition) upgrades' ($r.Edition -eq 'community') ($r.Signals -join '; ')
    # Pro v3.2.0 to v5.0.4 predate ProLicenseGate, Edition and LicenseTestKey: a Pro-only rule type still marks them.
    $f = New-Fixture 'pro-3.2-to-5.0.4' '{"Schema":2,"Commit":"b3f4f667","Config":"Release"}' 'Horizun.Revit.Core.FaceLockRules QueryModelCommand'
    $r = Get-HorizunInstalledEdition $f.App @($f.Addin)
    Assert 'a Pro 3.2-5.0.4 (FaceLockRules, no gate, no Edition) is detected' ($r.Edition -eq 'pro') ($r.Signals -join '; ')
    Assert 'the Pro marker is not a type any public Community release shipped' (-not ($script:HorizunProMarkers | Where-Object { $_ -in @('ElectricalCommand', 'PlanMepCommand') }))

    $f = New-Fixture 'edition-empty' '{"Schema":2,"Edition":""}' $null
    Assert 'an empty Edition is not community (Pro, as in the Setup)' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'pro')
    $f = New-Fixture 'edition-null' '{"Schema":2,"Edition":null,"BuiltUtc":"x"}' $null
    Assert 'a null Edition is not community (Pro, as in the Setup)' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'pro')

    $f = New-Fixture 'empty' $null $null
    Assert 'nothing installed is none' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'none')

    $f = New-Fixture 'broken-manifest' '{not json' $null
    Assert 'an unreadable manifest alone does not claim Pro' ((Get-HorizunInstalledEdition $f.App @($f.Addin)).Edition -eq 'community')

    $msg = Get-HorizunProInstalledMessage
    Assert 'the refusal is bilingual and says how to switch' ($msg -match 'desinstala primero' -and $msg -match 'first uninstall' -and $msg -match 'Pro ya incluye' -and $msg -match 'already contains')

    # ---- the shipped files agree with each other ----
    $iss = Get-Content (Join-Path $repo 'installer/horizun-mcp.iss') -Raw
    $boot = Get-Content (Join-Path $repo 'install-release.ps1') -Raw
    $pack = Get-Content (Join-Path $repo 'scripts/pack.ps1') -Raw
    foreach ($m in $script:HorizunProMarkers) {
        Assert "Setup scans for the same Pro-only type '$m'" ($iss.Contains("'$m'"))
    }
    Assert 'Setup reads Edition and LicenseTestKey from manifest.json' ($iss -match '"Edition"' -and $iss -match '"LicenseTestKey"')
    Assert 'pack.ps1 stamps Edition community in manifest.json' ($pack -match "Edition\s+=\s+'community'")
    $initAt = $iss.IndexOf('function InitializeSetup')
    $proAt = $iss.IndexOf('InstalledProEvidence', $initAt)
    $revitAt = $iss.IndexOf('RevitIsRunning then', $initAt)
    Assert 'Setup checks for a Pro first thing in InitializeSetup, before any other preflight' ($proAt -gt $initAt -and $proAt -lt $revitAt)
    Assert 'a silent Setup exits 14 without a message box and logs the reason' `
        ($iss -match "(?s)if WizardSilent then.{0,400}Log\('Preflight refused: cause=pro_installed.{0,300}Win32ExitProcess\(14\)")
    Assert 'an interactive Setup refuses through the shared preflight refusal with exit 14' ($iss -match "(?s)RefusePreflight\('pro_installed'.{0,1200}Evidence, 14\)")
    Assert 'the Setup reads a non-string Edition (null) as Pro instead of taking the next quoted text' `
        ($iss -match "(?s)function ManifestEditionValue.{0,900}Result := '\?';\s*if \(Length\(Tail\) = 0\) or \(Tail\[1\] <> '`"'\) then exit;")
    Assert 'the bootstrap exits 14 and writes install-precheck.json with cause pro_installed' `
        ($boot -match "Write-HorizunPrecheck -Cause 'pro_installed' -ExitCode 14" -and $boot -match 'if \(\$PSCommandPath\) \{ exit 14 \}' -and $boot -match '\$global:LASTEXITCODE = 14' -and $boot -match 'install-precheck\.json')
    # The README runs the bootstrap as a scriptblock, where exit would close the console. Exercise the same
    # pattern in a child shell: the line after the scriptblock must still run and see exit code 14.
    $shell = (Get-Process -Id $PID).Path
    $probe = @'
$s = 'try { $global:LASTEXITCODE = 14; if ($PSCommandPath) { exit 14 }; return } finally { }'
& ([scriptblock]::Create($s))
Write-Output ('ALIVE ' + $LASTEXITCODE)
'@
    $out = $probe | & $shell -NoProfile -NonInteractive -Command - 2>&1 | Out-String
    Assert 'the scriptblock form (README) keeps the console and leaves exit code 14' ($out -match 'ALIVE 14') $out
    Assert 'there is no override switch' ($iss -notmatch 'REPLACEPRO' -and $boot -notmatch 'ReplacePro')
    $bootCheck = $boot.IndexOf('Get-HorizunInstalledEdition (Get-HorizunInstalledAppDir)')
    Assert 'the bootstrap checks before creating the temp folder or touching the network' `
        ($bootCheck -gt 0 -and $bootCheck -lt $boot.IndexOf('New-Item -ItemType Directory -Path $temporary') -and $bootCheck -lt $boot.IndexOf('Invoke-RestMethod'))
    Assert 'the bootstrap stays pure ASCII' (-not ([IO.File]::ReadAllBytes((Join-Path $repo 'install-release.ps1')) | Where-Object { $_ -gt 127 }))

    # A Community build must not itself carry what marks a Pro (only checkable when a stage exists).
    $dll = Join-Path $repo 'dist/stage/plugin/2026/Horizun.Revit.dll'
    if (Test-Path -LiteralPath $dll) {
        $text = [Text.Encoding]::GetEncoding(28591).GetString([IO.File]::ReadAllBytes($dll))
        $hit = @($script:HorizunProMarkers | Where-Object { $text.Contains($_) })
        Assert 'the staged Community add-in does not contain the Pro markers' ($hit.Count -eq 0) ($hit -join ',')
    } else { Write-Host '  SKIP  staged add-in check (no dist/stage)' -ForegroundColor Yellow }
}
finally { if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force } }

if ($failed) { Write-Host "$failed check(s) failed." -ForegroundColor Red; exit 1 }
Write-Host 'All community-over-pro checks passed.' -ForegroundColor Green
