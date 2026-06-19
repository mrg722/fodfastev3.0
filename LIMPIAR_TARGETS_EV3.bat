@echo off
set "BASE=%~dp0"
echo Cerrando java.exe...
taskkill /F /IM java.exe 2>nul
echo Borrando carpetas target...
for /d /r "%BASE%" %%d in (target) do @if exist "%%d" rd /s /q "%%d"
echo Listo.
pause
