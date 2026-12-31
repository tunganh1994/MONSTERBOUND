# M0.2 test 1 on Android: every lighting and DOF pair on both renderers, 3 runs each.
# Needs the two release APKs installed, the phone unlocked, and "Stay awake" on in its
# Developer options (else it locks while it cools down). Do not touch the phone.
# RAM is sampled only while the game warms up, so sampling cannot slow measured frames.
param(
    [Parameter(Mandatory)][string]$Output,
    [Parameter(Mandatory)][string]$Adb,          # path to adb.exe
    [int]$CoolTo = 340,          # battery temperature, tenths of a degree
    [int]$MaxCoolMinutes = 30,
    [string]$Only = '',          # e.g. 'mobile day off'
    [string]$From = ''           # continue an interrupted run at this configuration
)
$ErrorActionPreference = 'Stop'
$packages = @{ mobile = 'com.monsterbound.prototype'; compatibility = 'com.monsterbound.prototype.compat' }
$dofTaps = @{ low = 0; high = 1; off = 2 }   # the scene starts at Day, DOF low
if ((& $adb shell settings get global stay_on_while_plugged_in) -eq "0") { throw "Turn on Stay awake in Developer options" }
New-Item -ItemType Directory -Force $Output | Out-Null
$log = Join-Path $Output 'conditions.csv'
if (-not (Test-Path $log)) { 'unix,config,event,battery_temp_c,battery_level,pss_mb' | Out-File $log -Encoding ascii }

function Read-Battery {
    $text = (& $adb shell dumpsys battery) -join "`n"
    [pscustomobject]@{
        Temp  = [int][regex]::Match($text, '(?m)^\s*temperature: (\d+)').Groups[1].Value
        Level = [int][regex]::Match($text, '(?m)^\s*level: (\d+)').Groups[1].Value
    }
}
function Write-Condition($config, $event, $pss) {
    $b = Read-Battery
    $unix = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    '{0},{1},{2},{3:F1},{4},{5}' -f $unix, $config, $event, ($b.Temp / 10), $b.Level, $pss | Out-File $log -Append -Encoding ascii
}
function Assert-InFront($package) {
    $power = (& $adb shell dumpsys power) -join "`n"
    $focus = (& $adb shell dumpsys window) -match "mCurrentFocus"
    if ($power -notmatch "mWakefulness=Awake" -or "$focus" -notlike "* $package/*") { throw "Phone asleep or $package not in front: $focus" }
}
function Send-Tap($x) { & $adb shell input tap $x 74; Start-Sleep -Milliseconds 1200 }

foreach ($light in 'day', 'night') { foreach ($dof in 'off', 'low', 'high') { foreach ($renderer in 'mobile', 'compatibility') {
    $config = "$renderer $light $dof"
    if ($Only -and $Only -ne $config) { continue }
    if ($From -and $From -ne $config) { continue }
    $From = ''
    $package = $packages[$renderer]
    foreach ($p in $packages.Values) { & $adb shell am force-stop $p }
    for ($attempt = 1; $attempt -le 20; $attempt++) { try {
    $limit = (Get-Date).AddMinutes($MaxCoolMinutes)
    while ((Read-Battery).Temp -gt $CoolTo -and (Get-Date) -lt $limit) {
        # A game somebody opened meanwhile would keep the phone hot.
        foreach ($p in $packages.Values) { & $adb shell am force-stop $p }
        Start-Sleep 20
    }

    # Another app or the lock screen in front means that somebody is using the phone.
    $limit = (Get-Date).AddMinutes(60)
    while ($true) {
        try { Assert-InFront 'com.miui.home'; break }
        catch { if ((Get-Date) -gt $limit) { throw }; Start-Sleep 30 }
    }
    & $adb logcat -c
    & $adb shell "monkey -p $package -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1"
    Start-Sleep 8
    Assert-InFront $package
    if ($light -eq 'night') { Send-Tap 286 }
    for ($i = 0; $i -lt $dofTaps[$dof]; $i++) { Send-Tap 540 }
    Send-Tap 1110
    $begin = Get-Date
    Write-Condition $config 'start' ''
    foreach ($run in 0, 1, 2) { foreach ($offset in 4, 14, 24) {
        $wait = ($begin.AddSeconds($run * 90 + $offset) - (Get-Date)).TotalSeconds
        if ($wait -gt 0) { Start-Sleep -Milliseconds ([int]($wait * 1000)) }
        $mem = (& $adb shell dumpsys meminfo $package) -join "`n"
        $pss = [regex]::Match($mem, 'TOTAL PSS:\s+(\d+)').Groups[1].Value
        $mb = if ($pss) { '{0:F1}' -f ([int]$pss / 1024) } else { '' }
        Write-Condition $config "run$($run + 1)" $mb
    } }
    $deadline = $begin.AddSeconds(300)
    do {
        Start-Sleep 5
        $done = @(& $adb logcat -d -s godot:V | Select-String "$light $dof run \d").Count
    } while ($done -lt 3 -and (Get-Date) -lt $deadline)
    Assert-InFront $package
    if ($done -lt 3) { throw "Only $done of 3 runs finished" }
    Write-Condition $config 'end' ''
    & $adb shell am force-stop $package
    Write-Host "$(Get-Date -Format HH:mm:ss) $config runs=$done"
    break
    } catch {
        # Somebody used the phone: drop this configuration and do it again later.
        # Runs between 'start' and 'aborted' must not be used.
        Write-Condition $config 'aborted' ''
        Write-Host "$(Get-Date -Format HH:mm:ss) $config aborted: $_"
        & $adb shell am force-stop $package
        Start-Sleep 90
    } }
    if ($attempt -gt 20) { throw "Gave up on $config" }
} } }
foreach ($renderer in $packages.Keys) {
    & $adb pull "/sdcard/Android/data/$($packages[$renderer])/files/Documents/benchmark" (Join-Path $Output $renderer)
}
