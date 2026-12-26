@echo off
title Missing Cheese
cd /d "%~dp0"
if not exist "MissingCheese" mkdir "MissingCheese"
cd "MissingCheese"
if errorlevel 1 goto zle
if not exist "dane" mkdir "dane"
echo Pobieram gre, razem ok. 337 MB.
call :sciagnij 0 89128960
if errorlevel 1 goto zle
call :sciagnij 1 89128960
if errorlevel 1 goto zle
call :sciagnij 2 89128960
if errorlevel 1 goto zle
call :sciagnij 3 69609168
if errorlevel 1 goto zle
echo Skladam gre...
copy /b "dane\gra0"+"dane\gra1"+"dane\gra2"+"dane\gra3" "MissingCheese.exe" >nul
for %%F in ("MissingCheese.exe") do if not "%%~zF"=="336996048" goto zle
del "dane\gra0"
del "dane\gra1"
del "dane\gra2"
del "dane\gra3"
rmdir "dane"
echo Gotowe. Gra lezy w folderze MissingCheese.
start "" "MissingCheese.exe"
timeout /t 5 >nul
exit /b

:sciagnij
if exist "dane\gra%1" for %%F in ("dane\gra%1") do if "%%~zF"=="%2" exit /b 0
echo Czesc %1 z 3
curl.exe -L --fail --retry 5 --retry-delay 2 -# -o "dane\gra%1" "https://raw.githubusercontent.com/Milox580/missing-cheese-gra/main/dane/gra%1"
if errorlevel 1 exit /b 1
for %%F in ("dane\gra%1") do if not "%%~zF"=="%2" exit /b 1
exit /b 0

:zle
echo.
echo Pobieranie przerwane. Odpal ten plik jeszcze raz, gotowe czesci zostaja.
pause
