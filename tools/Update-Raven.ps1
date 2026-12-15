#requires -Version 5.1
[CmdletBinding()]
param(
    [string]$InstalledTag,
    [ValidateSet('stable','preview')][string]$Channel = 'preview',
    [switch]$Download,
    [string]$Destination = (Join-Path (Get-Location).Path 'Raven Updates')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$repoUrl = 'https://github.com/actionsf/oh-23g-raven'
$apiUrl = 'https://api.github.com/repos/actionsf/oh-23g-raven/releases?per_page=100'
$headers = @{ 'User-Agent' = 'ActionZach-Raven-Updater'; Accept = 'application/vnd.github+json' }

function Get-RavenReleaseKey([string]$Tag) {
    if ($Tag -cnotmatch '^v(?<core>(?:0|[1-9][0-9]{0,8})(?:\.(?:0|[1-9][0-9]{0,8})){2})(?:-rc(?<rc>[1-9][0-9]{0,8}))?(?:-public)?$') { return }
    [pscustomobject]@{
        Core = [version]$Matches.core
        Rc = if ($Matches.ContainsKey('rc')) { [int]$Matches.rc } else { [int]::MaxValue }
    }
}

function Find-RavenRelease($Releases, [string]$Track) {
    $eligible = foreach ($release in $Releases) {
        if ($release.draft -or ($Track -eq 'stable' -and $release.prerelease)) { continue }
        $tag = [string]$release.tag_name
        $key = Get-RavenReleaseKey $tag
        if ($null -eq $key -or ($Track -eq 'stable' -and $key.Rc -ne [int]::MaxValue)) { continue }
        $name = 'OH-23G-Raven-' + $tag.Substring(1) + '.zip'
        $url = "$repoUrl/releases/download/$tag/$name"
        $assets = @($release.assets | Where-Object { $_.name -ceq $name })
        if ($assets.Count -ne 1) { continue }
        $asset = $assets[0]
        if ($asset.state -cne 'uploaded' -or $asset.browser_download_url -cne $url -or
            $asset.size -lt 1 -or $asset.size -ge 2000000000 -or
            $asset.digest -notmatch '^sha256:([0-9a-f]{64})$') { continue }
        [pscustomobject]@{
            Tag = $tag; Core = $key.Core; Rc = $key.Rc; Name = $name; Url = $url
            Size = [long]$asset.size; SHA256 = $Matches[1].ToUpperInvariant()
        }
    }
    $eligible | Sort-Object -Property @{Expression='Core'; Descending=$true},
        @{Expression='Rc'; Descending=$true}, @{Expression='Tag'; Descending=$true} |
        Select-Object -First 1
}

function Test-RavenPackage([string]$Path, $Candidate) {
    (Get-Item -LiteralPath $Path).Length -eq $Candidate.Size -and
        (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ceq $Candidate.SHA256
}

function Save-RavenPackage($Candidate, [string]$Folder) {
    $folderPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Folder)
    $null = [IO.Directory]::CreateDirectory($folderPath)
    $target = Join-Path $folderPath $Candidate.Name
    if (Test-Path -LiteralPath $target) {
        if ((Test-Path -LiteralPath $target -PathType Leaf) -and (Test-RavenPackage $target $Candidate)) {
            return $target
        }
        throw "A different file already exists at $target. Nothing was overwritten."
    }
    $part = Join-Path $folderPath ('.raven-' + [guid]::NewGuid().ToString('N') + '.part')
    try {
        Write-Host "Downloading $($Candidate.Name) for verification..."
        Invoke-WebRequest -Uri $Candidate.Url -UseBasicParsing -Headers @{ 'User-Agent' = $headers['User-Agent'] } -OutFile $part -TimeoutSec 1800 -MaximumRedirection 5
        if (!(Test-RavenPackage $part $Candidate)) { throw 'The package failed size or SHA-256 verification. It was not saved.' }
        [IO.File]::Move($part, $target)
        return $target
    } finally {
        if (Test-Path -LiteralPath $part -PathType Leaf) { Remove-Item -LiteralPath $part }
    }
}

if ($MyInvocation.InvocationName -eq '.') { return }
if ($InstalledTag) {
    $installed = Get-RavenReleaseKey $InstalledTag
    if ($null -eq $installed) { throw 'Use the installed release tag, for example v0.4.0-rc2-public.' }
}
$oldProgress = $ProgressPreference
try {
    $ProgressPreference = 'SilentlyContinue'
    $releases = Invoke-RestMethod -Uri $apiUrl -Headers $headers -TimeoutSec 25
    $candidate = Find-RavenRelease $releases $Channel
    if ($null -eq $candidate) {
        Write-Output "No eligible $Channel Raven release with a verifiable ZIP was found."
        return
    }
    if ($InstalledTag -and ($candidate.Core -lt $installed.Core -or
        ($candidate.Core -eq $installed.Core -and $candidate.Rc -le $installed.Rc))) {
        Write-Output "No newer $Channel package. Latest eligible release: $($candidate.Tag)."
        return
    }
    Write-Output "Latest $Channel package: $($candidate.Tag) ($($candidate.Size) bytes)"
    Write-Output "$repoUrl/releases/tag/$($candidate.Tag)"
    if ($Download) {
        $saved = Save-RavenPackage $candidate $Destination
        Write-Output "Verified SHA-256. ZIP: $saved"
        Write-Output 'DCS and installed files were not changed. Follow the release instructions when ready to install.'
    }
} finally {
    $ProgressPreference = $oldProgress
}
