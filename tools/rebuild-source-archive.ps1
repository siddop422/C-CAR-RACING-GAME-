param(
    [string]$OutputPath
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$partsDirectory = Join-Path $repoRoot "source-archive-parts"
$partNames = @(    "part-01.b64",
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
    "part-14.b64",
    "part-15.b64")

$parts = foreach ($name in $partNames) {
    $path = Join-Path $partsDirectory $name
    if (-not (Test-Path -LiteralPath $path)) { throw "Missing source archive fragment: $path" }
    (Get-Content -LiteralPath $path -Raw).Trim()
}
$base64 = [string]::Concat($parts)
if ($base64.Length -ne 57716) { throw "Unexpected encoded archive length: $($base64.Length)." }
$bytes = [Convert]::FromBase64String($base64)
$sha = [System.Security.Cryptography.SHA256]::Create()
try { $hash = [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace("-", "").ToLowerInvariant() } finally { $sha.Dispose() }
$expectedHash = "035f11d2ad2f175dd1931033c7907f67bd3bc305560a9c0b3089c3e1d2a1a8c5"
if ($hash -ne $expectedHash) { throw "Source archive SHA-256 mismatch. Expected $expectedHash; received $hash." }
if ([string]::IsNullOrWhiteSpace($OutputPath)) { $OutputPath = Join-Path $repoRoot "CityPoliceChase3D-source.zip" } elseif (-not [System.IO.Path]::IsPathRooted($OutputPath)) { $OutputPath = Join-Path $repoRoot $OutputPath }
[System.IO.File]::WriteAllBytes($OutputPath, $bytes)
Write-Host "Reconstructed and verified: $OutputPath"
Write-Host "SHA-256: $hash"