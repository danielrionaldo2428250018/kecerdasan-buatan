@echo off
REM Menjalankan app di perangkat/emulator Android pertama yang terdeteksi.
REM Pastikan HP (USB debugging) sudah tersambung ATAU emulator sudah menyala.
cd /d "%~dp0"
flutter run -d android %*
