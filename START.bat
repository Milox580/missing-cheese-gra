@echo off
cd /d "%~dp0"
if not exist "dane\gra0" goto graj
echo Skladam gre, chwila...
copy /b "dane\gra0"+"dane\gra1"+"dane\gra2"+"dane\gra3" "MissingCheese.exe" >nul
for %%F in ("MissingCheese.exe") do if not "%%~zF"=="336996048" goto zle
del "dane\gra0"
del "dane\gra1"
del "dane\gra2"
del "dane\gra3"
rmdir "dane"
:graj
powershell -NoProfile -Command "Unblock-File -LiteralPath '.\MissingCheese.exe'" >nul 2>nul
start "" "MissingCheese.exe"
exit /b
:zle
echo Cos sie nie sciagnelo do konca. Pobierz i rozpakuj jeszcze raz.
pause
