# Exports the two release APKs for the M0.2 measurements.
# Asks for the keystore password and keeps it only in this process.
# Local paths and the key alias are parameters, so that they stay out of the public repository.
param(
    [Parameter(Mandatory)][string]$Godot,     # Godot 4.7.2 console executable
    [Parameter(Mandatory)][string]$Keystore,
    [Parameter(Mandatory)][string]$KeyAlias
)
$ErrorActionPreference = 'Stop'
$project = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
if (-not (Test-Path $keystore)) { throw "Keystore not found: $keystore" }
$secret = Read-Host 'Keystore password' -AsSecureString
try {
    $env:GODOT_ANDROID_KEYSTORE_RELEASE_PATH = $keystore
    $env:GODOT_ANDROID_KEYSTORE_RELEASE_USER = $KeyAlias
    $env:GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD = [Net.NetworkCredential]::new('', $secret).Password
    foreach ($name in 'Mobile', 'Compatibility') {
        $apk = 'build/android/release_{0}.apk' -f $name.ToLower()
        & $godot --headless --path $project --export-release "Android $name" $apk
        if ($LASTEXITCODE -ne 0) { throw "Export failed: $name" }
        Write-Host "OK: $apk"
    }
} finally {
    Remove-Item Env:GODOT_ANDROID_KEYSTORE_RELEASE_* -ErrorAction SilentlyContinue
}
