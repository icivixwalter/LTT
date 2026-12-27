# TODO - vecchio lotto (`C:\CASA\LTT\LTT`)

Solo ciò che resta da fare. Il fatto è in `DONE_LTT.md`, come funziona il gestore in `README_LTT.MD`. Si lavora dalla shell di `C:\CASA\RUST_PROJECT` con `/my_path`; le regole sono nel suo `CLAUDE.md`.

Aggiornato: 2026-12-27

**Regola di sicurezza:** archivi e gestori veri non si toccano finché l'utente non approva la prova. Tutto si fa in `C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO`, che ha una copia completa degli archivi con i collegamenti già spostati.

## ATTIVE
Al massimo 3.
- **Prova dell'utente nel gestore vero:** servizi in sottofondo (Sospendi, Ferma, Nascondi con il mouse), doppio clic su ESTRAZIONE, domande e `Esempio PDF` nell'help, `Costr.Codici` con un clic. Per tornare indietro: `LTT_SOLO_PC\SALVATAGGI\PRIMA_ATTIVITA_20261227\VERO`.
- **GitHub:** primo commit e push (`SI` dell'utente), poi zip per l'ufficio nelle Releases (**da rifare** dai database puliti, con `HTML\LTT.html`) (`README_LTT.MD`, GITHUB); esportazione in `CSV` da fare.
- **UFF: creare il gestore `08_UFF_GE`** (sezione 2, dal punto 2.1).

Il gestore vero ha CONTROLLO UFFICIALE dal 2026-12-27; per tornare indietro: `LTT_SOLO_PC\SALVATAGGI\PRIMA_CONTROLLO_UFFICIALE_20261227_192031`.

## 2. UFF: PROPRIETARIO E GESTORE
Guida: `UFF\README_UFF.MD`.

| N. | Che cosa si fa | Stato |
|---|---|---|
| 2.1 | `UFF\ACCESS_SRC\CREA_UFF.ps1` si ferma nella seconda fase: Access cade (RPC 0x80010105) su `CreateForm` alla terza pagina (`…QrySlc_03_CERCA`), dopo averne fatte due. Da provare: creare una pagina per ogni avvio di Access. Dopo un errore chiudere il processo `MSACCESS -Embedding` rimasto | 🔴 errore da risolvere |
| 2.2 | `08_UFF_DATI.mdb` riempito il 2026-12-27 da `Scarica Ufficiale`: 77.726 righe fino al 24/12/2026 | ✅ |
| 2.3 | Provare le query e la finestra: navigazione, controlli, scarico | ⚪ |

## 3. DOPO L'INSTALLAZIONE
- `PROVA_ALLINEAMENTO` (circa 5 GB con i salvataggi): si cancella solo se lo dice l'utente. Gli script sono già fuori, in `ACCESS_SRC`.

## 4. MIGLIORAMENTI POSSIBILI
- Azzeramento dei non estratti con un pulsante (`README_LTT.MD`, punti deboli, 9): lo fa già Ricalcola Non Estr. della nuova attività.
- Pulsanti di ARCHIVI LOTTO che puntano a maschere mancanti (`README_LTT.MD`, MENU E FUNZIONI, griglia 7).
- `CONCORSI_Tb01_Estrazioni` di `ULTIME_ESTRAZIONI.mdb`: 2 concorsi doppi (22 righe), 187 righe con data non ufficiale, 78 con numeri diversi. Il file resta per le prove singole: chiedere se correggerlo.
- Pulsante "Aggiorna vecchio lotto" nel nuovo lotto: superato da questo lavoro, decidere se serve ancora.

## 5. SALVATAGGI
- **Cernita dell'utente:** decidere che cosa non salvare e scriverlo in `BAT\Zip_N70_ElencoFileESCLUSI.txt`. Ogni giorno nuovo il primo giro rifà l'archivio completo di ogni cartella (4,5 GB il 2026-12-27, 21 archivi, tutti OK). **Proposta, manca il sì dell'utente:** escludere `LTT_ORGINALE`, `TMP_BAT` e `PROVA_ALLINEAMENTO\SALVATAGGI` (si scende sotto 2,6 GB); `EXE` e `TMP` da valutare.
