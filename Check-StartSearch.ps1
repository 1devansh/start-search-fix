& {
# Start/Search launch checker
# Symptom: apps won't open from Windows Search or Start unless you pick
# "Run as administrator", while desktop shortcuts open normally.
# Runs as a normal user. It only reads settings and the System event log,
# and asks before restarting the Start and Search processes.

function Show($state, $text) {
  $c = @{ OK = 'Green'; WARN = 'Yellow'; INFO = 'Gray' }[$state]
  Write-Host ('  [{0,-4}] ' -f $state) -ForegroundColor $c -NoNewline
  Write-Host $text
}
function Age($t) {
  if (-not $t) { return 'an unknown time' }
  $s = (Get-Date) - $t
  if ($s.TotalDays -ge 1) { return ('{0} days' -f [int][math]::Floor($s.TotalDays)) }
  if ($s.TotalHours -ge 1) { return ('{0} hours' -f [int][math]::Floor($s.TotalHours)) }
  return ('{0} minutes' -f [int][math]::Ceiling($s.TotalMinutes))
}

Write-Host ''
Write-Host 'Start/Search launch checker' -ForegroundColor Cyan
Write-Host ''
$score = 0

# 1. When did Windows really last start?
$boot = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
if (((Get-Date) - $boot).TotalDays -gt 3) {
  $score++
  Show WARN ("Windows last started $(Age $boot) ago ($boot). Sleep and closing the lid don't count.")
} else {
  Show OK ("Windows started $(Age $boot) ago.")
}

# 2. How long have the Start and Search processes been running?
$hostProcs = @(Get-Process StartMenuExperienceHost, SearchHost -ErrorAction SilentlyContinue)
$oldest = $hostProcs | ForEach-Object { $_.StartTime } | Sort-Object | Select-Object -First 1
$hostsFresh = $oldest -and (((Get-Date) - $oldest).TotalHours -lt 1)
if (-not $oldest) {
  Show INFO 'Start and Search processes are not running right now.'
} elseif (((Get-Date) - $oldest).TotalDays -gt 3) {
  $score++
  Show WARN ("Start and Search have been running for $(Age $oldest) without a fresh start.")
} else {
  Show OK ("Start and Search started $(Age $oldest) ago.")
}

# 3. App updates stuck because their files are in use (error 0x80073D02)
$stuck = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-WindowsUpdateClient'; Id = 20; StartTime = $boot } -ErrorAction SilentlyContinue |
  Where-Object { $_.Message -match '0x80073D02' })
if ($stuck.Count -gt 0) {
  Show INFO ("$($stuck.Count) app update(s) failed since then because the app was in use. They finish after a restart.")
}

# 4. Restarts that were requested but never happened
$requests = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'User32'; Id = 1074; StartTime = $boot } -ErrorAction SilentlyContinue |
  Where-Object { ("$($_.Properties[4].Value)" -match 'restart') -or ($_.Message -match 'restart of computer') })
if ($requests.Count -gt 0) {
  $score += 2
  $last = $requests[0]
  $who = Split-Path -Leaf ("$($last.Properties[0].Value)" -replace ' \(.*\)$', '')
  Show WARN ("A restart was requested $($requests.Count) time(s) since then (last at $($last.TimeCreated), by $who), but Windows never restarted.")
} else {
  Show OK 'No unfinished restart requests since the last start.'
}

# 5. Sleep instead of restart
$sleeps = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-Kernel-Power'; Id = 42; StartTime = $boot } -ErrorAction SilentlyContinue).Count
if ($sleeps -gt 0) { Show INFO ("The PC has gone to sleep $sleeps time(s) since Windows last started.") }

# 6. Work waiting for a restart
$pending = @()
if (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending') { $pending += 'Windows components' }
if (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired') { $pending += 'Windows Update' }
if (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction SilentlyContinue) { $pending += 'files waiting to be replaced' }
if ($pending.Count -gt 0) {
  Show INFO ('Waiting for a restart: ' + ($pending -join ', ') + '.')
} else {
  Show OK 'Nothing is waiting for a restart.'
}

# 7. Settings that cause a different version of this problem
$sys = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' -ErrorAction SilentlyContinue
if ($sys -and $sys.EnableLUA -eq 0) {
  Show WARN 'UAC is switched off. Store apps refuse to start like this; a stale Start menu is not your main problem.'
} else {
  Show OK 'UAC is on.'
}
$hiber = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' -ErrorAction SilentlyContinue).HiberbootEnabled
if ($hiber -eq 1) { Show INFO 'Fast Startup is on, so "Shut down" does not fully restart Windows (Up time keeps counting). Use "Restart".' }

# Verdict
Write-Host ''
if ($score -ge 1 -and $hostsFresh) {
  Write-Host 'Verdict: Start and Search were restarted recently, but Windows itself still needs a real restart.' -ForegroundColor Yellow
} elseif ($score -ge 3) {
  Write-Host 'Verdict: strong match. Start and Search are most likely stale.' -ForegroundColor Yellow
} elseif ($score -ge 1) {
  Write-Host 'Verdict: partial match. Restarting Start and Search is still safe to try.' -ForegroundColor Yellow
} else {
  Write-Host 'Verdict: no sign of this problem. The cause is probably something else.' -ForegroundColor Green
}
Write-Host ''

# Fix: restart only the two processes. Windows reopens them by itself.
$answer = 'skip'
try { $answer = Read-Host 'Restart the Start and Search processes now? Nothing else is closed. (Y/n)' } catch { }
if ($answer -eq '' -or $answer -match '^[yY]') {
  Stop-Process -Name StartMenuExperienceHost, SearchHost -Force -ErrorAction SilentlyContinue
  Start-Sleep -Seconds 3
  $fresh = @(Get-Process StartMenuExperienceHost, SearchHost -ErrorAction SilentlyContinue | Where-Object { ((Get-Date) - $_.StartTime).TotalMinutes -lt 1 })
  if ($fresh.Count -gt 0) { Show OK 'Start and Search restarted. Try opening an app from Search now.' }
  else { Show INFO 'They will reopen the next time you press Start. Try opening an app from Search.' }
} else {
  Show INFO 'Skipped. Nothing was changed.'
}

Write-Host ''
Write-Host 'Then do one real restart: Start > Power > Restart (not Shut down).'
Write-Host 'If the PC doesn''t actually restart, save your work, press Win+R and run:  shutdown /r /t 0'
Write-Host ''
}
