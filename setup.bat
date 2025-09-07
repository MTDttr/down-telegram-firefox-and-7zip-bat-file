@echo off
:: =========================
:: 1) تنزيل البرامج
:: =========================

echo [*] Downloading & Installing Firefox...
powershell -Command "Invoke-WebRequest https://download.mozilla.org/?product=firefox-latest&os=win64&lang=en-US -OutFile firefox.exe"
start /wait firefox.exe /S
del firefox.exe

echo [*] Downloading & Installing Telegram...
powershell -Command "Invoke-WebRequest https://telegram.org/dl/desktop/win -OutFile telegram.exe"
start /wait telegram.exe /VERYSILENT /NORESTART
del telegram.exe

echo [*] Downloading & Installing 7-Zip...
powershell -Command "Invoke-WebRequest https://www.7-zip.org/a/7z2201-x64.exe -OutFile 7zip.exe"
start /wait 7zip.exe /S
del 7zip.exe

:: =========================
:: 2) تنزيل الخلفية من GitLab
:: =========================

echo [*] Downloading Wallpapers...
powershell -Command "Invoke-WebRequest https://gitlab.com/MR.English2008/mewallpaper/-/raw/main/TranscodedWallpaper -OutFile TranscodedWallpaper"
powershell -Command "Invoke-WebRequest https://gitlab.com/MR.English2008/mewallpaper/-/raw/main/CachedImage_1024_768_POS4.jpg -OutFile CachedImage_1024_768_POS4.jpg"

:: =========================
:: 3) نسخ الملفات لمسارات يوزر RDP
:: =========================

set "destinationDir=C:\Users\RDP\AppData\Roaming\Microsoft\Windows\Themes"
set "cachedFileDir=C:\Users\RDP\AppData\Roaming\Microsoft\Windows\Themes\CachedFiles"

copy /y "TranscodedWallpaper" "%destinationDir%\TranscodedWallpaper"
copy /y "CachedImage_1024_768_POS4.jpg" "%cachedFileDir%\CachedImage_1024_768_POS4.jpg"

:: =========================
:: 4) تحديث الخلفية
:: =========================

echo [*] Applying Wallpaper...
RUNDLL32.EXE USER32.DLL,UpdatePerUserSystemParameters ,1 ,True

echo [✓] Done!
