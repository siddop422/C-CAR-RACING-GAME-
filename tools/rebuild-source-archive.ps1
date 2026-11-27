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
    "part-04a.b64",
    "part-04b.b64",
    "part-05.b64",
    "part-06.b64"
)

$parts = foreach ($name in $partNames) {
    $path = Join-Path $partsDirectory $name
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Missing source archive fragment: $path"
    }
    (Get-Content -LiteralPath $path -Raw).Trim()
}

# part-04a contains a four-character overlap with part-04b; remove it.
if ($parts[3].Length -lt 4) {
    throw "Invalid part-04a fragment."
}
$parts[3] = $parts[3].Substring(0, $parts[3].Length - 4)

$base64 = [string]::Concat($parts)
if ($base64.Length -ne 37252) {
    throw "Unexpected encoded archive length: $($base64.Length) (expected 37252)."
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

$expectedHash = "4b331f8f815eb8610371812248dd201cfc3399ec79548b7edba760045d05c8be"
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
