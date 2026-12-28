# M0.2 test 1 on Windows: every lighting and DOF pair on both renderers.
# Writes summary.csv, frames_*.csv and ram.csv (process memory every 10 seconds).
param(
    [Parameter(Mandatory)][string]$Output,
    [int]$Runs = 1, [int]$Warmup = 30, [int]$Measure = 60, [int]$RamEvery = 10
)
$ErrorActionPreference = 'Stop'
$exe = Join-Path $PSScriptRoot '..\..\build\windows\monsterbound_prototype.exe'
New-Item -ItemType Directory -Force $Output | Out-Null
$ram = Join-Path $Output 'ram.csv'
'unix,renderer,working_set_mb,private_mb' | Out-File $ram -Encoding ascii
foreach ($renderer in 'mobile', 'gl_compatibility') {
    $game = Start-Process $exe -PassThru -ArgumentList @(
        '--rendering-method', $renderer, '--resolution', '1920x1080', '--', '--benchmark',
        "--runs=$Runs", "--warmup=$Warmup", "--measure=$Measure", "--output=`"$Output`""
    )
    while (-not $game.WaitForExit($RamEvery * 1000)) {
        $game.Refresh()
        $unix = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
        $line = '{0},{1},{2:F1},{3:F1}' -f $unix, $renderer, ($game.WorkingSet64 / 1MB), ($game.PrivateMemorySize64 / 1MB)
        $line | Out-File $ram -Append -Encoding ascii
    }
}
