@ECHO OFF
REM ======================================================================================
REM  SALVATAGGIO INCREMENTALE DEL PROGETTO LTT
REM  Dal 2026-12-27 il lavoro lo fa lo script unico di RUST_PROJECT, lo stesso del navigatore
REM  (menu S, voce 3): BAT\SALVA_ESTERNE.ps1, regola 2.3.6. Qui c'e' solo la chiamata.
REM   doppio clic              salva tutte le cartelle, piu' i file liberi (RADICE)
REM   bat AMB QUAT             salva solo quelle; RADICE = file liberi
REM   bat ... NOPAUSE          senza pausa finale
REM  DOVE SALVA: C:\CASA\LTT\LTT_SOLO_PC\SALVATAGGI, fuori dalla cartella di GitHub.
REM  COSA NON SALVARE: si scrive in Zip_N70_ElencoFileESCLUSI.txt.
REM  USCITA: 0 = OK, 1 = AVVISI, 2 = ERRORE
REM ======================================================================================
SETLOCAL ENABLEEXTENSIONS DISABLEDELAYEDEXPANSION
SET "PS1=C:\CASA\RUST_PROJECT\BAT\SALVA_ESTERNE.ps1"
FOR %%I IN ("%~dp0..") DO SET "PROGETTO=%%~fI"
SET "VOCI="
SET "NOPAUSE="
FOR %%A IN (%*) DO IF /I "%%~A"=="NOPAUSE" (SET "NOPAUSE=1") ELSE CALL :AGGIUNGI "%%~A"
IF NOT EXIST "%PS1%" (
    ECHO ERRORE: manca %PS1%
    IF NOT DEFINED NOPAUSE PAUSE
    EXIT /B 2
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Cartella "%PROGETTO%" -Voci "%VOCI%"
SET "RC=%ERRORLEVEL%"
IF NOT DEFINED NOPAUSE PAUSE
ENDLOCAL & EXIT /B %RC%

:AGGIUNGI
IF DEFINED VOCI (SET "VOCI=%VOCI%,%~1") ELSE SET "VOCI=%~1"
EXIT /B 0
