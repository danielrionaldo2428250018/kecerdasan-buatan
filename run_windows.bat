@echo off
REM Jalankan app di desktop Windows tanpa prompt pemilih perangkat (hindari crash CLI).
cd /d "%~dp0"
flutter run -d windows %*
