@echo off
REM Menyalakan emulator Pixel_9_Pro (tunggu sampai muncul di layar, lalu jalankan run_android.bat).
cd /d "%~dp0"
echo Memulai emulator Pixel_9_Pro ...
flutter emulators --launch Pixel_9_Pro
