# Descarga ffmpeg/ffprobe/ffplay y yt-dlp a .\tools (no van al repo por su peso ~600 MB)
$ErrorActionPreference = "Stop"
$t = Join-Path $PSScriptRoot "tools"
New-Item -ItemType Directory -Force $t | Out-Null
Invoke-WebRequest https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe -OutFile "$t\yt-dlp.exe"
$zip = "$t\ffmpeg.zip"
Invoke-WebRequest https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip -OutFile $zip
Expand-Archive $zip -DestinationPath "$t\ex" -Force
Get-ChildItem "$t\ex" -Recurse -Filter *.exe | ForEach-Object { Copy-Item $_.FullName $t -Force }
Remove-Item "$t\ex" -Recurse -Force; Remove-Item $zip
Write-Host "Listo. Uso: `$env:Path = `"$t;`$env:Path`""
