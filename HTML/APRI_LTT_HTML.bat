@ECHO OFF
REM  Ricostruisce SEMPRE LTT.html, poi la apre nel browser. Lo chiama anche il gestore (casella GESTIONI, voce MAPPA LTT.html).
REM  Senza Python o senza RUST_PROJECT (ufficio) apre la pagina gia' pronta.   NOAPRI = ricostruisce soltanto
TITLE MAPPA LTT.html
CD /D "%~dp0"
SET "RC=0"
ECHO Ricostruisco LTT.html, qualche secondo...
WHERE python >NUL 2>NUL && python GENERA_LTT_HTML.py || SET "RC=2"
IF "%RC%"=="2" ECHO Non ricostruita: apro quella di prima.
IF /I "%~1"=="NOAPRI" EXIT /B %RC%
IF NOT EXIST LTT.html (
    ECHO ERRORE: manca LTT.html
    PAUSE
    EXIT /B 2
)
START "" "%~dp0LTT.html"
EXIT /B %RC%
