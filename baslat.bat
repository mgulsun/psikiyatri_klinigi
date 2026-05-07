@echo off
chcp 65001 >nul
title Psikiyatrik Gorusme Programi

echo.
echo  ============================================
echo  Psikiyatrik Gorusme Programi
echo  Baslatiliyor...
echo  ============================================
echo.

python --version >nul 2>&1
if errorlevel 1 (
    echo  [HATA] Python bulunamadi.
    echo.
    echo  Python indirme adresi:
    echo  https://www.python.org/downloads/
    echo.
    echo  Kurulum sirasinda "Add Python to PATH"
    echo  secenegini isaretleyin.
    echo.
    pause
    exit /b
)

set PORT=8765
netstat -an 2>nul | find ":%PORT% " >nul 2>&1
if not errorlevel 1 set PORT=8766

echo  Sunucu baslatiliyor: http://localhost:%PORT%
echo.

:: Chrome ile ac (diktasyon icin gerekli)
set CHROME="C:\Program Files\Google\Chrome\Application\chrome.exe"
set CHROME86="C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"

if exist %CHROME% (
    start "" %CHROME% "http://localhost:%PORT%/psikiyatrik_veritabani.html"
    echo  Chrome ile aciliyor...
) else if exist %CHROME86% (
    start "" %CHROME86% "http://localhost:%PORT%/psikiyatrik_veritabani.html"
    echo  Chrome ile aciliyor...
) else (
    echo  Chrome bulunamadi, varsayilan tarayici kullaniliyor.
    echo  En iyi deneyim icin Chrome kurmanizi tavsiye ederiz.
    start "" "http://localhost:%PORT%/psikiyatrik_veritabani.html"
)

timeout /t 2 /nobreak >nul

echo  Program calisiyor.
echo  Bu pencereyi KAPATMAYIN.
echo  Kapatmak icin Ctrl+C basin.
echo.

python -m http.server %PORT% --bind 127.0.0.1
pause
