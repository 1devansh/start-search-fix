# Apps won't open from Windows Search unless you run them as admin

A fix-it guide and a small checker script for one Windows 11 problem: apps open fine from desktop shortcuts, but clicking them in Search or the Start menu does nothing unless you choose **Run as administrator**.

On the PC where this was found, the Start and Search processes (`StartMenuExperienceHost` and `SearchHost`) had been running for 21 days. The PC kept sleeping instead of restarting, and a restart chosen from the Start menu was logged but never happened. Ending just those two processes fixed it straight away.

## Quick fix

Don't open these tools from Search, since Search is the broken part.

**Task Manager:** press `Ctrl+Shift+Esc`, then right-click **Start** → **End task**, and do the same for **Search**. Windows reopens both by itself, and nothing else closes.

**PowerShell:** press `Win+R`, type `powershell`, press Enter, and run:

```powershell
Stop-Process -Name StartMenuExperienceHost, SearchHost -Force
```

Then restart Windows for real: **Start → Power → Restart**, not Shut down. With Fast Startup on, Shut down does not fully restart Windows, and Task Manager's Up time keeps counting. If Restart doesn't happen, use `Ctrl+Alt+Del` → power icon → Restart, or run `shutdown /r /t 0`. To confirm it worked, open **Task Manager → Performance → CPU** and check that **Up time** shows minutes.

## Checker script

[`Check-StartSearch.ps1`](Check-StartSearch.ps1) reads settings and the System event log and reports:

- when Windows really last started (sleep doesn't count)
- how long Start and Search have been running
- restarts that were requested but never happened
- sleeps since boot, app updates blocked because files were in use, and work waiting for a restart
- whether UAC and Fast Startup are on

It changes nothing unless you answer **Y**, and then it only restarts Start and Search. It runs without admin rights in Windows PowerShell 5.1.

To run it, open PowerShell with `Win+R` → `powershell`, then paste the whole file and press Enter. Pasting works even where running `.ps1` files is blocked. You can also save the file and run `powershell -ExecutionPolicy Bypass -File .\Check-StartSearch.ps1`.

## The page

The guide is live at **https://1devansh.github.io/start-search-fix/**. `index.html` is that page, with the script embedded and a timeline of the example PC. After editing the script, run `build.ps1` to copy it into the page.

## What this is and isn't

This is one PC's case and the fix that worked on it, not a proven root cause. Things ruled out on that PC: UAC settings, shortcut file associations, AppLocker and software restriction policies, compatibility flags forcing admin, and the apps themselves, which opened fine without admin when started through File Explorer.

Tested on Windows 11, build 26200, December 2026.

## Did this work for you?

Open an issue and say so: [it worked](https://github.com/1devansh/start-search-fix/issues/new?title=Worked%20for%20me) or [it didn't](https://github.com/1devansh/start-search-fix/issues/new?title=Didn%27t%20work%20for%20me). Include your Windows version and, if you ran it, the checker's output. Reports from other PCs show how common this cause really is.

## License

[MIT](LICENSE). Free to use, share and change.

If this saved you a reinstall, you can [buy me a coffee](https://buymeacoffee.com/1devanshbuilds). It stays free either way.
