@ECHO OFF
REM ======================================================================================
REM  CRIPTA: rinomina gli archivi di C:\CASA\LTT\LTT_SOLO_PC\SALVATAGGI da .zip a .GE614
REM  Cambia solo il nome: non mette una password.
REM  USO
REM   doppio clic                                 tutti gli archivi di oggi
REM   bat AMB_Backup_2026_12_27                   un archivio solo (nome senza estensione)
REM  Non sovrascrive mai: se il nome nuovo esiste gia' si ferma con un errore.
REM ======================================================================================
SETLOCAL ENABLEEXTENSIONS DISABLEDELAYEDEXPANSION
FOR %%I IN ("%~dp0..") DO SET "PATH_DEST_S=%%~fI_SOLO_PC\SALVATAGGI"
SET "NOME="
SET "NOPAUSE="
FOR %%A IN ("%~1" "%~2") DO IF /I "%%~A"=="NOPAUSE" SET "NOPAUSE=1"
IF /I NOT "%~1"=="NOPAUSE" SET "NOME=%~1"
IF NOT DEFINED NOME FOR /F "delims=" %%X IN ('powershell -NoProfile -Command "Get-Date -Format yyyy_MM_dd"') DO SET "NOME=*_Backup_%%X"
SET "RC=0"
SET "N=0"
FOR /F "delims=" %%F IN ('DIR /S /B /A-D "%PATH_DEST_S%\%NOME%.zip" 2^>NUL') DO CALL :RINOMINA "%%~dpnF"
ECHO Archivi rinominati in .GE614: %N%
IF NOT DEFINED NOPAUSE PAUSE
EXIT /B %RC%

:RINOMINA
IF EXIST "%~1.GE614" (
    ECHO ERRORE: %~1.GE614 esiste gia'
    SET "RC=1"
    EXIT /B 0
)
REN "%~1.zip" "%~n1.GE614"
IF ERRORLEVEL 1 (
    ECHO ERRORE: %~1.zip non rinominato
    SET "RC=1"
    EXIT /B 0
)
ECHO %~1.GE614
SET /A N+=1
EXIT /B 0
