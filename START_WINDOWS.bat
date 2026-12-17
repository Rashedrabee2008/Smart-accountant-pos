@echo off
chcp 65001 >nul
title Smart ERP - Local Server (HTML/CSS/JS)
cd /d "%~dp0"
set PORT=4173
echo ============================================================
echo   Smart ERP - HTML / CSS / JS Standalone PC Edition
echo   Starting local server on http://127.0.0.1:%PORT% ...
echo   Keep this window open while using the app.
echo ============================================================
echo.
start "" "http://127.0.0.1:%PORT%/"

where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server %PORT% --bind 127.0.0.1
  goto :end
)

where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server %PORT% --bind 127.0.0.1
  goto :end
)

where node >nul 2>nul
if %errorlevel%==0 (
  npx --yes serve -l tcp://127.0.0.1:%PORT% .
  goto :end
)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$root = (Get-Location).Path; " ^
  "$listener = New-Object System.Net.HttpListener; " ^
  "$listener.Prefixes.Add('http://127.0.0.1:%PORT%/'); " ^
  "$listener.Start(); " ^
  "Write-Host 'PowerShell static server running at http://127.0.0.1:%PORT%/ (Press Ctrl+C to stop)'; " ^
  "$mime = @{'.html'='text/html; charset=utf-8';'.js'='application/javascript; charset=utf-8';'.css'='text/css; charset=utf-8';'.json'='application/json; charset=utf-8';'.webmanifest'='application/manifest+json; charset=utf-8';'.svg'='image/svg+xml';'.png'='image/png';'.ico'='image/x-icon';'.txt'='text/plain; charset=utf-8'}; " ^
  "while ($listener.IsListening) { " ^
  "  $ctx = $listener.GetContext(); " ^
  "  $rel = $ctx.Request.Url.AbsolutePath.TrimStart('/'); " ^
  "  if ([string]::IsNullOrEmpty($rel)) { $rel = 'index.html' }; " ^
  "  $fp = Join-Path $root ($rel -replace '/','\'); " ^
  "  if (-not (Test-Path $fp -PathType Leaf)) { $fp = Join-Path $root 'index.html' }; " ^
  "  $ext = [System.IO.Path]::GetExtension($fp).ToLowerInvariant(); " ^
  "  $ct = $mime[$ext]; if (-not $ct) { $ct = 'application/octet-stream' }; " ^
  "  $bytes = [System.IO.File]::ReadAllBytes($fp); " ^
  "  $ctx.Response.ContentType = $ct; " ^
  "  $ctx.Response.ContentLength64 = $bytes.Length; " ^
  "  $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length); " ^
  "  $ctx.Response.OutputStream.Close(); " ^
  "}"

:end
pause
