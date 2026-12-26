# Menulis setelan latar ke settings.toml tanpa menghapus setelan lain.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $env:APPDATA 'rustyfiles'
$file = Join-Path $dir 'settings.toml'
$gif = (Join-Path $dir 'bg.gif').Replace('\', '\\')
$lines = @()
if (Test-Path $file) {
    Copy-Item $file "$file.sebelum-wallpaper" -Force
    $lines = @(Get-Content $file -Encoding UTF8)
}
$top = $true
$kept = foreach ($l in $lines) {
    if ($l -match '^\s*\[') { $top = $false }
    if (-not ($top -and $l -match '^\s*background_(image|opacity)\s*=')) { $l }
}
$new = @("background_image = `"$gif`"", 'background_opacity = 0.35') + @($kept)
[IO.File]::WriteAllLines($file, [string[]]$new, (New-Object Text.UTF8Encoding $false))
