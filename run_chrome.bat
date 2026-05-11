@echo off
REM Jalankan app di Chrome tanpa prompt pemilih perangkat.
cd /d "%~dp0"
flutter run -d chrome %*
