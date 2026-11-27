param(
    [string]$OutputPath
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$partsDirectory = Join-Path $repoRoot "source-archive-parts"

$partNames = @(
    "part-01.b64",
    "part-02.b64",
    "part-03.b64",
    "part-04.b64",
    "part-05.b64",
    "part-06.b64",
    "part-07.b64",
    "part-08.b64",
    "part-09.b64",
    "part-10.b64",
    "part-11.b64",
    "part-12.b64",
    "part-13.b64",
    "part-14.b64"
)

$parts = foreach ($name in $partNames) {
    $path = Join-Path $partsDirectory $name
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Missing source archive fragment: $path"
    }
    (Get-Content -LiteralPath $path -Raw).Trim()
}

$base64 = [string]::Concat($parts)
if ($base64.Length -ne 53804) {
    throw "Unexpected encoded archive length: $($base64.Length) (expected 53804)."
}

try {
    $bytes = [Convert]::FromBase64String($base64)
}
catch {
    throw "The source archive fragments are not valid Base64: $($_.Exception.Message)"
}

$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $hash = [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace("-", "").ToLowerInvariant()
}
finally {
    $sha.Dispose()
}

$expectedHash = "6e4a065d3ec7e7cd5a8b823ca735903255d0691f7f0da980063b5a4beb02cd27"
if ($hash -ne $expectedHash) {
    throw "Source archive SHA-256 mismatch. Expected $expectedHash; received $hash."
}

if ([string]::IsNullOrWhiteSpace($OutputPath)) {
    $OutputPath = Join-Path $repoRoot "CityPoliceChase3D-source.zip"
}
elseif (-not [System.IO.Path]::IsPathRooted($OutputPath)) {
    $OutputPath = Join-Path $repoRoot $OutputPath
}

[System.IO.File]::WriteAllBytes($OutputPath, $bytes)
Write-Host "Reconstructed and verified: $OutputPath"
Write-Host "SHA-256: $hash"
