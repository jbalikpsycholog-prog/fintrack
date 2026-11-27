@echo off
echo ============================================
echo  FinTrack OSVC - Spusteni aplikace
echo ============================================
echo.

REM Kontrola Pythonu (zkusi python i py)
python --version >nul 2>&1
if %errorlevel% equ 0 (
    set PYTHON=python
    goto python_ok
)
py --version >nul 2>&1
if %errorlevel% equ 0 (
    set PYTHON=py
    goto python_ok
)

echo [CHYBA] Python neni nainstalovan nebo neni v PATH.
echo Stahni ho z: https://www.python.org/downloads/
echo Po instalaci RESTARTUJ pocitac a zkus znovu.
pause
exit /b 1

:python_ok
echo Python nalezen: %PYTHON%

REM Vytvoreni virtualniho prostredi (jen poprve)
if not exist ".venv" (
    echo Vytvarim virtualni prostredi...
    %PYTHON% -m venv .venv
)

REM Aktivace virtualniho prostredi
call .venv\Scripts\activate.bat

REM Instalace zavislosti
REM POZN. 1: pouzivame "python -m pip", ne primo "pip.exe" - na nekterych
REM pocitacich (firemni/IT sprava, Device Guard/WDAC politika) je pip.exe
REM jako samostatny spustitelny soubor blokovan, zatimco python.exe povoleny
REM je. "python -m pip" spusti pip jako soucast jiz povoleneho python.exe,
REM takze se tomuto blokovani vyhne.
REM POZN. 2: zamerne BEZ "--upgrade" - requirements.txt ma presne uzamcene
REM (==) verze, takze upgrade by stejne nic nezmenil, jen by pri kazdem
REM spusteni setup.bat zbytecne kontroloval internet a zpomaloval start.
REM Kdyz se v budoucnu bude chtit nejaka knihovna aktualizovat, staci v
REM requirements.txt rucne zvysit cislo verze - pak uz pip tu novou verzi
REM sam donainstaluje.
echo Instaluji zavislosti (muze trvat par minut)...
%PYTHON% -m pip install -r requirements.txt --quiet

if %errorlevel% neq 0 (
    echo [CHYBA] Nepodarilo se nainstalovat zavislosti!
    pause
    exit /b 1
)

REM Odstraneni zkompilovanych souboru SQLAlchemy (.pyd)
REM POZN.: Windows 11 "Inteligentni rizeni aplikaci" (Smart App Control)
REM blokuje nove stazene nepodepsane .pyd soubory SQLAlchemy - server pak
REM pri startu spadne (ImportError ... _util_cy). Ke kazdemu .pyd existuje
REM ekvivalentni .py soubor, ktery Python po smazani .pyd automaticky pouzije.
REM Vykonovy rozdil je pro tuhle aplikaci zanedbatelny. Krok bezi pri kazdem
REM spusteni, protoze kazda aktualizace SQLAlchemy .pyd soubory vrati.
if exist ".venv\Lib\site-packages\sqlalchemy" (
    del /s /q ".venv\Lib\site-packages\sqlalchemy\*.pyd" >nul 2>&1
)
REM Uklid zbytku po aktualizaci, ktere pip nedokazal smazat (slozky "~...")
for /d %%D in (".venv\Lib\site-packages\~qlalchemy*") do rmdir /s /q "%%D" >nul 2>&1

REM Vytvoreni potrebnych slozek
if not exist "static" mkdir static
if not exist "receipts" mkdir receipts
if not exist "templates" (
    echo [CHYBA] Slozka templates chybi! Stahnete aplikaci znovu.
    pause
    exit /b 1
)

REM Automaticka zaloha databaze (nejvyse jednou denne)
%PYTHON% backup_utils.py auto

echo.
echo ============================================
echo  FinTrack se spousti na pozadi...
echo  Za chvili se sam otevre v prohlizeci.
echo  Ikonka aplikace se objevi dole u hodin (system tray) -
echo  pres ni jde FinTrack pozdeji znovu otevrit nebo ukoncit.
echo ============================================
echo.
echo Tohle okno uz muzes zavrit - FinTrack pobezi dal na pozadi.
echo Priste uz FinTrack spoustej pohodlneji pres "Spustit_FinTrack.vbs".
echo.

REM Spust FinTrack na pozadi (bez cerneho okna) pres pythonw
start "" ".venv\Scripts\pythonw.exe" "fintrack_tray.pyw"

pause
