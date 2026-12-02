# Copies Check-StartSearch.ps1 into index.html so the page always shows the current script.
# Run after editing the script:  powershell -ExecutionPolicy Bypass -File .\build.ps1
$root = $PSScriptRoot
$script = [IO.File]::ReadAllText((Join-Path $root 'Check-StartSearch.ps1'))
if ($script -match '</script') { throw 'The script must not contain "</script".' }
$pagePath = Join-Path $root 'index.html'
$page = [IO.File]::ReadAllText($pagePath)
$pattern = '(?s)(<script type="text/plain" id="src">).*?(</script>)'
if ($page -notmatch $pattern) { throw 'Embed marker not found in index.html.' }
$page = [regex]::Replace($page, $pattern, { param($m) $m.Groups[1].Value + "`n" + $script + $m.Groups[2].Value })
[IO.File]::WriteAllText($pagePath, $page, (New-Object Text.UTF8Encoding $false))
Write-Host 'index.html updated.'
