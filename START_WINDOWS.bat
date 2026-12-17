@echo off
setlocal
cd /d "%~dp0"
set PORT=4173
set URL=http://127.0.0.1:%PORT%/

echo ==================================================
echo   Smart ERP - Standalone HTML / CSS / JS Edition
echo   Running locally at %URL%
echo   Keep this window open while using the app.
echo ==================================================
echo.

start "" /b cmd /c "ping -n 2 127.0.0.1 >nul & start "" "%URL%""

where py >nul 2>&1
if %ERRORLEVEL%==0 (
  py -3 -m http.server %PORT% --bind 127.0.0.1
  goto :end
)

where python >nul 2>&1
if %ERRORLEVEL%==0 (
  python -m http.server %PORT% --bind 127.0.0.1
  goto :end
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$root=(Get-Location).Path; $l=New-Object System.Net.HttpListener; $l.Prefixes.Add('http://127.0.0.1:%PORT%/'); $l.Start(); Write-Host 'Server running at http://127.0.0.1:%PORT%/ (Press Ctrl+C to stop)'; $mime=@{'.html'='text/html; charset=utf-8';'.js'='application/javascript; charset=utf-8';'.mjs'='application/javascript; charset=utf-8';'.css'='text/css; charset=utf-8';'.json'='application/json; charset=utf-8';'.webmanifest'='application/manifest+json; charset=utf-8';'.png'='image/png';'.jpg'='image/jpeg';'.jpeg'='image/jpeg';'.svg'='image/svg+xml';'.ico'='image/x-icon';'.woff2'='font/woff2';'.woff'='font/woff';'.txt'='text/plain; charset=utf-8'}; while($l.IsListening){ $c=$l.GetContext(); $p=[System.Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/')); if([string]::IsNullOrWhiteSpace($p)){$p='index.html'}; $rel=$p -replace '/','\'; $f=[System.IO.Path]::GetFullPath((Join-Path $root $rel)); if(-not $f.StartsWith($root) -or -not (Test-Path $f -PathType Leaf)){ if(-not [System.IO.Path]::HasExtension($p)){$f=Join-Path $root 'index.html'} }; if(Test-Path $f -PathType Leaf){ $ext=[System.IO.Path]::GetExtension($f).ToLowerInvariant(); $ct=if($mime.ContainsKey($ext)){$mime[$ext]}else{'application/octet-stream'}; $b=[System.IO.File]::ReadAllBytes($f); $c.Response.ContentType=$ct; $c.Response.ContentLength64=$b.Length; $c.Response.OutputStream.Write($b,0,$b.Length) }else{ $c.Response.StatusCode=404 }; $c.Response.Close() }"

:end
pause
