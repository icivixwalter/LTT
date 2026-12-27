# MAPPA DEGLI OGGETTI DEL LOTTO

Generata il 27/12/2026 22:20 da `HTML\GENERA_LTT_HTML.py`: non si modifica a mano. Un proprietario = un `.mdb`.

## RIEPILOGO
| N. | Proprietario | A che cosa serve | MB | Tabelle | Link | Rotti | Query | Form | Report | Moduli | Macro |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `AMB\AMB_ARCHIVI.mdb` | ambi: archivio | 4,4 | 3 | 19 | 0 | 16 | 0 | 0 | 1 | 0 |
| 2 | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | ambi: non estratti | 8,5 | 5 | 18 | 0 | 36 | 1 | 0 | 56 | 2 |
| 3 | `AMB\AMB_CODICI.mdb` | ambi: codici per estrazione e ruota (ID_AMB) | 85,5 | 5 | 2 | 0 | 10 | 3 | 0 | 0 | 1 |
| 4 | `AMB\AMB_FLAG.mdb` | ambi: scelte e giocate | 0,3 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | `CINQ\CINQ.mdb` | cinquine: archivio | 531,1 | 3 | 1 | 0 | 18 | 3 | 0 | 7 | 0 |
| 6 | `CINQ\CINQ_LE_BASI.mdb` | cinquine: basi | 24,3 | 5 | 35 | 0 | 73 | 14 | 0 | 29 | 3 |
| 7 | `DATI\DATI.mdb` | estrazioni dal 1939 e definizioni | 21,0 | 17 | 29 | 0 | 77 | 21 | 2 | 7 | 3 |
| 8 | `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` | gestore principale: maschere, menu, controlli | 13,9 | 14 | 62 | 0 | 228 | 57 | 0 | 69 | 5 |
| 9 | `QUAT\QUAT_ARCHIVI.mdb` | quaterne: archivio | 383,0 | 2 | 25 | 0 | 14 | 1 | 0 | 2 | 0 |
| 10 | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | quaterne: non estratte | 1454,4 | 5 | 32 | 0 | 48 | 1 | 0 | 17 | 1 |
| 11 | `QUAT\QUAT_Basi_1e2e3.MDB` | quaterne: basi 1, 2 e 3 (di appoggio) | 20,5 | 4 | 32 | 0 | 64 | 2 | 0 | 25 | 0 |
| 12 | `QUAT\QUAT_CODICI.MDB` | quaterne: codici (ID_QUAT) | 30,8 | 1 | 5 | 0 | 3 | 0 | 0 | 0 | 0 |
| 13 | `QUAT\QUAT_LE_BASI.mdb` | quaterne: basi | 37,3 | 3 | 48 | 0 | 42 | 12 | 0 | 19 | 0 |
| 14 | `SCHED\SCHED.mdb` | schedine giocate | 21,6 | 7 | 34 | 0 | 61 | 16 | 0 | 35 | 6 |
| 15 | `SCHED\SCHED_CARICA_DATI.mdb` | maschere per caricare le schedine | 5,9 | 10 | 57 | 0 | 255 | 76 | 5 | 50 | 10 |
| 16 | `TERN\TERN_ARCHIVI.mdb` | terni: archivio | 35,0 | 2 | 13 | 0 | 9 | 1 | 0 | 2 | 0 |
| 17 | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | terni: non estratti | 56,5 | 4 | 12 | 0 | 47 | 3 | 0 | 5 | 0 |
| 18 | `TERN\TERN_BASI_ESTRATTE.mdb` | terni: basi estratte (di appoggio) | 1,1 | 2 | 25 | 0 | 25 | 0 | 0 | 1 | 2 |
| 19 | `TERN\TERN_CODICI.MDB` | terni: codici (ID_TERN) | 159,1 | 2 | 5 | 0 | 11 | 0 | 0 | 0 | 0 |
| 20 | `TERN\TERN_LE_BASI.mdb` | terni: basi | 2,2 | 3 | 29 | 0 | 50 | 22 | 0 | 2 | 3 |
| 21 | `TERN\TERN_SCHEDINE_INTEGRALI.mdb` | terni: schedine integrali (di appoggio) | 2,0 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 22 | `TMP\TMP.mdb` | tabelle temporanee | 3,1 | 34 | 0 | 0 | 26 | 0 | 0 | 0 | 2 |
| 23 | `UFF\MDB\08_UFF_DATI.mdb` | archivio ufficiale (in costruzione) | 8,0 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 24 | `UFF\MDB\08_UFF_GE_NUOVO.mdb` | gestore dell'archivio ufficiale (in costruzione) | 0,3 | 0 | 4 | 0 | 12 | 2 | 0 | 2 | 0 |
| 25 | `UTILTT\UTILTT.mdb` | menu, parametri e oggetti di servizio | 5,7 | 21 | 39 | 0 | 194 | 8 | 6 | 45 | 0 |

## LINK FRA I DATABASE
Fra parentesi il numero di tabelle collegate.

| Proprietario | Prende le tabelle da | Lo usano |
|---|---|---|
| `AMB\AMB_ARCHIVI.mdb` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `AMB\AMB_CODICI.mdb` (2), `DATI\DATI.mdb` (15), `UTILTT\UTILTT.mdb` (1) | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb`, `AMB\AMB_CODICI.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `DATI\DATI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `AMB\AMB_ARCHIVI.mdb` (1), `AMB\AMB_CODICI.mdb` (3), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_CODICI.MDB` (1), `TMP\TMP.mdb` (1), `UTILTT\UTILTT.mdb` (10) | `AMB\AMB_ARCHIVI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `AMB\AMB_CODICI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2) | `AMB\AMB_ARCHIVI.mdb`, `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `DATI\DATI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `AMB\AMB_FLAG.mdb` | - | `DATI\DATI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `UTILTT\UTILTT.mdb` |
| `CINQ\CINQ.mdb` | `UTILTT\UTILTT.mdb` (1) | `SCHED\SCHED_CARICA_DATI.mdb` |
| `CINQ\CINQ_LE_BASI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_CODICI.mdb` (1), `DATI\DATI.mdb` (3), `QUAT\QUAT_ARCHIVI.mdb` (2), `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` (2), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (3), `TERN\TERN_CODICI.MDB` (1), `TMP\TMP.mdb` (4), `UTILTT\UTILTT.mdb` (15) | `SCHED\SCHED_CARICA_DATI.mdb` |
| `DATI\DATI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_CODICI.mdb` (5), `AMB\AMB_FLAG.mdb` (4), `TERN\TERN_ARCHIVI.mdb` (2), `UTILTT\UTILTT.mdb` (16) | `AMB\AMB_ARCHIVI.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_CODICI.MDB`, `TERN\TERN_LE_BASI.mdb`, `UFF\MDB\08_UFF_GE_NUOVO.mdb`, `UTILTT\UTILTT.mdb` |
| `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (2), `AMB\AMB_CODICI.mdb` (4), `AMB\AMB_FLAG.mdb` (3), `DATI\DATI.mdb` (15), `QUAT\QUAT_ARCHIVI.mdb` (2), `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` (2), `QUAT\QUAT_CODICI.MDB` (1), `QUAT\QUAT_LE_BASI.mdb` (1), `SCHED\SCHED.mdb` (4), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (3), `TERN\TERN_CODICI.MDB` (2), `TERN\TERN_LE_BASI.mdb` (1), `TMP\TMP.mdb` (7), `UFF` (1), `UTILTT\UTILTT.mdb` (10) | - |
| `QUAT\QUAT_ARCHIVI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `DATI\DATI.mdb` (4), `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` (1), `QUAT\QUAT_Basi_1e2e3.MDB` (4), `QUAT\QUAT_CODICI.MDB` (1), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (1), `TERN\TERN_CODICI.MDB` (2), `TMP\TMP.mdb` (2), `UTILTT\UTILTT.mdb` (6) | `CINQ\CINQ_LE_BASI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_CODICI.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` |
| `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (2), `DATI\DATI.mdb` (6), `QUAT\QUAT_ARCHIVI.mdb` (2), `QUAT\QUAT_CODICI.MDB` (1), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (1), `TMP\TMP.mdb` (1), `UTILTT\UTILTT.mdb` (17) | `CINQ\CINQ_LE_BASI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_CODICI.MDB`, `QUAT\QUAT_LE_BASI.mdb` |
| `QUAT\QUAT_Basi_1e2e3.MDB` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_CODICI.mdb` (1), `DATI\DATI.mdb` (3), `QUAT\QUAT_ARCHIVI.mdb` (1), `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` (2), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (3), `TERN\TERN_CODICI.MDB` (1), `TMP\TMP.mdb` (2), `UTILTT\UTILTT.mdb` (15) | `QUAT\QUAT_ARCHIVI.mdb` |
| `QUAT\QUAT_CODICI.MDB` | `QUAT\QUAT_ARCHIVI.mdb` (1), `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` (2), `TERN\TERN_CODICI.MDB` (2) | `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED_CARICA_DATI.mdb` |
| `QUAT\QUAT_LE_BASI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `AMB\AMB_CODICI.mdb` (2), `DATI\DATI.mdb` (16), `QUAT\QUAT_ARCHIVI.mdb` (2), `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` (2), `QUAT\QUAT_CODICI.MDB` (1), `TERN\TERN_ARCHIVI.mdb` (3), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (1), `TERN\TERN_CODICI.MDB` (2), `TMP\TMP.mdb` (3), `UTILTT\UTILTT.mdb` (13) | `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` |
| `SCHED\SCHED.mdb` | `AMB\AMB_ARCHIVI.mdb` (3), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `AMB\AMB_CODICI.mdb` (2), `DATI\DATI.mdb` (14), `QUAT\QUAT_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (1), `TERN\TERN_CODICI.MDB` (2), `TMP\TMP.mdb` (1), `UTILTT\UTILTT.mdb` (6) | `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `SCHED\SCHED_CARICA_DATI.mdb` |
| `SCHED\SCHED_CARICA_DATI.mdb` | `AMB\AMB_ARCHIVI.mdb` (1), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `AMB\AMB_CODICI.mdb` (2), `CINQ\CINQ.mdb` (3), `CINQ\CINQ_LE_BASI.MDB` (2), `DATI\DATI.mdb` (16), `QUAT\QUAT_ARCHIVI.mdb` (2), `QUAT\QUAT_CODICI.MDB` (1), `SCHED\SCHED.mdb` (4), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (1), `TERN\TERN_CODICI.MDB` (2), `TERN\TERN_LE_BASI.mdb` (1), `TMP\TMP.mdb` (6), `UTILTT\UTILTT.mdb` (13) | - |
| `TERN\TERN_ARCHIVI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `DATI\DATI.mdb` (6), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (1), `TERN\TERN_CODICI.MDB` (1), `TERN\TERN_LE_BASI.mdb` (1), `UTILTT\UTILTT.mdb` (1) | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `DATI\DATI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_CODICI.MDB`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `QUAT\QUAT_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_BASI_ESTRATTE.mdb` (1), `TERN\TERN_CODICI.MDB` (2), `TMP\TMP.mdb` (1), `UTILTT\UTILTT.mdb` (1) | `CINQ\CINQ_LE_BASI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `TERN\TERN_BASI_ESTRATTE.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_CODICI.mdb` (1), `DATI\DATI.mdb` (5), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (2), `TERN\TERN_CODICI.MDB` (2), `TERN\TERN_SCHEDINE_INTEGRALI.mdb` (1), `TMP\TMP.mdb` (2), `UTILTT\UTILTT.mdb` (8) | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `UTILTT\UTILTT.mdb` |
| `TERN\TERN_CODICI.MDB` | `DATI\DATI.mdb` (1), `TERN\TERN_ARCHIVI.mdb` (2), `TMP\TMP.mdb` (2) | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_CODICI.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `TERN\TERN_LE_BASI.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (1), `AMB\AMB_CODICI.mdb` (2), `DATI\DATI.mdb` (5), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (2), `TERN\TERN_CODICI.MDB` (2), `TERN\TERN_SCHEDINE_INTEGRALI.mdb` (1), `TMP\TMP.mdb` (2), `UTILTT\UTILTT.mdb` (10) | `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb` |
| `TERN\TERN_SCHEDINE_INTEGRALI.mdb` | - | `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_LE_BASI.mdb` |
| `TMP\TMP.mdb` | - | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_CODICI.MDB`, `TERN\TERN_LE_BASI.mdb`, `UTILTT\UTILTT.mdb` |
| `UFF\MDB\08_UFF_DATI.mdb` | - | `UFF\MDB\08_UFF_GE_NUOVO.mdb` |
| `UFF\MDB\08_UFF_GE_NUOVO.mdb` | `DATI\DATI.mdb` (1), `UFF\MDB\08_UFF_DATI.mdb` (3) | - |
| `UTILTT\UTILTT.mdb` | `AMB\AMB_ARCHIVI.mdb` (2), `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` (2), `AMB\AMB_CODICI.mdb` (4), `AMB\AMB_FLAG.mdb` (3), `DATI\DATI.mdb` (17), `TERN\TERN_ARCHIVI.mdb` (2), `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` (2), `TERN\TERN_BASI_ESTRATTE.mdb` (1), `TERN\TERN_CODICI.MDB` (2), `TMP\TMP.mdb` (4) | `AMB\AMB_ARCHIVI.mdb`, `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb`, `CINQ\CINQ.mdb`, `CINQ\CINQ_LE_BASI.mdb`, `DATI\DATI.mdb`, `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, `QUAT\QUAT_ARCHIVI.mdb`, `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb`, `QUAT\QUAT_Basi_1e2e3.MDB`, `QUAT\QUAT_LE_BASI.mdb`, `SCHED\SCHED.mdb`, `SCHED\SCHED_CARICA_DATI.mdb`, `TERN\TERN_ARCHIVI.mdb`, `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb`, `TERN\TERN_BASI_ESTRATTE.mdb`, `TERN\TERN_LE_BASI.mdb` |

## OGGETTI DI SERVIZIO
Menu, parametri, definizioni, moduli e maschere comuni.

| Proprietario | Tipo | Oggetti di servizio |
|---|---|---|
| `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | MODULI | `Modulo1`, `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL`, `UTIL_Nro10_N01_Recupero_Nome_Pagina_Corrente`, `UTIL_Nro10_N02_Recupero_DATI_CONTROLLI_FORM_CORRENTE`, `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE`, `UTIL_Nro12_N01_TROVA_LE_ROUTINE`, `UTIL_Nro20_N01_BLOCCO_ITERAZIONE`, `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM`, `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB`, `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB`, `UTIL_Nro60_N02_MENU_GESTITI`, `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM`, `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM`, `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function`, `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function`, `UTIL_Nro70_N01_LE_ROUTINE_PUBBLICHE`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro01_FORM`, `UTIL_Nro99_N03_GLOBAL_Nro01_VARIABILI`, `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM`, `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM`, `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI`, `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE`, `UTILMdl01_N01_ESPORTA_OGGETTI_GESTIONI`, `UTILMdl60_N01_MENU_GESTITI`, `UTILMdl61_N01_Recupero_Nome_Pagina_Corrente`, `UTILMdl70_N01_GLOBAL_COLORI` |
| `CINQ\CINQ.mdb` | MODULI | `Modulo1`, `Modulo2` |
| `CINQ\CINQ_LE_BASI.mdb` | MODULI | `AAGESTFrm02_S01_OGGETTI_BASE`, `Modulo1`, `Modulo3_ADO`, `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE`, `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM`, `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB`, `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB`, `UTIL_Nro60_n02_MENU_GESTITI`, `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM`, `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM`, `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function`, `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function`, `UTIL_Nro61_N01_SALVATAGGIO_PARAMETRO_CODICE_OGGETTO`, `UTIL_Nro62_N01_QUERY_PARAMETRICA`, `UTIL_Nro70_N02_LE_FUNZIONI_PUBBLICHE`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro02_FORM`, `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM`, `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM`, `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI`, `UTIL01_n35_COSTRUISCI_QUERY_SELECT_ATTI_PER_SOGGETTO` |
| `DATI\DATI.mdb` | TABELLE | `DF_CALEND`, `DF_CODICE`, `DF_ESTRAZ`, `DF_GIOCATE`, `DF_GRUPP_SCH`, `DF_PARAMETRI`, `DF_PREMI`, `DF_QUOTE_GIOCATE`, `DF_RUOTE`, `DF_TABELLONE_DI_GIOCO` |
| `DATI\DATI.mdb` | MODULI | `GLOBAL_COLORI`, `Modulo2` |
| `DATI\DATI.mdb` | MACRO | `cerca_FORM`, `cerca_Qry`, `cerca_TABELLA` |
| `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` | TABELLE | `HELP_TbVOCI`, `LTT_Tb01_WEB`, `OGGETTI_DF01_CODICI_PROGETTO`, `OGGETTI_Tb01_TUTTI` |
| `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` | FORM | `AAA_HELP_Frm01_GENERALE`, `AAGESTFrm01_N01_GESTIONI`, `AAGESTFrm02_S01_PARAM_OGGETTI`, `AAGESTFrm03_S01_Controllo_a_Sched_01_con_6_campiTXT`, `AAGESTFrm04_S01_Controllo_a_Sched_02_Elenco`, `GEST_Frm02_M01_OGGETTI_DATABASE`, `GEST_Frm02_S01_ELENCO_OGGETTI_DATABASE`, `MODELLO_Frm12_S01_TUTTI_SERVIZI`, `UTIL_Frm_Nr00_M01_UTILITA_md_schede`, `UTIL_Frm_Nr01_M01_UTILITA_TUTTI_PROGETTI`, `UTILIT_FrmN02_M01_CERCA_OGGETTI`, `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE`, `UTILMSsys_Frm_Nrs99_M01_OGGETTI_DB`, `UTILMSsys_Frm_Nrx100_S01_ELENCO_OGGETTI_DB_S01` |
| `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` | MODULI | `A01_COPIO_OGGETTI_UTIL`, `AAGESTFrm01_N01_GESTIONI_Mdl01_ATTIVITA_GESTITE`, `AAGESTFrm02_S01_OGGETTI_BASE`, `CLASSE_GESTIONE_OGGETTI_FORM`, `Modulo1`, `Modulo2`, `Modulo3`, `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL`, `UTIL_Nro10_N01_Recupero_Nome_Pagina_Corrente`, `UTIL_Nro10_N02_Recupero_DATI_CONTROLLI_FORM_CORRENTE`, `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE`, `UTIL_Nro12_N01_TROVA_LE_ROUTINE`, `UTIL_Nro20_N01_BLOCCO_ITERAZIONE`, `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM`, `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB`, `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB`, `UTIL_Nro60_N02_MENU_GESTITI`, `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM`, `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM`, `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function`, `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function`, `UTIL_Nro70_N01_LE_ROUTINE_PUBBLICHE`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro01_FORM`, `UTIL_Nro99_N03_GLOBAL_Nro01_VARIABILI`, `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM`, `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM`, `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI`, `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE` |
| `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb` | MACRO | `cerca_FORM`, `CERCA_FORM_MODELLO_Frm12_S01_TUTTI_SERVIZI`, `cerca_Query_1`, `cerca_TABELLA` |
| `QUAT\QUAT_ARCHIVI.mdb` | MODULI | `Modulo1` |
| `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | MODULI | `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL`, `UTIL_Nro20_N01_BLOCCO_ITERAZIONE`, `UTIL_Nro42_N01_ITERAZIONE_OGETTI_FORM_DEL_DB` |
| `QUAT\QUAT_Basi_1e2e3.MDB` | MODULI | `AAGESTFrm02_S01_OGGETTI_BASE`, `Modulo1`, `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE`, `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM`, `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB`, `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB`, `UTIL_Nro60_n02_MENU_GESTITI`, `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM`, `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM`, `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function`, `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function`, `UTIL_Nro70_N02_LE_FUNZIONI_PUBBLICHE`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro02_FORM`, `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM`, `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM`, `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI`, `UTIL01_n35_COSTRUISCI_QUERY_SELECT_ATTI_PER_SOGGETTO` |
| `QUAT\QUAT_LE_BASI.mdb` | MODULI | `AAGESTFrm02_S01_OGGETTI_BASE`, `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE`, `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM`, `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB`, `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB`, `UTIL_Nro60_n02_MENU_GESTITI`, `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM`, `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM`, `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function`, `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function`, `UTIL_Nro70_N02_LE_FUNZIONI_PUBBLICHE`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro02_FORM`, `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM`, `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM`, `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI`, `UTIL01_n35_COSTRUISCI_QUERY_SELECT_ATTI_PER_SOGGETTO` |
| `SCHED\SCHED.mdb` | MODULI | `Macro cerca_Qry convertita`, `Macro_Convertita`, `Md_01_DEFINIZIONE_CAMPI`, `Md_01_MODELLI_CAMPI`, `Md_02_MODELLI_SQL`, `Md_03_MODELLI_FUNCTION`, `Md_INVIA_TASTI`, `Md_Pbl_01_OpenDatabase_DAO_DB_NON_FUNZIONA`, `Md_PblFc_22_CANCELLA_SEZ1_CND`, `Md_PblFc_30_CONTROLLO_OGGETTI_DB`, `Modulo1`, `Modulo2`, `SEZX_Mdl_n100_001_Costanti_Globali_TUTTI_PROGETTI`, `SEZX_Mdl_n100_003_Le_Funzioni_Pubbliche` |
| `SCHED\SCHED.mdb` | MACRO | `cerca_FORM`, `cerca_Qry`, `cerca_TABELLA` |
| `SCHED\SCHED_CARICA_DATI.mdb` | TABELLE | `LTT_DF_PARAMETRI` |
| `SCHED\SCHED_CARICA_DATI.mdb` | FORM | `UTILIT_FrmN02_M01_CERCA_OGGETTI`, `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE` |
| `SCHED\SCHED_CARICA_DATI.mdb` | MODULI | `Classe1`, `Macro_N001_Convertita`, `Macro_N002_ cerca_Qry convertita`, `Md_01_DEFINIZIONE_CAMPI`, `Md_01_MODELLI_CAMPI`, `Md_02_MODELLI_SQL`, `Md_03_MODELLI_FUNCTION`, `Md_INVIA_TASTI`, `Md_Pbl_01_OpenDatabase_DAO_DB_NON_FUNZIONA`, `Md_PblFc_22_CANCELLA_SEZ1_CND`, `Md_PblFc_30_CONTROLLO_OGGETTI_DB`, `Modulo1`, `Modulo11`, `Modulo12`, `Modulo2`, `Modulo3`, `Modulo4`, `SEZX_Mdl_n100_001_Costanti_Globali_TUTTI_PROGETTI`, `SEZX_Mdl_n100_003_Le_Funzioni_Pubbliche`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro01_FORM`, `UTIL_Nro99_N03_VARIABILI_GLOBALI_CARTELLA_ESATTORIALE`, `UTIL01_N01_RECUPERO_STRINGA_SQL`, `UTIL02_N01_RICERCA_OGGETTO`, `UTIL03_N01_CREA_TABELLA_COLLEGATA`, `UTIL10_N01_Recupero_Nome_Pagina_Corrente`, `UTILITA_Mdl_n001_003_ITERAZIONE_CAMPI_RECORD` |
| `SCHED\SCHED_CARICA_DATI.mdb` | MACRO | `cerca_FORM`, `cerca_Qry_1`, `cerca_Qry_1_trova_LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI`, `cerca_Qry_Creata_in_lavorazione`, `Cerca_Qry_ESTRAZIONE_CORRENTE`, `cerca_Qry_LTT_VS01_DATA_ESTRAZIONE_per_AMBO_Par1Form_union`, `cerca_Qry_SORTE_AMBO_con_SCHEDINA_10_NUMERI_2ParForm`, `cerca_TABELLA`, `Macro1` |
| `TERN\TERN_ARCHIVI.mdb` | MODULI | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |
| `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | MODULI | `Modulo1_AGGIORNA_CODICE_SCHEDINA`, `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |
| `TERN\TERN_LE_BASI.mdb` | MODULI | `Modulo1_nuovo_calcolo` |
| `TMP\TMP.mdb` | TABELLE | `PARAMETRI_TB01_BASI_1-2-3-4-5` |
| `UTILTT\UTILTT.mdb` | TABELLE | `GEST_ATTIVITA`, `GEST_MENU`, `GEST_MENU_COMANDI`, `GEST_OGGETTI`, `GEST_OGGETTI_2`, `GEST_PARAM`, `GEST_PARAM_OGGETTI`, `GEST_PARAMETRI_LOTTO`, `GEST_Tb01_N01_PARAM_OGGETTI`, `GEST_UTIL_ATTIVITA`, `GESTtb10_CERCA_OGGETTI`, `UTIL_Tb02_ATTIVITA`, `UTIL_Tb10_PARAM_LOTTO` |
| `UTILTT\UTILTT.mdb` | FORM | `MSsys_Frm999_MSys01_OGGETTI_DB`, `MSsys_Frm999_MSys02_ELENCO_OGGETTI_DB_S01`, `UTIL_UTILITA_TUTTI_PROGETTI_sistemare???`, `UTILIT_FrmN02_M01_CERCA_OGGETTI`, `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE`, `UTILIT_FrmN20_M01_RICERCA_DATA_INIZIO_E_DATA_FINE` |
| `UTILTT\UTILTT.mdb` | MODULI | `Md_01_DEFINIZIONE_CAMPI`, `Md_01_MODELLI_CAMPI`, `Md_02_MODELLI_SQL`, `Md_03_MODELLI_FUNCTION`, `Md_INVIA_TASTI`, `Md_Pbl_01_OpenDatabase_DAO_DB_NON_FUNZIONA`, `Modulo1`, `Modulo2`, `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL`, `UTIL_Nro03_N01_CREA_TABELLA_COLLEGATA`, `UTIL_Nro04_N01_ESPORTA_OGGETTI`, `UTIL_Nro10_N01_Recupero_Nome_Pagina_Corrente`, `UTIL_Nro20_N01_BLOCCO_ITERAZIONE`, `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB`, `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB`, `UTIL_Nro50_N01_Apri_Db_Access`, `UTIL_Nro50_N02_CERCA_FILE_NELLA_DIRECTORY`, `UTIL_Nro60_n02_MENU_GESTITI`, `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI`, `UTIL_Nro99_N02_GLOBAL_Nro02_FORM`, `UTIL_Nro99_N03_VARIABILI_GLOBALI_CARTELLA_ESATTORIALE`, `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM`, `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM`, `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE` |

## AMB\AMB_ARCHIVI.mdb
Ambi: archivio. 4,4 MB, modificato il 27/12/2026 20:06.

### TABELLE (3)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `a` | 4.005 | lotto |
| 2 | `TbAMB____________________AMBI___________________________________` | 0 | separatore |
| 3 | `TbAMB_ARCHIVIO` | 4.005 | lotto |

### LINK (19)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 2 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 3 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 4 | `DF________________________Definizioni Tabelle` | `DATI\DATI.mdb` | `DF________________________Definizioni Tabelle` | separatore |
| 5 | `DF_CALEND` | `DATI\DATI.mdb` | `DF_CALEND` | definizione |
| 6 | `DF_CODICE` | `DATI\DATI.mdb` | `DF_CODICE` | definizione |
| 7 | `DF_ESTRAZ` | `DATI\DATI.mdb` | `DF_ESTRAZ` | definizione |
| 8 | `DF_GIOCATE` | `DATI\DATI.mdb` | `DF_GIOCATE` | definizione |
| 9 | `DF_GRUPP_SCH` | `DATI\DATI.mdb` | `DF_GRUPP_SCH` | definizione |
| 10 | `DF_PARAMETRI` | `DATI\DATI.mdb` | `DF_PARAMETRI` | definizione |
| 11 | `DF_PREMI` | `DATI\DATI.mdb` | `DF_PREMI` | definizione |
| 12 | `DF_RUOTE` | `DATI\DATI.mdb` | `DF_RUOTE` | definizione |
| 13 | `DF_TABELLONE_DI_GIOCO` | `DATI\DATI.mdb` | `DF_TABELLONE_DI_GIOCO` | definizione |
| 14 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 15 | `TbDATI_MENU` | `DATI\DATI.mdb` | `TbDATI_MENU` | lotto |
| 16 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 17 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 18 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 19 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (16)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbArchivi_VS01_N01_ID_AMB_Tra_Ambi_e_Archivi_Non_Estratti` |  | lotto |
| 2 | `AmbArchivi_VS01_N01_TbAMB_ARCHIVIO` |  | lotto |
| 3 | `AmbArchivi_VS0_______________Select` |  | separatore |
| 4 | `AmbArchivi_VS20______________RicercaAmbiEstratti` |  | separatore |
| 5 | `AmbArchivi_VS20_N02_Ricerca_AMBO_ESTRATTO_2Pr` |  | lotto |
| 6 | `AmbArchivi_VS20_N03_NumeroEstrazioni_Ricerca_AMBO` |  | lotto |
| 7 | `AmbArchivi_VS20_N04_RuoteNonEstratte_Ricerca_AMBO` |  | lotto |
| 8 | `AmbArchivi_VS30______________RicercaAmbiRn` |  | separatore |
| 9 | `AmbArchivi_VS30_N01_AMBI_ESTRATTI_NELLA_RUOTA_RN` |  | lotto |
| 10 | `AmbArchivi_Vup01_N01_RESETTA_ESTRAZIONI` |  | lotto |
| 11 | `AmbArchivi_VUp0______________Update` |  | separatore |
| 12 | `AmbVUN02_N03_ESTRAZIONE_AMBI_corrente` |  | lotto |
| 13 | `DATIVs70____________Ruote` |  | separatore |
| 14 | `DATIVs70_N01_Definizione_RUOTE` |  | lotto |
| 15 | `Query1` |  | lotto |
| 16 | `Query2_controllo_estrazione-ID_AMB` |  | lotto |

### MODULI (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbArchivi_Mdl01_N01_COSTRUISCI_ID_AMB` |  | lotto |

## AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb
Ambi: non estratti. 8,5 MB, modificato il 27/12/2026 21:24.

### TABELLE (5)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `GEST_____________________GESTIONI_______________________________` | 0 | separatore |
| 2 | `TbAMB_ARCHIVIO_________________Ambi_ArchiviNonEstratti__________` | 1 | separatore |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | 4.005 | lotto |
| 4 | `TbAMB_CODIC____________________Codici_Ambi______________________` | 1 | separatore |
| 5 | `TbAMB_DATA_RICOSTRUZIONE` | 1 | lotto |

### LINK (18)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 2 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 3 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 4 | `TbAMB_CODICI_PIU_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_PIU_ESTRATTI` | lotto |
| 5 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 6 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 7 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 8 | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 9 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 10 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 11 | `GEST_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI_TMP` | temporaneo |
| 12 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 13 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 14 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 15 | `UTIL_Tb00_______________________UTILITA________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 16 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 17 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 18 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (36)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AMB_V0__________________Viste_Ambo______________________________` |  | separatore |
| 2 | `Amb_Vd0_________________________Delete` |  | separatore |
| 3 | `Amb_Vs01_n01_TbAMB_ARCHIVIO` |  | lotto |
| 4 | `Amb_Vs0_________________________Select` |  | separatore |
| 5 | `Amb_Vs10_n01_Controllo_CodNonESTRATTI=ARCHIVIO_NON_ESTRATTI_tmp` |  | temporaneo |
| 6 | `Amb_Vs10_n02_Controllo_CodNonESTRATTI=ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 7 | `AmbArchNonEstr_Vd01_N01_CANCELLA_CODICI_AMBO_NON_ESTRATTI` |  | lotto |
| 8 | `AmbArchNonEstr_Vd0_______________Delete` |  | separatore |
| 9 | `AmbArchNonEstr_VD30_N01_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 10 | `AmbArchNonEstr_Vs01________________AMBI_ArchiviNonEstratti` |  | separatore |
| 11 | `AmbArchNonEstr_Vs01_N00_TbAMB_ARCHIVIO_NON_ESTRATTI_CampiTabella` |  | lotto |
| 12 | `AmbArchNonEstr_Vup01________________Reset` |  | separatore |
| 13 | `AmbArchNonEstr_Vup01_N01_RESET_campi_AMBO_ARCHIVI_NON_ESTRATTI` |  | lotto |
| 14 | `AmbArchNonEstr_Vup10_N01_TROVA_Combinazione_AmbiNonEstratti` |  | lotto |
| 15 | `AmbArchNonEstVs100_N01_Controllo_CodiciAmb=Archivio_Ambi_NonEstr` |  | lotto |
| 16 | `AmbIstruzV00________________AMBO_Istruzioni_Inizio___________` |  | separatore |
| 17 | `AmbIstruzVs25_N01_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 18 | `AmbIstruzVs25_N02_CANCELLA_TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 19 | `AmbIstruzVs25_N02_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 20 | `AmbIstruzVs25_N03_Accoda_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 21 | `AmbIstruzVs25_N04_AGGIORNA_NroEstratti+RuoteEstratte_in_tmp` |  | temporaneo |
| 22 | `AmbIstruzVs25_N05_AGGIORNA_DATI_in_archivio` |  | lotto |
| 23 | `AmbIstruzVx9________________AMBO_Istruzione_fine__________` |  | separatore |
| 24 | `AmbVS04_N01_ESTRAZIONE_ARCHIVIO_AMBI` |  | lotto |
| 25 | `AmbVS20_N01_ELENCO_AMBI_NON_ESTRATTI` |  | lotto |
| 26 | `AmbVS20_N05_AMBI_NON_ESTRATTI_Nro>8` |  | lotto |
| 27 | `AmbVUp00__________________Update_______________________` |  | separatore |
| 28 | `AmbVup20_N01_RESET_CAMPI_in_archivio_TbAMB_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 29 | `AmbVup30_N01_FLAG_DA_NON_ESTR=False` |  | lotto |
| 30 | `Data____________________________________________________` |  | separatore |
| 31 | `Data_N01` |  | lotto |
| 32 | `Query1` |  | lotto |
| 33 | `Query2_Controllo_ID_AMB_Tra_Ambi_e_Archivi_Non_Estratti` |  | lotto |
| 34 | `Query___________________________________________________` |  | separatore |
| 35 | `Utilit_____________VISTE________________________________________` |  | separatore |
| 36 | `UtilitVUP01_N01_AGGIORNA_PARAM_LOTTO_TMP` |  | temporaneo |

### FORM (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AMB_Frm00__________________AMBI_________________________________` |  | separatore |

### MODULI (56)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbArchNonEstr_Mdl00_______________AMBI_NonEstr_________________` |  | separatore |
| 2 | `AmbArchNonEstr_Mdl01_N01_COSTRUISCI_ID_AMB` |  | lotto |
| 3 | `AmbMdl20_N01_AGGIORNA_DATI_IN_ARCHIVIO_AMBI_NON_ESTRATTI` |  | lotto |
| 4 | `GestLTT_Nro0__________________Moduli_Gestione_LOTTO_____________` |  | separatore |
| 5 | `GestLTT_Nro10_n02_COSTRUISCI_CODICI_AMBO_CON_PARAMETRI` |  | lotto |
| 6 | `GestLTT_Nro10_n03_COSTRUISCI_TUTTI_I_CODICI_AMBO` |  | lotto |
| 7 | `GestLTT_Nro10_n03_COSTRUISCI_TUTTI_I_CODICI_AMBO_NON_ESTRATTI` |  | lotto |
| 8 | `GestLTT_Nro10_n04_COSTRUISCI_TUTTI_I_CODICI_TERNO` |  | lotto |
| 9 | `GestLTT_Nro10_n05_COSTRUISCI_TUTTI_I_CODICI_TERNO_NON_ESTRATTI` |  | lotto |
| 10 | `GestLTT_Nro10_n06_COSTRUISCI_TUTTI_I_CODICI_QUADERNE` |  | lotto |
| 11 | `GestLTT_Nro11_n01_COSTRUISCI_AMBO` |  | lotto |
| 12 | `GestLTT_Nro11_n02_COSTRUISCI_AMBO_NON_ESTRATTI` |  | lotto |
| 13 | `GestLTT_Nro11_N03_COSTRUISCI_CODICI_TERNO` |  | lotto |
| 14 | `GestLTT_Nro11_n04_COSTRUISCI_CODICI_TERNO_ NON_ESTRATTI` |  | lotto |
| 15 | `GestLTT_Nro11_n05_COSTRUISCI_CODICI_QUATERNE` |  | lotto |
| 16 | `GestLTT_Nro12_n01_LOTTO_Chiama_LeRoutine` |  | lotto |
| 17 | `GestLTT_Nro20_n01_CONTA_NRO_ESTRAZIONI` |  | lotto |
| 18 | `GestLTT_Nro20_n01_Ricostruzione_codici_TERNO` |  | lotto |
| 19 | `GestLTT_Nro30_n01_CALCOLA_NRO_RUOTE_ESTRATTE` |  | lotto |
| 20 | `GestLTT_Nro40_n01_AGGIORNA_DATA_DI_ESTRAZIONE` |  | lotto |
| 21 | `GestLTT_Nro41_N01_AGGIORNAMENTO_ARCHIVI` |  | lotto |
| 22 | `GestLTT_Nro60_n01_RECUPERO_PARAMETRI` |  | lotto |
| 23 | `GestLTT_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | lotto |
| 24 | `GestLTT_Nrox101_N01_Classe_ESTRATTI` |  | lotto |
| 25 | `LTT_Tern_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_TERNI_NON_ESTRATTI` |  | lotto |
| 26 | `Modulo1` |  | servizio |
| 27 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 28 | `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL` |  | servizio |
| 29 | `UTIL_Nro02_N02_AGGIORNA_RECORD_TMP` |  | temporaneo |
| 30 | `UTIL_Nro10_N01_Recupero_Nome_Pagina_Corrente` |  | servizio |
| 31 | `UTIL_Nro10_N02_Recupero_DATI_CONTROLLI_FORM_CORRENTE` |  | servizio |
| 32 | `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE` |  | servizio |
| 33 | `UTIL_Nro12_N01_TROVA_LE_ROUTINE` |  | servizio |
| 34 | `UTIL_Nro20_N01_BLOCCO_ITERAZIONE` |  | servizio |
| 35 | `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM` |  | servizio |
| 36 | `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB` |  | servizio |
| 37 | `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB` |  | servizio |
| 38 | `UTIL_Nro60_N02_MENU_GESTITI` |  | servizio |
| 39 | `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM` |  | servizio |
| 40 | `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM` |  | servizio |
| 41 | `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function` |  | servizio |
| 42 | `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function` |  | servizio |
| 43 | `UTIL_Nro60_N07_RECUPERO_PARAMETRI_da_TMP_Function` |  | temporaneo |
| 44 | `UTIL_Nro70_N01_LE_ROUTINE_PUBBLICHE` |  | servizio |
| 45 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 46 | `UTIL_Nro99_N02_GLOBAL_Nro01_FORM` |  | servizio |
| 47 | `UTIL_Nro99_N03_GLOBAL_Nro01_VARIABILI` |  | servizio |
| 48 | `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM` |  | servizio |
| 49 | `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM` |  | servizio |
| 50 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |
| 51 | `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE` |  | servizio |
| 52 | `UTILMdl00___________________Moduli_UTILITA_____________________` |  | separatore |
| 53 | `UTILMdl01_N01_ESPORTA_OGGETTI_GESTIONI` |  | servizio |
| 54 | `UTILMdl60_N01_MENU_GESTITI` |  | servizio |
| 55 | `UTILMdl61_N01_Recupero_Nome_Pagina_Corrente` |  | servizio |
| 56 | `UTILMdl70_N01_GLOBAL_COLORI` |  | servizio |

### MACRO (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbMcr01_N01_AGGIORNA_DATI_IN_ARCHIVIO` |  | lotto |
| 2 | `RESETTA_AMBI_NON_ESTRATTI` |  | lotto |

## AMB\AMB_CODICI.mdb
Ambi: codici per estrazione e ruota (id_amb). 85,5 MB, modificato il 27/12/2026 20:18.

### TABELLE (5)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbAMB_CODICI` | 777.260 | lotto |
| 2 | `TbAMB_CODICI_NON_ESTRATTI` | 155.430 | lotto |
| 3 | `TbAMB_CODICI_PIU_ESTRATTI` | 7.682 | lotto |
| 4 | `TbAMB_CODICI_SALV` | 0 | lotto |
| 5 | `TbAMB_CODICI_TUTTI` | 0 | lotto |

### LINK (2)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |

### QUERY (10)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbArchivi_Vup01_N01_RESETTA_ESTRAZIONI` |  | lotto |
| 2 | `AmbArchivi_VUp0______________Update` |  | separatore |
| 3 | `AmbCodici_Vd01_n01_CANCELLA_Codici_Ambo` |  | lotto |
| 4 | `AmbCodici_Vd01_n02_CANCELLA_Codici_Ambo_non_Estratti` |  | lotto |
| 5 | `AmbCodici_VD0________________Delete` |  | separatore |
| 6 | `AmbCodici_VS01_N01_CODICI_AMBO` |  | lotto |
| 7 | `AmbCodici_VS02_N01_CODICI_AMBO_NON_ESTRATTI` |  | lotto |
| 8 | `AmbCodici_VS03_N01_CODICI_AMBO_PIU_ESTRATTI` |  | lotto |
| 9 | `AmbCodici_VS0________________Select` |  | separatore |
| 10 | `AmbVs100_N01_Controllo_CodiciAmb=Archivio_Ambi` |  | lotto |

### FORM (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AMB_Frm01_S01_CODICI_AMBI_ESTRATTI` |  | lotto |
| 2 | `AMB_Frm01_S02_CODICI` |  | lotto |
| 3 | `AMB_Frm25_S02_CODICI_AMBI_NON_ESTRATTI` |  | lotto |

### MACRO (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbArchivi_Mcr01_N01_RESETTA_TUTTO_ARCHIVIO_AMBI` |  | lotto |

## AMB\AMB_FLAG.mdb
Ambi: scelte e giocate. 0,3 MB, modificato il 27/12/2026 20:18.

### TABELLE (4)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbAMB_FLAG_GIOC` | 21 | lotto |
| 2 | `TbAMB_FLAG_GIOC_DATE` | 51 | lotto |
| 3 | `TbAMB_FLAG_SCEL` | 0 | lotto |
| 4 | `TbAMB_OLE` | 1 | lotto |

## CINQ\CINQ.mdb
Cinquine: archivio. 531,1 MB, modificato il 27/12/2026 20:22.

### TABELLE (3)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbCINQ____________________CINQUINE______________________________` | 0 | separatore |
| 2 | `TbCINQ_ARCHIVIO` | 19.909.268 | lotto |
| 3 | `TbCINQ_TMP` | 0 | temporaneo |

### LINK (1)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `GEST_PARAMETRI_LOTTO` | `UTILTT\UTILTT.mdb` | `GEST_PARAMETRI_LOTTO` | servizio |

### QUERY (18)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `BASI_LOTTO` |  | lotto |
| 2 | `CINQ______________________CINQUINE______________________________` |  | separatore |
| 3 | `CINQ_ACCODA_NW_CINQ_VUP01` |  | lotto |
| 4 | `CINQ_CANCELLA_TbCINQ_TMP` |  | temporaneo |
| 5 | `CINQ_ELENCO_NW_CINQ_da_accodare_VS01` |  | lotto |
| 6 | `CINQ_TbCINQ_TMP` |  | temporaneo |
| 7 | `CinqVs01_N01_ELENCO_CINQUINE` |  | lotto |
| 8 | `conteggio` |  | lotto |
| 9 | `QUAD_ACCODA_NW_QUAD_VUP01` |  | lotto |
| 10 | `QUAD_ELENCO_NW_QUAD_da_accodare_VS01` |  | lotto |
| 11 | `QUAD_TbQUAD_ARCHIVIO` |  | lotto |
| 12 | `Query1` |  | lotto |
| 13 | `Query2` |  | lotto |
| 14 | `Query3` |  | lotto |
| 15 | `Query4` |  | lotto |
| 16 | `Query5` |  | lotto |
| 17 | `Utilit_____________VISTE________________________________________` |  | separatore |
| 18 | `UtilitVUP05_N01_AGGIORNA_PARAMETRI_da_PARM_TMP_in_PARAM_ARCHIVIO` |  | temporaneo |

### FORM (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `CINQ_Frm01_M01_CREA_CINQUINE` |  | lotto |
| 2 | `CINQ_Frm01_S01_ELENCO_CINQUINE_CREATE` |  | lotto |
| 3 | `CINQ_Frm01_S02_CONTROLLO_CINQUINE_INTEGRALI` |  | lotto |

### MODULI (7)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `CINQ_Nr01_CREA_CINQUINE_ITERANDO_QUADERNE` |  | lotto |
| 2 | `CINQ_Nr01_VARIABILI_GLOBALI` |  | lotto |
| 3 | `CINQ_Nr02_CALCOLO_CINQUINA` |  | lotto |
| 4 | `CINQ_Nr0______________CALCOLI_CINQ___________________________` |  | separatore |
| 5 | `Modulo1` |  | servizio |
| 6 | `Modulo2` |  | servizio |
| 7 | `QUAD_N01_ITERA_BASE_QUADERNE` |  | lotto |

## CINQ\CINQ_LE_BASI.mdb
Cinquine: basi. 24,3 MB, modificato il 27/12/2026 20:18.

### TABELLE (5)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `BASI_CINQUINE_DEL_2011` | 275 | lotto |
| 2 | `CINQ___________________CINQUINE_LE_BASI_________________________` | 1 | separatore |
| 3 | `CINQ_Tb20_ARCHIVIO_BASI_1e2` | 3.258 | lotto |
| 4 | `CINQ_Tb20_ARCHIVIO_BASI_1e2e3` | 113.564 | lotto |
| 5 | `CINQ_Tb30_BASI_1-2-3-4_Cinquine_Estratte` | 71.196 | lotto |

### LINK (35)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 4 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 5 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 6 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 7 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 8 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 9 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | lotto |
| 10 | `TbQUAT_CODICI_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_CODICI_NON_ESTRATTI` | lotto |
| 11 | `TbTERN____________________TERNI________________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 12 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 13 | `Tabella1_giocati_oggi` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `Tabella1_giocati_oggi` | lotto |
| 14 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 15 | `TbTERN_DATA_RICOSTRUZIONE` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_DATA_RICOSTRUZIONE` | lotto |
| 16 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 17 | `PARAMETRI_______________Parametri_TMP___________________________` | `TMP\TMP.mdb` | `PARAMETRI_______________Parametri_TMP___________________________` | separatore |
| 18 | `PARAMETRI_TB01_BASI_1-2-3-4-5` | `TMP\TMP.mdb` | `PARAMETRI_TB01_BASI_1-2-3-4-5` | servizio |
| 19 | `QUAT_Tb21_PARAMETRI_BASI_1e2_TMP` | `TMP\TMP.mdb` | `QUAT_Tb21_PARAMETRI_BASI_1e2_TMP` | temporaneo |
| 20 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 21 | `GEST____________________PARAMETRI______________________________` | `UTILTT\UTILTT.mdb` | `GEST____________________PARAMETRI______________________________` | separatore |
| 22 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 23 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 24 | `GEST_MENU_COMANDI` | `UTILTT\UTILTT.mdb` | `GEST_MENU_COMANDI` | servizio |
| 25 | `GEST_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI` | servizio |
| 26 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 27 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 28 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 29 | `GEST_UTIL_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_UTIL_ATTIVITA` | servizio |
| 30 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 31 | `UTIL_Tb00_______________________UTILITA_________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 32 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 33 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 34 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |
| 35 | `UTILITb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |

### QUERY (73)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `CINQ_Es00_________________Esempi_Cinquine_______________________` |  | separatore |
| 2 | `CINQ_Es01_Up01_Aggiorna_Nro_Estratti_Annuale` |  | lotto |
| 3 | `CINQ_LE_BASI_V00______________CINQUINE_Viste____________________` |  | separatore |
| 4 | `CINQ_LE_BASI_VDel0___________Delete` |  | separatore |
| 5 | `CINQ_LE_BASI_VDel30_N01_Cancella_Tb30_BASI_1-2-3-4_Cinquine_Estr` |  | lotto |
| 6 | `CINQ_LE_BASI_VIns0___________Insert` |  | separatore |
| 7 | `CINQ_LE_BASI_VIns30_N01_Accoda_Basi_Cinquine_1-2-3-4_Estratte` |  | lotto |
| 8 | `CINQ_LE_BASI_VS00_N01_LE_BASI_1-2-3_DELLE_CINQUINE` |  | lotto |
| 9 | `CINQ_LE_BASI_VS01_N01_BASI_1-2-3_CINQUINE_1Pr` |  | lotto |
| 10 | `CINQ_LE_BASI_VS01_N01_BASI_1-2-3_CINQUINE_Conta_basi` |  | lotto |
| 11 | `CINQ_LE_BASI_VS01_N01_BASI_1-2-3_CINQUINE_Individua_basi>2` |  | lotto |
| 12 | `CINQ_LE_BASI_VS01_N05_BASI_1-2-3_CINQUINE_Controllo_1Pr` |  | lotto |
| 13 | `CINQ_LE_BASI_VS01_N06_BASI_1-2-3_CINQUINE_Controllo_tutti` |  | lotto |
| 14 | `CINQ_LE_BASI_VS02_N01_Calcoli_TOTALI_ANNI` |  | lotto |
| 15 | `CINQ_LE_BASI_VS02_n01_PARAMETRI_TMP_Visualizza_Aggiornamento` |  | temporaneo |
| 16 | `CINQ_LE_BASI_VS03_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 17 | `CINQ_LE_BASI_VS03_N02_Estrazione_Corrente_Basi_Cinquine` |  | lotto |
| 18 | `CINQ_LE_BASI_VS05_N01_Estrazione_BASI_CINQUINE_=0` |  | lotto |
| 19 | `CINQ_LE_BASI_VS0____________Select` |  | separatore |
| 20 | `CINQ_LE_BASI_VS10_N01_BASI_1-2-3_tutte_le_basi_Cinquine` |  | lotto |
| 21 | `CINQ_LE_BASI_VS10_N02_BASI_1-2-3_le_basi_Cinquine_NonEstratte` |  | lotto |
| 22 | `CINQ_LE_BASI_VUp01_N01_Reset_Basi_1-2-3` |  | lotto |
| 23 | `CINQ_LE_BASI_Vup02_n01_PARAMETRI_TMP` |  | temporaneo |
| 24 | `CINQ_LE_BASI_VUp02_N02_Aggiorna_TOTALI_ANNI` |  | lotto |
| 25 | `CINQ_LE_BASI_VUp0____________Update` |  | separatore |
| 26 | `CINQ_LE_BASI_VUp10_N01_Reset_FlagEstr` |  | lotto |
| 27 | `CINQ_LE_BASI_VUp30_N01_Aggior_Base_1-2-3-4_Estratte_dal_1939` |  | lotto |
| 28 | `CINQ_VS01_N01_BASI_1-2-3_CINQUINE` |  | lotto |
| 29 | `CINQ_VS01_N01_BASI_1-2-3_CINQUINE_Conta_basi` |  | lotto |
| 30 | `CINQ_VS01_N01_BASI_1-2-3_CINQUINE_Individua_basi>2` |  | lotto |
| 31 | `CINQLeBasi_VS20_N01_______Select` |  | separatore |
| 32 | `CINQLeBasi_VS20_N01_Le_Basi_1e2_Cinquine` |  | lotto |
| 33 | `CINQLeBasi_VS20_N01_Le_Basi_1e2_Cinquine_Correnti` |  | lotto |
| 34 | `CINQLeBasi_VS20_N02_Gruppo_Basi_1e2_Cinquine` |  | lotto |
| 35 | `CINQLeBasi_VS20_N03_Le_Basi_Ambo_1e2_NonEstratte` |  | lotto |
| 36 | `CINQLeBasi_VS20_N03_Le_Basi_Ambo_1e2_NonEstratte_Anno_Corrente` |  | lotto |
| 37 | `GESTIONE________________GESTIONE_OGGETTI________________________` |  | separatore |
| 38 | `GESTIONE_Vs50001_N01_OGGETTI_GESTIONE_CINQUINE_BASI_1-2-3` |  | lotto |
| 39 | `GestVS01_N01_PARAMETRI_Gruppo_CODICE_OGGETTO` |  | lotto |
| 40 | `GestVS01_N02_PARAMETRI_Gruppo_TIPO_OGGETTO` |  | lotto |
| 41 | `GestVS01_N03_PARAMETRI_Gruppo_CODATTIVITA` |  | lotto |
| 42 | `GestVS01_N04_PARAMETRI_Gruppo_PROPRIETA` |  | lotto |
| 43 | `GestVS01_N05_PARAMETRI_Gruppo_EVENTO` |  | lotto |
| 44 | `GestVS01_N06_PARAMETRI_Gruppo_ATTIVITAEVENTO` |  | lotto |
| 45 | `GestVS01_N07_PARAMETRI_Gruppo_METODO` |  | lotto |
| 46 | `GestVS01_N08_PARAMETRI_Gruppo_NOMEOGGETTO` |  | lotto |
| 47 | `PARAMETRI_Vd01_______________CancellaParametriTB01` |  | separatore |
| 48 | `PARAMETRI_Vd09_N01_CacellaDati_In_TB01_BASI_1-2-3-4-5` |  | servizio |
| 49 | `QUAT_________________________VISTE______________________________` |  | separatore |
| 50 | `QUAT_ESTRAI_Vs00_________________ESTRAZIONE_QUATERNE____________` |  | separatore |
| 51 | `QuatArchivi_VS01_N01_TbQUAT_ARCHIVIO` |  | lotto |
| 52 | `QuatArchivi_VS0_________________Select` |  | separatore |
| 53 | `QuatVs01_N01_ESTRAZIONE_DI_TUTTE_LE_QUADERNE` |  | lotto |
| 54 | `QuatVUN03_N01_ESTRAZIONE_DI_TUTTE_LE_QUADERNE` |  | lotto |
| 55 | `Query1` |  | lotto |
| 56 | `Query10` |  | lotto |
| 57 | `Query11` |  | lotto |
| 58 | `Query2` |  | lotto |
| 59 | `Query3` |  | lotto |
| 60 | `Query4` |  | lotto |
| 61 | `Query4_____basi_cinquine_2011_gia_estratte` |  | lotto |
| 62 | `Query5` |  | lotto |
| 63 | `Query5_Estrai_anni` |  | lotto |
| 64 | `Query6` |  | lotto |
| 65 | `Query7` |  | lotto |
| 66 | `Query8` |  | lotto |
| 67 | `Query8_BasiTerno_1e2e3_ESTRATTE` |  | lotto |
| 68 | `Query9` |  | lotto |
| 69 | `Query9_bASI_tERNO_1E2E3_MAI_ESTRATTE_DAL_1939` |  | lotto |
| 70 | `Query___________________________________________________________` |  | separatore |
| 71 | `XXCINQ_VS01_N01_BASI_1-2-3_CINQUINE_Individua_basi_Cam` |  | lotto |
| 72 | `xxx8_N01_bASE_1E2E3_ESTRATTE` |  | lotto |
| 73 | `xxx_n10_n01_Gruppo_Terni_base_Cinquine_Etratti` |  | lotto |

### FORM (14)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `CINQLeBasi_Frm00_________Cinq_Le_Basi___________________________` |  | separatore |
| 2 | `CINQLeBasi_Frm01_M01_Modello_a_Schede_S01_N01` |  | lotto |
| 3 | `CINQLeBasi_Frm01_S01_le_basi_Cinquine1e2e3_NonEstratte_dal1939` |  | lotto |
| 4 | `CINQLeBasi_Frm01_S02_le_basi_Cinquine1e2e3_ESTRATTE_dal1939` |  | lotto |
| 5 | `CINQLeBasi_Frm01_S02_TbQUAT_ARCHIVIO` |  | lotto |
| 6 | `CINQLeBasi_Frm02_________LeBasiCinquine` |  | separatore |
| 7 | `CINQLeBasi_Frm02_S01_ElencoBASI_1-2-3_DELLE_CINQUINE` |  | lotto |
| 8 | `CINQLeBasi_Frm20_________CinquineNonEstratte` |  | separatore |
| 9 | `CINQLeBasi_Frm20_S01_LeBasi_Cinquine1e2_NonEstratte_AnnoCorrente` |  | lotto |
| 10 | `CINQLeBasi_Frm30_________AnnoLavorato` |  | separatore |
| 11 | `CINQLeBasi_Frm30_M01_ANNO_LAVORATO` |  | lotto |
| 12 | `CINQLeBasi_Frm30_S01_VisualizzaAnnoLavorato` |  | lotto |
| 13 | `MSG*/======================================================/*Frm` |  | separatore |
| 14 | `MSG_Frm01_MESSAGGIO_BASI_CINQUINE` |  | lotto |

### MODULI (29)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AAGESTFrm02_S01_OGGETTI_BASE` |  | servizio |
| 2 | `CINQ_________________Moduli_Quaterne____________________________` |  | separatore |
| 3 | `CINQ_Mdl10_N01_CALCOLA_NUMERO_BASI_1-2-3_CINQUINE_Per_Anno` |  | lotto |
| 4 | `CINQ_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1EST_2ESTR_3ESTR` |  | lotto |
| 5 | `CINQ_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1EST_2ESTR_3ESTR_prova_nw` |  | lotto |
| 6 | `DAOQueryDef_n01_Query_di_CREAZIONE_di_un_Recordset` |  | lotto |
| 7 | `DAOQueryDef_n02_Query_di_AGGIORNAMENTO_con_parametri` |  | lotto |
| 8 | `Modulo1` |  | servizio |
| 9 | `Modulo3_ADO` |  | servizio |
| 10 | `UTIL01_n35_COSTRUISCI_QUERY_SELECT_ATTI_PER_SOGGETTO` |  | servizio |
| 11 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 12 | `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE` |  | servizio |
| 13 | `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM` |  | servizio |
| 14 | `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB` |  | servizio |
| 15 | `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB` |  | servizio |
| 16 | `UTIL_Nro60_n02_MENU_GESTITI` |  | servizio |
| 17 | `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM` |  | servizio |
| 18 | `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM` |  | servizio |
| 19 | `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function` |  | servizio |
| 20 | `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function` |  | servizio |
| 21 | `UTIL_Nro60_N07_RECUPERO_PARAMETRI_da_TMP_Function` |  | temporaneo |
| 22 | `UTIL_Nro61_N01_SALVATAGGIO_PARAMETRO_CODICE_OGGETTO` |  | servizio |
| 23 | `UTIL_Nro62_N01_QUERY_PARAMETRICA` |  | servizio |
| 24 | `UTIL_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | servizio |
| 25 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 26 | `UTIL_Nro99_N02_GLOBAL_Nro02_FORM` |  | servizio |
| 27 | `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM` |  | servizio |
| 28 | `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM` |  | servizio |
| 29 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |

### MACRO (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `CINQ_Mcrx01_N01_CALCOLA_BASI_1-2-3_CINQUINE_PER_ANNO` |  | lotto |
| 2 | `CINQ_Mcrx02_N01_CALCOLA_BASI_1-2-3_CINQUINE_Estrazione_corrente` |  | lotto |
| 3 | `CINQ_Mcrx30_N01_Aggiorno_i_Dati_nella_Tabella_TbQUAT_ARCHIVIO` |  | lotto |

## DATI\DATI.mdb
Estrazioni dal 1939 e definizioni. 21,0 MB, modificato il 27/12/2026 20:32.

### TABELLE (17)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `DF________________________Definizioni Tabelle` | 0 | separatore |
| 2 | `DF_CALEND` | 0 | definizione |
| 3 | `DF_CODICE` | 0 | definizione |
| 4 | `DF_ESTRAZ` | 0 | definizione |
| 5 | `DF_GIOCATE` | 14 | definizione |
| 6 | `DF_GRUPP_SCH` | 0 | definizione |
| 7 | `DF_PARAMETRI` | 0 | definizione |
| 8 | `DF_PREMI` | 9 | definizione |
| 9 | `DF_QUOTE_GIOCATE` | 1 | definizione |
| 10 | `DF_RUOTE` | 13 | definizione |
| 11 | `DF_TABELLONE_DI_GIOCO` | 13 | definizione |
| 12 | `TbDAT0___________________ARCHIVI________________________________` | 0 | separatore |
| 13 | `TbDATI` | 77.726 | lotto |
| 14 | `TbDATI_MENU` | 6 | lotto |
| 15 | `TbDATI_ORDINATI` | 77.726 | lotto |
| 16 | `TbDATI_ORDINATI_TMP` | 0 | temporaneo |
| 17 | `TbDATI_TMP` | 11 | temporaneo |

### LINK (29)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 4 | `TbAMB_CODICI1` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 5 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 6 | `TbAMB_CODICI_SALV` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_SALV` | lotto |
| 7 | `TbAMB_CODICI_TUTTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_TUTTI` | lotto |
| 8 | `TbAMB_FLAG_GIOC` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_GIOC` | lotto |
| 9 | `TbAMB_FLAG_GIOC_DATE` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_GIOC_DATE` | lotto |
| 10 | `TbAMB_FLAG_SCEL` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_SCEL` | lotto |
| 11 | `TbAMB_OLE` | `AMB\AMB_FLAG.mdb` | `TbAMB_OLE` | lotto |
| 12 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 13 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 14 | `GEST____________________PARAMETRI______________________________` | `UTILTT\UTILTT.mdb` | `GEST____________________PARAMETRI______________________________` | separatore |
| 15 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 16 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 17 | `GEST_MENU_COMANDI` | `UTILTT\UTILTT.mdb` | `GEST_MENU_COMANDI` | servizio |
| 18 | `GEST_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI` | servizio |
| 19 | `GEST_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI_TMP` | temporaneo |
| 20 | `GEST_PARAM` | `UTILTT\UTILTT.mdb` | `GEST_PARAM` | servizio |
| 21 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 22 | `GEST_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI` | servizio |
| 23 | `GEST_PARAMETRI_LOTTO` | `UTILTT\UTILTT.mdb` | `GEST_PARAMETRI_LOTTO` | servizio |
| 24 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 25 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 26 | `UTIL_Tb00_______________________UTILITA_________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 27 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 28 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 29 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (77)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AGGIORNA_N01_campo_ID_ARCH_tabella_DATI` |  | lotto |
| 2 | `CINQ_V00_____________CINQUINE_BASI______________________________` |  | separatore |
| 3 | `CINQ_VS01_N01_BASI_1-2-3_CINQUINE` |  | lotto |
| 4 | `CINQ_VS01_N01_BASI_1-2-3_CINQUINE_Conta_basi` |  | lotto |
| 5 | `CINQ_VS01_N01_BASI_1-2-3_CINQUINE_Individua_basi>2` |  | lotto |
| 6 | `CINQ_VS10_N01_Basi_1e2e3_CINQUINE_2009` |  | lotto |
| 7 | `CINQ_VS10_N01_Basi_1e2e3_CINQUINE_2009_conta_nro` |  | lotto |
| 8 | `CINQ_VS10_N02_Basi_1e2e3_CINQUINE_2010` |  | lotto |
| 9 | `CINQ_VS10_N03_confronto_BasiCinq2010=Basi_Tutte` |  | lotto |
| 10 | `DATI________________Viste_AMBI__________________________________` |  | separatore |
| 11 | `Dati_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 12 | `Dati_ESTRAI_Vs01_N02_Estrazione_DATI_ORDINATI` |  | lotto |
| 13 | `Dati_ESTRAI_Vs15_N01_Conteggio_1BASE_Estratte_MESE_Corrente` |  | lotto |
| 14 | `Dati_ESTRAI_Vs15_N02_Conteggio_1e2BASE_Estratte_MESE_Corrente` |  | lotto |
| 15 | `Dati_ESTRAI_Vs15_N03_Conteggio_1e2e3_BASE_Estratte_ANNO_Corrente` |  | lotto |
| 16 | `Dati_ESTRAI_Vs15_N04_Base_123_ESTRATTA_ANNO_CORRENTE` |  | lotto |
| 17 | `Dati_ESTRAI_Vs15_N05_Base_123_ESTRATTA_NON_ANNO_CORRENTE` |  | lotto |
| 18 | `Dati_ESTRAI_Vs15_N06_Base_123_BaseNonEstrattaAnnoCorrente` |  | lotto |
| 19 | `Dati_Vs02_N01_ELENCO_NWRC_DATI` |  | lotto |
| 20 | `Dati_Vs02_N02_ELENCO_NWRC_DATI_ORDINATI` |  | lotto |
| 21 | `Dati_Vs10_N01_ELENCO_DATI_ORDINATI_ESTRATTI` |  | lotto |
| 22 | `Dati_Vs10_N02_DATI_ORDINATI_ESTRATTI_ANNO_CORRENTE` |  | lotto |
| 23 | `Dati_Vs10_N03_Conteggio_>20_1ESTR` |  | lotto |
| 24 | `Dati_Vs10_N03_Conteggio_>20_2ESTR` |  | lotto |
| 25 | `Dati_Vs10_N03_Conteggio_>20_3ESTR` |  | lotto |
| 26 | `Dati_Vs10_N03_Conteggio_>20_4ESTR` |  | lotto |
| 27 | `Dati_Vs10_N04_Conteggio_>20_1ESTR=2ESTR=3ESTR=4ESTR` |  | lotto |
| 28 | `Dati_Vs10_N05_Transc_Magg_Estratti_Basi_1-2-3-4_Anno_Corrente` |  | lotto |
| 29 | `Dati_Vs11_N01_Conteggio_Tutto_>500_1ESTR` |  | lotto |
| 30 | `Dati_Vs11_N01_Conteggio_Tutto_>500_2ESTR` |  | lotto |
| 31 | `Dati_Vs11_N01_Conteggio_Tutto_>500_3ESTR` |  | lotto |
| 32 | `Dati_Vs11_N01_Conteggio_Tutto_>500_4ESTR` |  | lotto |
| 33 | `DATI_VS50_N01_Base_123_Cinquine` |  | lotto |
| 34 | `DATI_VS50_N02_Base_123_Cinquine_Non_estratte` |  | lotto |
| 35 | `DATI_VS50_N04_Base_123_Cinquine_2011` |  | lotto |
| 36 | `DatiVD03_N01_CANCELLA_DATI_ORDINATI_TMP` |  | temporaneo |
| 37 | `DatiVD03_N02_CANCELLA_TbDATI_TMP` |  | temporaneo |
| 38 | `DATIVD0_____________Cancella` |  | separatore |
| 39 | `DatiVI01_N01_ACCODA_NWRC_in_TbDATI` |  | lotto |
| 40 | `DatiVI01_N02_ACCODA_NWRC_in_TbDATI_ORDINATI` |  | lotto |
| 41 | `DATIVI0_____________Accoda` |  | separatore |
| 42 | `DatiVs02_N01_ELENCO_NWRC_DATI` |  | lotto |
| 43 | `DatiVS05_N01_ARCHIVIO_DATI_TMP` |  | temporaneo |
| 44 | `DatiVS05_N02_ORDINA_DATI_TMP` |  | temporaneo |
| 45 | `DATIVs0____________Select` |  | separatore |
| 46 | `DatiVS30_N01_DF_CODICE` |  | lotto |
| 47 | `DatiVS30_N02_DF_GIOCATE` |  | lotto |
| 48 | `DatiVS30_N03_DF_TIPO_RUOTA` |  | lotto |
| 49 | `DatiVS40_N01_DF_PREMI_AMBO` |  | lotto |
| 50 | `DatiVS40_N02_DF_PREMI_TERNO` |  | lotto |
| 51 | `DatiVS40_N03_DF_PREMI_QUADERNA` |  | lotto |
| 52 | `DatiVS40_N04_DF_PREMI_CINQUINA` |  | lotto |
| 53 | `DATIVs70____________Ruote` |  | separatore |
| 54 | `DATIVs70_N01_Definizione_RUOTE` |  | lotto |
| 55 | `DatiVUp03_N02_ACCODA_TUTTI_I_DATI_IN_TMP` |  | temporaneo |
| 56 | `DatiVUp04_N01_AGGIORNA_DATA_ESTRAZIONE_in_dati_ordinati_tmp` |  | temporaneo |
| 57 | `DATIVup0_________Accoda` |  | separatore |
| 58 | `ESTRAZ______________________________________________(Estrazioni)` |  | separatore |
| 59 | `ESTRAZ_N01_AnnoEstrazioni_QrySel` |  | lotto |
| 60 | `ESTRAZ_N02_AnnoEstrazioni_TotaliPerMesi_QrySel` |  | lotto |
| 61 | `GEST_______________VISTE________________________________________` |  | separatore |
| 62 | `GESTVs02_n01_DATE_ESTRAZIONI` |  | lotto |
| 63 | `LTT_VI01_IMPORTA_FILE_TXT_in_LTT_ARCHIVIO_DATI_NW` |  | lotto |
| 64 | `LTT_VI02_inserisci_nw_FILE_TXT_in_LTT_ARCHIVIO_DATI_TMP_nw` |  | temporaneo |
| 65 | `LTT_VI03_inserisci_nw_estrazioni_Ordinati_in_LTT_ORDINA_DATI_nW` |  | lotto |
| 66 | `LTT_VS01_dati_txt` |  | lotto |
| 67 | `LTT_VS01_ESTRAZIONE_nw_da_accodare` |  | lotto |
| 68 | `LTT_VS01_ESTRAZIONE_nw_da_accodare_nw` |  | lotto |
| 69 | `LTT_VS01_RUOTE_transcodifica_codici` |  | lotto |
| 70 | `Query1` |  | lotto |
| 71 | `Query2` |  | lotto |
| 72 | `Query3` |  | lotto |
| 73 | `Query3_DATI_DA_CONTROLLARE` |  | lotto |
| 74 | `TernArchivi_VS0______________Select` |  | separatore |
| 75 | `TernArchivi_VS10_N01_TERN_ARCHIVIO` |  | lotto |
| 76 | `X1AGGIORNA_CODICI_ARCHIVIO_IN_DATI_ORDINATI` |  | lotto |
| 77 | `x2_ACCODA_DA_BASE_A_DATI_TMP` |  | temporaneo |

### FORM (21)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `DATI_Frm00___________________DATI_______________________________` |  | separatore |
| 2 | `DATI_Frm00_M01_MENU` |  | lotto |
| 3 | `DATI_Frm01_M01_NUOVI_DATI` |  | lotto |
| 4 | `DATI_Frm01_S01_ELENCO_NWRC_DATI` |  | lotto |
| 5 | `DATI_Frm01_S02_ELENCO_NWRC_DATI_DA_ORDINARE` |  | lotto |
| 6 | `DATI_Frm20_M01_BASI_CINQUINE_CORRENTI` |  | lotto |
| 7 | `DATI_Frm20_S01_ELENCO_Base1_Mese_Corrente` |  | lotto |
| 8 | `DATI_Frm20_S02_ELENCO_Base1e2_Mese_Corrente` |  | lotto |
| 9 | `DATI_Frm20_S03_ELENCO_Base1e2e3_Anno_Corrente` |  | lotto |
| 10 | `DATI_Frm30_M01_DF_PREMI` |  | lotto |
| 11 | `DATI_Frm30_S01_DF_PREMI_AMBO` |  | lotto |
| 12 | `DATI_Frm30_S02_DF_PREMI_TERNO` |  | lotto |
| 13 | `DATI_Frm30_S03_DF_PREMI_QUADERNA` |  | lotto |
| 14 | `DATI_Frm30_S04_DF_PREMI_CINQUINA` |  | lotto |
| 15 | `DATI_Frm40_M01_TABELLONE_GIOCATE` |  | lotto |
| 16 | `DATI_Frm40_S01_TAB_1` |  | lotto |
| 17 | `DATI_Frm40_S01_TAB_2` |  | lotto |
| 18 | `LTT_Frm01_N001_____________LTT__________________________________` |  | separatore |
| 19 | `XDATI_Frm01_N001_ORDINA_DATI` |  | lotto |
| 20 | `XDATI_Frm02_N002_LISTA_NUOVI_ESTRATTI_S01_Nw` |  | lotto |
| 21 | `XDATI_Frm03_N003_LISTA_NUOVI_estratti_ORDINATI_S02_nw` |  | lotto |

### REPORT (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Dati_ReportN01_M01_Estratti_>20_Anno_Corrente` |  | lotto |
| 2 | `Dati_ReportN01_M02_Estratti_>500_Tutto` |  | lotto |

### MODULI (7)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `ACCODA_NWRC_ESTRAZIONI_ArchMcr01 N01` |  | lotto |
| 2 | `DATI_Nro02_ORDINA_ESTRATTI` |  | lotto |
| 3 | `DATI_Nro0__________________Moduli_Gestione_LOTTO_____________` |  | separatore |
| 4 | `GLOBAL_COLORI` |  | servizio |
| 5 | `Modulo2` |  | servizio |
| 6 | `Modulo_Nr0________________Moduli________________________________` |  | separatore |
| 7 | `ORDINA_ESTRATTI` |  | lotto |

### MACRO (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `cerca_FORM` |  | servizio |
| 2 | `cerca_Qry` |  | servizio |
| 3 | `cerca_TABELLA` |  | servizio |

## GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb
Gestore principale: maschere, menu, controlli. 13,9 MB, modificato il 27/12/2026 21:54.

### TABELLE (14)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `GEST_____________________GESTIONI_______________________________` | 0 | separatore |
| 2 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | 0 | separatore |
| 3 | `HELP_TbVOCI` | 80 | servizio |
| 4 | `LTT_Tb01_WEB` | 1 | servizio |
| 5 | `OGGETTI*====================================================*Tab` | 0 | separatore |
| 6 | `OGGETTI_DF01_CODICI_PROGETTO` | 4 | servizio |
| 7 | `OGGETTI_Tb01_TUTTI` | 34 | servizio |
| 8 | `UFF_TbAIUTO` | 12 | lotto |
| 9 | `UFF_TbCONCORSI` | 7.441 | lotto |
| 10 | `UFF_TbDIFFERENZE` | 0 | lotto |
| 11 | `UFF_TbNUOVE` | 0 | lotto |
| 12 | `UFF_TbPARAM` | 1 | lotto |
| 13 | `UFF_TbRIEPILOGO` | 88 | lotto |
| 14 | `UFF_TbTMP` | 12.287 | temporaneo |

### LINK (62)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 4 | `TbAMB_DATA_RICOSTRUZIONE` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_DATA_RICOSTRUZIONE` | lotto |
| 5 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 6 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 7 | `TbAMB_CODICI_SALV` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_SALV` | lotto |
| 8 | `TbAMB_CODICI_TUTTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_TUTTI` | lotto |
| 9 | `TbAMB_FLAG_GIOC` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_GIOC` | lotto |
| 10 | `TbAMB_FLAG_GIOC_DATE` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_GIOC_DATE` | lotto |
| 11 | `TbAMB_FLAG_SCEL` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_SCEL` | lotto |
| 12 | `DF________________________Definizioni Tabelle` | `DATI\DATI.mdb` | `DF________________________Definizioni Tabelle` | separatore |
| 13 | `DF_CALEND` | `DATI\DATI.mdb` | `DF_CALEND` | definizione |
| 14 | `DF_CODICE` | `DATI\DATI.mdb` | `DF_CODICE` | definizione |
| 15 | `DF_ESTRAZ` | `DATI\DATI.mdb` | `DF_ESTRAZ` | definizione |
| 16 | `DF_GIOCATE` | `DATI\DATI.mdb` | `DF_GIOCATE` | definizione |
| 17 | `DF_GRUPP_SCH` | `DATI\DATI.mdb` | `DF_GRUPP_SCH` | definizione |
| 18 | `DF_PARAMETRI` | `DATI\DATI.mdb` | `DF_PARAMETRI` | definizione |
| 19 | `DF_PREMI` | `DATI\DATI.mdb` | `DF_PREMI` | definizione |
| 20 | `DF_RUOTE` | `DATI\DATI.mdb` | `DF_RUOTE` | definizione |
| 21 | `DF_TABELLONE_DI_GIOCO` | `DATI\DATI.mdb` | `DF_TABELLONE_DI_GIOCO` | definizione |
| 22 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 23 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 24 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 25 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 26 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 27 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 28 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 29 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | lotto |
| 30 | `TbQUAT_CODICI_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_CODICI_NON_ESTRATTI` | lotto |
| 31 | `TbQUAT_CODICI` | `QUAT\QUAT_CODICI.MDB` | `TbQUAT_CODICI` | lotto |
| 32 | `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | `QUAT\QUAT_LE_BASI.mdb` | `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | lotto |
| 33 | `TbSCHED__________________SCHEDINE_ARCHIVIO______________________` | `SCHED\SCHED.mdb` | `TbSCHED__________________SCHEDINE_ARCHIVIO______________________` | separatore |
| 34 | `TbSCHED_ARCH` | `SCHED\SCHED.mdb` | `TbSCHED_ARCH` | lotto |
| 35 | `TbSCHED_GIOC` | `SCHED\SCHED.mdb` | `TbSCHED_GIOC` | lotto |
| 36 | `TbSCHED_TMP` | `SCHED\SCHED.mdb` | `TbSCHED_TMP` | temporaneo |
| 37 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 38 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 39 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 40 | `TbTERN_ARCHIVIO_NON_ESTRATTI_CodiciBasi` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_CodiciBasi` | lotto |
| 41 | `TbTERN_DATA_RICOSTRUZIONE` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_DATA_RICOSTRUZIONE` | lotto |
| 42 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 43 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 44 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | `TERN\TERN_LE_BASI.mdb` | `TERN_Tb20_ARCHIVIO_BASI_1e2` | lotto |
| 45 | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 46 | `TbAMB_ARCHIVIO_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_TMP` | temporaneo |
| 47 | `TbQUAT_CODICI_TMP` | `TMP\TMP.mdb` | `TbQUAT_CODICI_TMP` | temporaneo |
| 48 | `TbQUAT_PARAM_TMP` | `TMP\TMP.mdb` | `TbQUAT_PARAM_TMP` | temporaneo |
| 49 | `TbQUAT_TMP` | `TMP\TMP.mdb` | `TbQUAT_TMP` | temporaneo |
| 50 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 51 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |
| 52 | `TbUFF_ARCHIVIO` | `UFF` | `UFFICIALE.csv` | lotto |
| 53 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 54 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 55 | `GEST_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI_TMP` | temporaneo |
| 56 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 57 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 58 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 59 | `UTIL_Tb00_______________________UTILITA________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 60 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 61 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 62 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (228)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AAGESTFrm10_Qry01_N01_CLASSE_OGGETTI` |  | servizio |
| 2 | `AAGESTFrm10_Qry02_N02_ELENCO_OGGETTI` |  | servizio |
| 3 | `AAGESTFrm10_Qry02_N02_ELENCO_OGGETTI_TUTTI` |  | servizio |
| 4 | `ACCODA_V0_______________VISTE___________________________________` |  | separatore |
| 5 | `Amb0_______________AMBO_VISTE_________________________________` |  | separatore |
| 6 | `Amb_Vd00_________________________________` |  | separatore |
| 7 | `Amb_VD01_N01_CANCELLA_AMBI_TMP` |  | temporaneo |
| 8 | `AmbArchNonEstr_Vd0_______________Delete` |  | separatore |
| 9 | `AmbArchNonEstr_VD30_N01_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 10 | `AmbArchNonEstr_VI01_N01_ACCODA_Codici_Ambi_nonEstr_in_Archivio` |  | lotto |
| 11 | `AmbArchNonEstVs100_N01_Controllo_CodiciAmb=Archivio_Ambi_NonEstr` |  | lotto |
| 12 | `AmbIstruzV00________________AMBO_Istruzioni_Inizio___________` |  | separatore |
| 13 | `AmbIstruzVs25_N01_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 14 | `AmbIstruzVs25_N02_CANCELLA_TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 15 | `AmbIstruzVs25_N02_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 16 | `AmbIstruzVs25_N03_Accoda_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 17 | `AmbIstruzVs25_N04_AGGIORNA_NroEstratti+RuoteEstratte_in_tmp` |  | temporaneo |
| 18 | `AmbIstruzVs25_N05_AGGIORNA_DATI_in_archivio` |  | lotto |
| 19 | `AmbIstruzVx9________________AMBO_Istruzione_fine__________` |  | separatore |
| 20 | `AmbVD02_N01_CANCELLA_CODICI_AMBI` |  | lotto |
| 21 | `AmbVD04_N01_CANCELLA_CODICI_AMBI_NON_ESTRATTI` |  | lotto |
| 22 | `AmbVD30_N01_CANCELLA_CODICI_SCELTI` |  | lotto |
| 23 | `AmbVI01_N01_ACCODA_CODICI_AMBI_Parametrica` |  | lotto |
| 24 | `AmbVI01_N01_ACCODA_TUTTI_I_CODICI_AMBI` |  | lotto |
| 25 | `AmbVI01_N02_ACCODA_CODICI_AMBI_in_Tmp` |  | temporaneo |
| 26 | `AmbVI02_N02_ACCODA_NUOVI_CODICI_AMBO` |  | lotto |
| 27 | `AmbVs01_N01_ESTRAZIONE_DI_TUTTI_GLI_AMBI` |  | lotto |
| 28 | `AmbVS01_N01_Tabella_CODICI_CONTA_NRO_ESTR` |  | lotto |
| 29 | `AmbVS02_N01_Tabella_CODICI_RAGGRUPPA_RUOTE` |  | lotto |
| 30 | `AmbVS02_N02_TbAMB_CODICI=TbAMB_TMP_CONTA_NRO_ESTRATTI_E_RUOTE` |  | temporaneo |
| 31 | `AmbVS03_N01_VISUALIZZA_PARAMETRI_AMBO` |  | lotto |
| 32 | `AmbVS04_N01_ELENCO_GRUPPO_RUOTE_AMBO_CODICI` |  | lotto |
| 33 | `AmbVS04_N01_ELENCO_GRUPPO_RUOTE_AMBO_CODICI_AMBI` |  | lotto |
| 34 | `AmbVS04_N01_ELENCO_GRUPPO_RUOTE_AMBO_CODICI_Ambi_non_estratti` |  | lotto |
| 35 | `AmbVS04_N01_ESTRAZIONE_ARCHIVIO_AMBI` |  | lotto |
| 36 | `AmbVS04_N01_VISUALIZZA_AMBI+CODICI_TMP` |  | temporaneo |
| 37 | `AmbVS04_N01_VISUALIZZA_AMBI_NON_ESTRATTI_TMP` |  | temporaneo |
| 38 | `AmbVS04_N01_VISUALIZZA_AMBI_TMP` |  | temporaneo |
| 39 | `AmbVS04_N02_CONTA_NRO_ESTR_TMP_nw_totalizza` |  | temporaneo |
| 40 | `AmbVS04_N02_RAGGRUPPA_NRO_ESTRATTI_da_codici=TMP` |  | temporaneo |
| 41 | `AmbVS04_N03_CONTA_NRO_ESTRATTI_da_codici_in_TMP` |  | temporaneo |
| 42 | `AmbVS05_N01_CONTA_NRO_RUOTE_in_AMBI_TMP` |  | temporaneo |
| 43 | `AmbVS05_N02_CONTA_NRO_RUOTE_Ambi_non_estratti_in_AMBI_TMP` |  | temporaneo |
| 44 | `AmbVS05_N02_ELENCO_AMBI_CON_PARAMETRI` |  | lotto |
| 45 | `AmbVS05_N02_RAGGRUPPA_RUOTE_in_AMB_TMP` |  | temporaneo |
| 46 | `AmbVS05_N03_RAGGRUPPA_RUOTE_in_AMBI_NON_ESTRATTI_TMP` |  | temporaneo |
| 47 | `AmbVs100_N01_Controllo_CodiciAmb=Archivio_Ambi` |  | lotto |
| 48 | `AmbVS20_N01_ELENCO_AMBI_NON_ESTRATTI` |  | lotto |
| 49 | `AmbVUN02_N01_ELENCO_AMBI_CON_PARAMETRI` |  | lotto |
| 50 | `AmbVUN03_N01_ESTRAZIONE_DI_TUTTI_GLI_AMBI` |  | lotto |
| 51 | `AmbVUP02_N03_AGGIORNA_FLAG_ESTRATTI_in_ARCHIVIO=false` |  | lotto |
| 52 | `AmbVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True` |  | lotto |
| 53 | `AmbVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True_corrente` |  | lotto |
| 54 | `AmbVUP03_N01_AGGIORNA_ESTRAZIONE_in_AMBO_ARCHIVIO_corrente` |  | lotto |
| 55 | `AmbVUP03_N01_RESET_campi_NroESTR_RuoteESTR_EstrFLAG` |  | lotto |
| 56 | `AmbVUP04_N01_RESET_campi_AMBI_NON_ESTRATTI` |  | lotto |
| 57 | `AmbVUP04_N02_RESET_campi_AMBI_TMP` |  | temporaneo |
| 58 | `CANCELLA________________________________________________________` |  | separatore |
| 59 | `CANCELLA_DATI_in_PARAMETRI_OGGETTI_TMP` |  | temporaneo |
| 60 | `CONTA___________________________________________________________` |  | separatore |
| 61 | `DATIVs0____________Select` |  | separatore |
| 62 | `DatiVS30_N03_DF_TIPO_RUOTA` |  | lotto |
| 63 | `ESEMPI_V0___________Esempi_Viste________________________________` |  | separatore |
| 64 | `ESEMPIO_Vs01` |  | lotto |
| 65 | `GEST_V00_________GESTIONE_OGGETTI_DATABASE______________________` |  | separatore |
| 66 | `GEST_VS01_N01_OGGETTI_DATABASE` |  | servizio |
| 67 | `GESTIONE________________GESTIONE_OGGETTI________________________` |  | separatore |
| 68 | `GESTIONE_Vs00001_N01_OGGETTI_FORM_GESTIONI` |  | lotto |
| 69 | `GESTIONE_Vs30000_N01_OGGETTI_LOTTO_ARCHIVI_AMBO` |  | lotto |
| 70 | `GESTIONE_Vs30000_N02_OGGETTI_LOTTO_ARCHIVI_AMBO_NON_ESTRATTI` |  | lotto |
| 71 | `GESTIONE_Vs30001_N01_OGGETTI_LOTTO_DATI` |  | lotto |
| 72 | `GESTIONE_Vs30001_N01_OGGETTI_LOTTO_DATI_COMANDO?` |  | lotto |
| 73 | `GESTIONE_Vs30002_N01_OGGETTI_LOTTO_ARCHIVI_AMBO_TERNO_QUATERNA` |  | lotto |
| 74 | `GESTIONE_Vs30500_N01_OGGETTI_LOTTO_ARCHIVI_TERNO` |  | lotto |
| 75 | `GESTIONE_Vs30501_N02_OGGETTI_LOTTO_ARCHIVI_TERNO_NON_ESTRATTI` |  | lotto |
| 76 | `GESTIONE_Vs30600_N01_OGGETTI_LOTTO_ARCHIVI_QUATERNE` |  | lotto |
| 77 | `GESTIONE_Vs30600_N02_OGGETTI_QUATERNE_le_Query` |  | lotto |
| 78 | `GESTIONE_Vs40001_N01_OGGETTI_TRIBUTI_ATTIVITA` |  | lotto |
| 79 | `GESTIONE_Vs40002_N01_OGGETTI_TRIBUTI_COMUNE` |  | lotto |
| 80 | `GESTIONE_Vs40003_N01_OGGETTI_TRIBUTI_ANAGRAFICHE` |  | lotto |
| 81 | `GESTIONE_Vs40005_N01_OGGETTI_TRIBUTI_COMUNICAZIONI` |  | lotto |
| 82 | `GestVs00______________________VISTE_____________________________` |  | separatore |
| 83 | `GestVS01_N01_PARAMETRI_Gruppo_CODICE_OGGETTO` |  | lotto |
| 84 | `GestVS01_N02_PARAMETRI_Gruppo_TIPO_OGGETTO` |  | lotto |
| 85 | `GestVS01_N03_PARAMETRI_Gruppo_CODATTIVITA` |  | lotto |
| 86 | `GestVS01_N04_PARAMETRI_Gruppo_PROPRIETA` |  | lotto |
| 87 | `GestVS01_N05_PARAMETRI_Gruppo_EVENTO` |  | lotto |
| 88 | `GestVS01_N06_PARAMETRI_Gruppo_ATTIVITAEVENTO` |  | lotto |
| 89 | `GestVS01_N07_PARAMETRI_Gruppo_METODO` |  | lotto |
| 90 | `GestVS01_N08_PARAMETRI_Gruppo_NOMEOGGETTO` |  | lotto |
| 91 | `MENU____________________________________________________________` |  | separatore |
| 92 | `MENU_CMB_02_Attivo` |  | servizio |
| 93 | `MENU_INIZIALE_della_Form` |  | servizio |
| 94 | `MENU_INIZIALE_TRIBUTI` |  | servizio |
| 95 | `MSsys_________________________OGGETTI_DB________________________` |  | separatore |
| 96 | `MSsys_VS01_MSys_ELENCO_OGGETTI_QUERY` |  | servizio |
| 97 | `MSsys_VS02_MSys_ELENCO_OGGETTI_TABELLE` |  | servizio |
| 98 | `OGGETTI_Qry01_01_TUTTI` |  | servizio |
| 99 | `PARAM_00__________________PARAMETRI_____________________________` |  | separatore |
| 100 | `PARAM_VS01________________Ente` |  | separatore |
| 101 | `PARAM_VS01_N00_Tb01_ENTE_CampiTabella` |  | servizio |
| 102 | `PARAM_VS01_N01_ENTE` |  | servizio |
| 103 | `PARAM_VS01_N03_ENTE_Corrente` |  | servizio |
| 104 | `QUAT______________________QUADERNE______________________________` |  | separatore |
| 105 | `QUAT_ESTRAI_Vs01___________________EstrazioneDataCorrene` |  | separatore |
| 106 | `QUAT_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 107 | `QUAT_ESTRAI_VS04_N01_Codici_QuaterneEstratte_Giorno_Corrente` |  | lotto |
| 108 | `QUAT_ESTRAI_VS04_N01_GruppoCodici_Giorno_Corrente` |  | lotto |
| 109 | `QUAT_LE_BASI_Vs10_N01_Base1-2_QUATERNE` |  | lotto |
| 110 | `QuatArch_VD01_N01_CANCELLA_QUADERNE_TMP` |  | temporaneo |
| 111 | `QuatArch_VD0_________________Delete` |  | separatore |
| 112 | `QuatArchivi_VS00___________________Select` |  | separatore |
| 113 | `QuatArchivi_VS01_N01_TbQUAT_ARCHIVIO` |  | lotto |
| 114 | `QuatVD02_N01_CANCELLA_CODICI_QUADERNE` |  | lotto |
| 115 | `QuatVd30_N01_CANCELLA_QUATERNE_TMP` |  | temporaneo |
| 116 | `QuatVI01_N01_ACCODA_CODICI_QUADERNE_Parametrica` |  | lotto |
| 117 | `QuatVI01_N01_ACCODA_TUTTI_I_CODICI_QUADERNE` |  | lotto |
| 118 | `QuatVI01_N02_ACCODA_CODICI_QUADERNE_in_Tmp` |  | temporaneo |
| 119 | `QuatVI01_N02_ACCODA_CODICI_QUADERNE_in_Tmp_Parametrica` |  | temporaneo |
| 120 | `QuatVI02_N02_ACCODA_NUOVI_CODICI_QUATERNE` |  | lotto |
| 121 | `QuatVs01_N01_ESTRAZIONE_DI_TUTTE_LE_QUADERNE` |  | lotto |
| 122 | `QuatVS02_N03_VISUALIZZA_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 123 | `QuatVS03_N02_VISUALIZZA_QUADERNE` |  | lotto |
| 124 | `QuatVS04_N01_ELENCO_GRUPPO_RUOTE_QUADERNE_CODICI` |  | lotto |
| 125 | `QuatVS04_N01_ELENCO_GRUPPO_RUOTE_QUATERNE_CODICI` |  | lotto |
| 126 | `QuatVS04_N01_VISUALIZZA_QUATERNE_TMP` |  | temporaneo |
| 127 | `QuatVS04_N02_CONTA_NRO_ESTR_TMP_nw_Totalizza` |  | temporaneo |
| 128 | `QuatVS04_N05_VISUALIZZA_QUADERNE_TMP` |  | temporaneo |
| 129 | `QuatVs05_N01_CONTA_NRO_RUOTE_in_QUADERNE_TMP` |  | temporaneo |
| 130 | `QuatVS05_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 131 | `QuaTVS05_N02_RAGGRUPPA_RUOTE_in_QUAD_TMP` |  | temporaneo |
| 132 | `QuatVS05_N02_RAGGRUPPA_RUOTE_IN_QUAT_TMP` |  | temporaneo |
| 133 | `QuatVs100_N01_Controllo_CodiciQuat=Archivio_Quaterne` |  | lotto |
| 134 | `QuatVUN00__________________________Union` |  | separatore |
| 135 | `QuatVUN02_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 136 | `QuatVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 137 | `QuatVUN03_N01_ESTRAZIONE_DI_TUTTE_LE_QUADERNE` |  | lotto |
| 138 | `QuatVUp00__________________________Aggiorna` |  | separatore |
| 139 | `QuatVUP02_N03_AGGIORNA_FLAG_ESTRATTI_in_ARCHIVIO=false` |  | lotto |
| 140 | `QuatVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True` |  | lotto |
| 141 | `QuatVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True_corrente` |  | lotto |
| 142 | `QuatVUP03_N01_AGGIORNA_ESTRAZIONE_in_QUADERNE_ARCHIVIO_corrente` |  | lotto |
| 143 | `QuatVUP03_N01_RESET_campi_NroESTR_RuoteESTR_EstrFLAG` |  | lotto |
| 144 | `Query0__________________________Query___________________________` |  | separatore |
| 145 | `Query1` |  | lotto |
| 146 | `Query5` |  | lotto |
| 147 | `Query6` |  | lotto |
| 148 | `Query7` |  | lotto |
| 149 | `TerArchNonEstr_V0_________________Delete` |  | separatore |
| 150 | `TerArchNonEstr_Vd29_N01_CANCELLA_TERNI_TMP` |  | temporaneo |
| 151 | `TerArchNonEstr_Vd30_N01_CANCELLA_ARCHIVIO_TERNI_NON_ESTRATTI_TMP` |  | temporaneo |
| 152 | `TerArchNonEstr_Vd30_N02_CANC_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 153 | `TERN_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 154 | `TERN_ESTRAI_VS01_N02_Codici_TerniNonEstratti_Giorno_Corrente` |  | lotto |
| 155 | `TERN_ESTRAI_VS02_N01_Codici_TerniNonEstratti_Anno_Corrente` |  | lotto |
| 156 | `TERN_ESTRAI_VS10_N02_ESTRAZIONE_Corrente` |  | lotto |
| 157 | `TERN_ESTRAI_VS10_N03_ESTRAZIONE_Anno_corrente` |  | lotto |
| 158 | `TERN_LE_BASI_V0___________VISTE_________________________________` |  | separatore |
| 159 | `TERN_LE_BASI_Vs00_________Select` |  | separatore |
| 160 | `TERN_LE_BASI_Vs02_N01_LE_BASI_TERNO_ESTRATTE_AnnoCorrente` |  | lotto |
| 161 | `TERN_LE_BASI_Vs02_N02_TERNONonESTR=BASI_1_2_AnnoCorrente=True` |  | lotto |
| 162 | `TERN_LE_BASI_Vs03_N01_LE_BASI_TERNO_non_ESTRATTE_AnnoCorrente` |  | lotto |
| 163 | `TERN_LE_BASI_Vs03_N02_TERNONonESTR=BASI_1_2_AnnoCorrente=False` |  | lotto |
| 164 | `TERN_LE_BASI_Vs10_N01_Base1-2_TERNI+TERNI_NonEstratti` |  | lotto |
| 165 | `TERN_LE_BASI_VUp10_N04_Aggiorna_Basi_Estratte` |  | lotto |
| 166 | `TERN_LE_BASI_VUp10_N04_Aggiorna_Basi_Estratte_1e2` |  | lotto |
| 167 | `TERN_LE_BASI_VUp10_N05_Aggiorna_Basi_NON_Estratte` |  | lotto |
| 168 | `Tern_VD0________________________Delete` |  | separatore |
| 169 | `Tern_VD10_N01_CANCELLA_TERNI_TMP` |  | temporaneo |
| 170 | `TernArchNon_Vs100_N01_Controllo_CodiciTernNonEstr=Archivio_Terni` |  | lotto |
| 171 | `TernArchNonEstr_VI01_N01_ACCODA_Codici_Terni_nonEstr_in_Archivio` |  | lotto |
| 172 | `TernArchNonEstr_Vs10________________TerniArchiviNonEstratti` |  | separatore |
| 173 | `TernArchNonEstr_VS10_N04_TERN_ARCHIVIO_NON_ESTRATTI_Flag` |  | lotto |
| 174 | `TernArchNonEstr_VUn00_____________Union` |  | separatore |
| 175 | `TernArchNonEstr_VUn03_N01_EstraiBasi_1-2TerniNonEstratti` |  | lotto |
| 176 | `TernV0______________________TERNI______________________________` |  | separatore |
| 177 | `TernVD02_N01_CANCELLA_CODICI_TERNI` |  | lotto |
| 178 | `TernVI01_N01_ACCODA_CODICI_TERNI_Parametrica` |  | lotto |
| 179 | `TernVI01_N01_ACCODA_I_CODICI_TERNI` |  | lotto |
| 180 | `TernVI01_N01_ACCODA_TUTTI_I_CODICI_TERNI` |  | lotto |
| 181 | `TernVI01_N01_ACCODA_TUTTI_I_CODICI_TERNI_OLD` |  | lotto |
| 182 | `TernVI01_N02_ACCODA_CODICI_TERNI_in_TMP` |  | temporaneo |
| 183 | `TernVI01_N02_ACCODA_CODICI_TERNI_in_Tmp_Parametrica` |  | temporaneo |
| 184 | `TernVI02_N02_ACCODA_NUOVI_CODICI_TERNI` |  | lotto |
| 185 | `TernVS01_N01_ESTRAZIONE_DI_TUTTI_I_TERNI` |  | lotto |
| 186 | `TernVS03_N02_VISUALIZZA_TERNI` |  | lotto |
| 187 | `TernVS03_N04_ELENCO_GRUPPO_RUOTE_TERNO_CODICI` |  | lotto |
| 188 | `TernVS03_N05_CONTA_NRO_RUOTE_dei_TERNI_in_TERNI_TMP` |  | temporaneo |
| 189 | `TernVS04_N01_ELENCO_GRUPPO_RUOTE_TERNO_CODICI_NON_ESTRATTI` |  | lotto |
| 190 | `TernVS04_N01_VISUALIZZA_TERNI_NON_ESTRATTI_TMP` |  | temporaneo |
| 191 | `TernVS04_N02_RAGGRUPPA_NRO_ESTRATTI_da_codici=TMP` |  | temporaneo |
| 192 | `TernVS04_N03_CONTA_NRO_ESTRATTI_da_codici_in_TMP` |  | temporaneo |
| 193 | `TernVS04_N04_CONTA_NRO_ESTR_TMP_nw_totalizza` |  | temporaneo |
| 194 | `TernVS04_N05_VISUALIZZA_TERNI_TMP` |  | temporaneo |
| 195 | `TernVS05_N01_CONTA_NRO_RUOTE_dei_TERNI_NON_ESTRATTI_in_TERNI_TMP` |  | temporaneo |
| 196 | `TernVS05_N01_CONTA_NRO_RUOTE_in_TERNI_TMP` |  | temporaneo |
| 197 | `TernVS05_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |
| 198 | `TernVS05_N02_ELENCO_TERNI_TUTTI` |  | lotto |
| 199 | `TernVS05_N02_RAGGRUPPA_RUOTE_in_TERNI_TMP` |  | temporaneo |
| 200 | `TernVS05_N03_CONTA_RUOTE_in_TERNI_TMP` |  | temporaneo |
| 201 | `TernVS05_N03_TERNI_FLAG_ESTR=false` |  | lotto |
| 202 | `TernVs06_N01_DATA_ESTRAZIONE_TERNI_NON_ESTRATTI` |  | lotto |
| 203 | `TernVS10_N01_ELENCO_TERNI_NON_ESTRATTI` |  | lotto |
| 204 | `TernVS10_N02_Transcodifica_AMBI_da_ARCHIVIO_TERNI_FlagEstr=False` |  | lotto |
| 205 | `TernVS20_N01_CODICI_TERNI_Estrazione_Corrente` |  | lotto |
| 206 | `TernVS20_N02_Archivio_TERNI_Nro=1_Estrazione_Corrente` |  | lotto |
| 207 | `TernVS20_N03_Archivio_TERNI_NON_ESTR_Nro=1_Estrazione_Corrente` |  | lotto |
| 208 | `TernVS20_N04_Tutti_i_Terni_con_Nro=1_Estrazione_Corrente` |  | lotto |
| 209 | `TernVS90_N01_Contr_ArchTerni_NON_ESTR=false_con_CODICI_TERNI` |  | lotto |
| 210 | `TernVS90_N01_transcodifica_DATI_ORDINATI=CODICI=ARCHIVIO_TERNI` |  | lotto |
| 211 | `TernVS90_N02_Contr_ArchTerni=false_con_CODICI_TERNI` |  | lotto |
| 212 | `TernVUN02_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |
| 213 | `TernVUN02_N03_ESTRAZIONE_TERNI_corrente` |  | lotto |
| 214 | `TernVUN03_N01_Decofica_Ambi_Da_ARCHIVIO_TERNI_FLAG_ESTR=False` |  | lotto |
| 215 | `TernVUN03_N01_ESTRAZIONE_DI_TUTTI_I_TERNI` |  | lotto |
| 216 | `TernVUP01_N01_AGGIORNA_ID_ARCH+RUOTA_in_Tmp` |  | temporaneo |
| 217 | `TernVUP02_N03_AGGIORNA_FLAG_ESTRATTI_in_ARCHIVIO=false` |  | lotto |
| 218 | `TernVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True` |  | lotto |
| 219 | `TernVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True_corrente` |  | lotto |
| 220 | `TernVUP02_N05_AGG_FLAG_RN=True_TbTERN_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 221 | `TernVUP03_N01_AGGIORNA_ESTRAZIONE_in_TERNO_ARCHIVIO_corrente` |  | lotto |
| 222 | `TernVUP03_N01_RESET_campi_ESTR_Ruote_FLAG_in_Terni_non_Estratti` |  | lotto |
| 223 | `TernVUP03_N01_RESET_campi_NroESTR_RuoteESTR_EstrFLAG` |  | lotto |
| 224 | `TernVUP03_N02_AGGIORNA_ESTRATTI_in_TbTERN_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 225 | `Utilit_____________VISTE________________________________________` |  | separatore |
| 226 | `UtilitVUP01_N01_AGGIORNA_PARAM_LOTTO_TMP` |  | temporaneo |
| 227 | `UtilitVUP05_N01_AGGIORNA_PARAMETRI_da_PARM_TMP_in_PARAM_ARCHIVIO` |  | temporaneo |
| 228 | `X0__________________________ESEMPI______________________________` |  | separatore |

### FORM (57)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AAA_ATT_Frm01_ATTIVITA_TMP` |  | temporaneo |
| 2 | `AAA_ATT_Frm02_LAVORO` |  | lotto |
| 3 | `AAA_HELP_Frm01_GENERALE` |  | servizio |
| 4 | `AAGESTFrm01_N01_GESTIONI` |  | servizio |
| 5 | `AAGESTFrm02_S01_PARAM_OGGETTI` |  | servizio |
| 6 | `AAGESTFrm03_S01_Controllo_a_Sched_01_con_6_campiTXT` |  | servizio |
| 7 | `AAGESTFrm04_S01_Controllo_a_Sched_02_Elenco` |  | servizio |
| 8 | `AMB_Frm00__________________AMBI_________________________________` |  | separatore |
| 9 | `AMB_Frm01_S01_ARCHIVIO` |  | lotto |
| 10 | `AMB_Frm01_S01_CODICI_AMBI_ESTRATTI` |  | lotto |
| 11 | `AMB_Frm01_S02_CODICI` |  | lotto |
| 12 | `AMB_Frm25_S01_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 13 | `AMB_Frm25_S02_CODICI_AMBI_NON_ESTRATTI` |  | lotto |
| 14 | `CINQ_Frm00___________________CINQUINE___________________________` |  | separatore |
| 15 | `CINQ_Frm01_N01_DATI_ORDINATI` |  | lotto |
| 16 | `GEST_Frm00_________________GESTIONE_OGGETTI_DATABASE____________` |  | separatore |
| 17 | `GEST_Frm02_M01_OGGETTI_DATABASE` |  | servizio |
| 18 | `GEST_Frm02_S01_ELENCO_OGGETTI_DATABASE` |  | servizio |
| 19 | `GESTFrm01_N01_GESTIONI` |  | lotto |
| 20 | `GESTFrm02_M01_PARAMETRI` |  | lotto |
| 21 | `GESTLOTTO_Frm00___________LOTTO_________________________________` |  | separatore |
| 22 | `GESTLOTTO_Frm01_M01_ARCHIVI_md_schede` |  | lotto |
| 23 | `GESTLOTTO_Frm02_S01_GESTIONE_AMBO_TERNI_QUATERNE_Estr=False` |  | lotto |
| 24 | `GESTLOTTO_Frm02_S02_ELENCO_ARCHIVIO_AMBI_NON_ESTRATTI` |  | lotto |
| 25 | `GESTLOTTO_Frm02_S03_ELENCO_ARCHIVIO_TERNI_E_TERNI_NON_ESTRATTI` |  | lotto |
| 26 | `GESTLOTTO_Frm02_S04_ELENCO_ARCHIVIO_QUATERNE_NON_ESTRATTE` |  | lotto |
| 27 | `GESTLOTTO_Frm03_M01_LE_BASI` |  | lotto |
| 28 | `GESTLOTTO_Frm03_S01_BASI_AMBO_ANNUALI` |  | lotto |
| 29 | `Gruppo01_S01_CONTROLLI_GESTIONI` |  | lotto |
| 30 | `Gruppo03_S01_CONTROLLI_ARCHIVIO` |  | lotto |
| 31 | `Gruppo______________________CONTROLLI___________________________` |  | separatore |
| 32 | `MOD00_Frm01________________Modelli_Form_________________________` |  | separatore |
| 33 | `MODELLO_Frm12_S01_TUTTI_SERVIZI` |  | servizio |
| 34 | `MODELLO_Frm12_S01_}--------------------------------------------@` |  | separatore |
| 35 | `QUAT_Frm00__________________QUADERNE____________________________` |  | separatore |
| 36 | `QUAT_Frm01_S01_ARCHIVIO` |  | lotto |
| 37 | `QUAT_Frm01_S02_CODICI` |  | lotto |
| 38 | `TERN_Frm00__________________TERNI_______________________________` |  | separatore |
| 39 | `TERN_Frm01_S01_ARCHIVIO` |  | lotto |
| 40 | `TERN_Frm01_S01_CODICI_TERNI` |  | lotto |
| 41 | `TERN_Frm02_S01_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 42 | `TERN_Frm02_S02_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 43 | `UFF_Frm01_S01_CONTROLLO` |  | lotto |
| 44 | `UFF_Frm01_S02_DIFFERENZE` |  | lotto |
| 45 | `UFF_Frm01_S03_NUOVE` |  | lotto |
| 46 | `UFF_Frm01_S04_AIUTO` |  | lotto |
| 47 | `UFF_Frm01_S05_RIEPILOGO` |  | lotto |
| 48 | `UFF_Frm01_S06_CONCORSI` |  | lotto |
| 49 | `UTIL_Frm_Nr00_M01_UTILITA_md_schede` |  | servizio |
| 50 | `UTIL_Frm_Nr01_M01_UTILITA_TUTTI_PROGETTI` |  | servizio |
| 51 | `UTIL_Frm_Nr0________________UTILITA_____________________________` |  | separatore |
| 52 | `UTILIT_FrmN02_M01_CERCA_OGGETTI` |  | servizio |
| 53 | `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE` |  | servizio |
| 54 | `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE_TMP` |  | temporaneo |
| 55 | `UTILMSsys______________________Oggetti_di_sistema_______________` |  | separatore |
| 56 | `UTILMSsys_Frm_Nrs99_M01_OGGETTI_DB` |  | servizio |
| 57 | `UTILMSsys_Frm_Nrx100_S01_ELENCO_OGGETTI_DB_S01` |  | servizio |

### MODULI (69)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `A00_________________________Moduli______________________________` |  | separatore |
| 2 | `A01_COPIO_OGGETTI_UTIL` |  | servizio |
| 3 | `AAGESTFrm01_N01_GESTIONI_Mdl01_ATTIVITA_GESTITE` |  | servizio |
| 4 | `AAGESTFrm02_S01_OGGETTI_BASE` |  | servizio |
| 5 | `ATT_Mdl01_ATTIVITA_TMP` |  | temporaneo |
| 6 | `CLASSE_GESTIONE_OGGETTI_FORM` |  | servizio |
| 7 | `CLASSE_{@=====================================================@}` |  | separatore |
| 8 | `GestLTT_Nro0__________________Moduli_Gestione_LOTTO_____________` |  | separatore |
| 9 | `GestLTT_Nro10_n02_COSTRUISCI_CODICI_AMBO_CON_PARAMETRI` |  | lotto |
| 10 | `GestLTT_Nro10_n03_COSTRUISCI_TUTTI_I_CODICI_AMBO` |  | lotto |
| 11 | `GestLTT_Nro10_n03_COSTRUISCI_TUTTI_I_CODICI_AMBO_NON_ESTRATTI` |  | lotto |
| 12 | `GestLTT_Nro10_n04_COSTRUISCI_TUTTI_I_CODICI_TERNO` |  | lotto |
| 13 | `GestLTT_Nro10_n05_COSTRUISCI_TUTTI_I_CODICI_TERNO_NON_ESTRATTI` |  | lotto |
| 14 | `GestLTT_Nro10_n06_COSTRUISCI_TUTTI_I_CODICI_QUADERNE` |  | lotto |
| 15 | `GestLTT_Nro11_n01_COSTRUISCI_AMBO` |  | lotto |
| 16 | `GestLTT_Nro11_n02_COSTRUISCI_AMBO_NON_ESTRATTI` |  | lotto |
| 17 | `GestLTT_Nro11_N03_COSTRUISCI_CODICI_TERNO` |  | lotto |
| 18 | `GestLTT_Nro11_n04_COSTRUISCI_CODICI_TERNO_ NON_ESTRATTI` |  | lotto |
| 19 | `GestLTT_Nro11_n05_COSTRUISCI_CODICI_QUATERNE` |  | lotto |
| 20 | `GestLTT_Nro12_n01_LOTTO_Chiama_LeRoutine` |  | lotto |
| 21 | `GestLTT_Nro20_n01_CONTA_NRO_ESTRAZIONI` |  | lotto |
| 22 | `GestLTT_Nro20_n01_Ricostruzione_codici_TERNO` |  | lotto |
| 23 | `GestLTT_Nro30_n01_CALCOLA_NRO_RUOTE_ESTRATTE` |  | lotto |
| 24 | `GestLTT_Nro40_n01_AGGIORNA_DATA_DI_ESTRAZIONE` |  | lotto |
| 25 | `GestLTT_Nro41_N01_AGGIORNAMENTO_ARCHIVI` |  | lotto |
| 26 | `GestLTT_Nro60_n01_RECUPERO_PARAMETRI` |  | lotto |
| 27 | `GestLTT_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | lotto |
| 28 | `GestLTT_Nrox101_N01_Classe_ESTRATTI` |  | lotto |
| 29 | `LTT_Amb_Nro0_______________Moduli_AMBO__________________________` |  | separatore |
| 30 | `LTT_Amb_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_AMBI_NON_ESTRATTI` |  | lotto |
| 31 | `LTT_Quad_Nro01_N02_COSTRUISCI_TUTTI_CODICI_QUADERNE` |  | lotto |
| 32 | `LTT_Quad_Nro0________________Moduli_QUADERNE____________________` |  | separatore |
| 33 | `LTT_Tern_Nro0________________Moduli_TERNI_______________________` |  | separatore |
| 34 | `LTT_Tern_Nro10_n01_CALCOLA_NRO_ESTRAZIONI_IN_ARCHIVIO` |  | lotto |
| 35 | `LTT_Tern_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_TERNI_NON_ESTRATTI` |  | lotto |
| 36 | `Modulo1` |  | servizio |
| 37 | `Modulo2` |  | servizio |
| 38 | `Modulo3` |  | servizio |
| 39 | `Modulo_Nr0________________Moduli________________________________` |  | separatore |
| 40 | `P08_UFF_TB00_Mdl_01_SCARICO` |  | lotto |
| 41 | `PAR_Mdl01_PARAMETRI_DATE` |  | lotto |
| 42 | `QUAT_LE_BASI_Mdl00__________QUAT_LE_BASI________________________` |  | separatore |
| 43 | `QUAT_LE_BASI_Mdl01_N01_AGGIORNA_ARCHIVIO_BASI-1ESTR_2ESTR_3ESTR` |  | lotto |
| 44 | `UFF_Mdl01_CONTROLLO_UFFICIALE` |  | lotto |
| 45 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 46 | `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL` |  | servizio |
| 47 | `UTIL_Nro02_N02_AGGIORNA_RECORD_TMP` |  | temporaneo |
| 48 | `UTIL_Nro10_N01_Recupero_Nome_Pagina_Corrente` |  | servizio |
| 49 | `UTIL_Nro10_N02_Recupero_DATI_CONTROLLI_FORM_CORRENTE` |  | servizio |
| 50 | `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE` |  | servizio |
| 51 | `UTIL_Nro12_N01_TROVA_LE_ROUTINE` |  | servizio |
| 52 | `UTIL_Nro20_N01_BLOCCO_ITERAZIONE` |  | servizio |
| 53 | `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM` |  | servizio |
| 54 | `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB` |  | servizio |
| 55 | `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB` |  | servizio |
| 56 | `UTIL_Nro60_N02_MENU_GESTITI` |  | servizio |
| 57 | `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM` |  | servizio |
| 58 | `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM` |  | servizio |
| 59 | `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function` |  | servizio |
| 60 | `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function` |  | servizio |
| 61 | `UTIL_Nro60_N07_RECUPERO_PARAMETRI_da_TMP_Function` |  | temporaneo |
| 62 | `UTIL_Nro70_N01_LE_ROUTINE_PUBBLICHE` |  | servizio |
| 63 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 64 | `UTIL_Nro99_N02_GLOBAL_Nro01_FORM` |  | servizio |
| 65 | `UTIL_Nro99_N03_GLOBAL_Nro01_VARIABILI` |  | servizio |
| 66 | `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM` |  | servizio |
| 67 | `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM` |  | servizio |
| 68 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |
| 69 | `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE` |  | servizio |

### MACRO (5)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `cerca_FORM` |  | servizio |
| 2 | `CERCA_FORM_MODELLO_Frm12_S01_TUTTI_SERVIZI` |  | servizio |
| 3 | `CERCA_FORM_}---------------------------------------------------@` |  | separatore |
| 4 | `cerca_Query_1` |  | servizio |
| 5 | `cerca_TABELLA` |  | servizio |

## QUAT\QUAT_ARCHIVI.mdb
Quaterne: archivio. 383,0 MB, modificato il 27/12/2026 20:21.

### TABELLE (2)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbQUAT____________________QUADERNE______________________________` | 0 | separatore |
| 2 | `TbQUAT_ARCHIVIO` | 2.555.190 | lotto |

### LINK (25)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 4 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 5 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 6 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 7 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | lotto |
| 8 | `QUAT____________________QUATENE_BASI_1-2________________________` | `QUAT\QUAT_Basi_1e2e3.MDB` | `QUAT____________________QUATENE_BASI_1-2________________________` | separatore |
| 9 | `QUAT_Tb20_ARCHIVIO_BASI_1e2` | `QUAT\QUAT_Basi_1e2e3.MDB` | `QUAT_Tb20_ARCHIVIO_BASI_1e2` | lotto |
| 10 | `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | `QUAT\QUAT_Basi_1e2e3.MDB` | `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | lotto |
| 11 | `QUAT_Tb20_CODICI` | `QUAT\QUAT_Basi_1e2e3.MDB` | `QUAT_Tb20_CODICI` | lotto |
| 12 | `TbQUAT_CODICI` | `QUAT\QUAT_CODICI.MDB` | `TbQUAT_CODICI` | lotto |
| 13 | `TbTERN____________________TERNI________________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 14 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 15 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 16 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 17 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 18 | `TbQUAT_TMP` | `TMP\TMP.mdb` | `TbQUAT_TMP` | temporaneo |
| 19 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |
| 20 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 21 | `GEST_PARAMETRI_LOTTO` | `UTILTT\UTILTT.mdb` | `GEST_PARAMETRI_LOTTO` | servizio |
| 22 | `UTIL_Tb00_______________________UTILITA________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 23 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 24 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 25 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (14)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `QUAT_ESTRAI_VS04_N01_Codici_QuaterneEstratte_Giorno_Corrente` |  | lotto |
| 2 | `QUAT_ESTRAI_VS04_N01_GruppoCodici_Giorno_Corrente` |  | lotto |
| 3 | `QuatArchivi_VD00___________________Delete` |  | separatore |
| 4 | `QuatArchivi_VS00___________________Select` |  | separatore |
| 5 | `QuatArchivi_VS01_N01_TbQUAT_ARCHIVIO` |  | lotto |
| 6 | `QuatArchivi_VS10___________________IdQuaterneECodici` |  | separatore |
| 7 | `QuatArchivi_VS10_N01_ID_QUAT_Tra_Quaterne_e_Codici` |  | lotto |
| 8 | `QuatArchivi_VUN00__________________Union` |  | separatore |
| 9 | `QuaTVS02_N03_VISUALIZZA_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 10 | `QuatVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 11 | `TernArchivi_VS0______________Select` |  | separatore |
| 12 | `TernArchivi_VS10_N01_ID_TERN_Tra_Terni_e_Archivi_Non_Estratti` |  | lotto |
| 13 | `TernArchNonEstr_VUn00_____________Union` |  | separatore |
| 14 | `TernArchNonEstr_VUn03_N01_EstraiBasi_1-2TerniNonEstratti` |  | lotto |

### FORM (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `QUAT_Frm01_S01_ARCHIVIO` |  | lotto |

### MODULI (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Modulo1` |  | servizio |
| 2 | `QuatArchivi_Mdl01_N01_COSTRUISCI_ID_QUAT` |  | lotto |

## QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb
Quaterne: non estratte. 1454,4 MB, modificato il 27/12/2026 20:25.

### TABELLE (5)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `QUATERNE_CODICE_AMBI` | 14.674.241 | lotto |
| 2 | `QUATERNE_CODICE_AMBI3` | 0 | lotto |
| 3 | `TbQUAT____________________QUADERNE______________________________` | 0 | separatore |
| 4 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | 2.555.190 | lotto |
| 5 | `TbQUAT_CODICI_NON_ESTRATTI` | 388.630 | lotto |

### LINK (32)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB_ARCHIVIO_________________Ambi_ArchiviNonEstratti__________` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_________________Ambi_ArchiviNonEstratti__________` | separatore |
| 2 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 3 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 4 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 5 | `TbDATI_MENU` | `DATI\DATI.mdb` | `TbDATI_MENU` | lotto |
| 6 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 7 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 8 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 9 | `TbQUAT____________________QUADERNE____________________________1` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 10 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 11 | `TbQUAT_CODICI` | `QUAT\QUAT_CODICI.MDB` | `TbQUAT_CODICI` | lotto |
| 12 | `TbTERN____________________TERNI________________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 13 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 14 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 15 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |
| 16 | `GEST____________________PARAMETRI______________________________` | `UTILTT\UTILTT.mdb` | `GEST____________________PARAMETRI______________________________` | separatore |
| 17 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 18 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 19 | `GEST_MENU_COMANDI` | `UTILTT\UTILTT.mdb` | `GEST_MENU_COMANDI` | servizio |
| 20 | `GEST_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI` | servizio |
| 21 | `GEST_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI_TMP` | temporaneo |
| 22 | `GEST_PARAM` | `UTILTT\UTILTT.mdb` | `GEST_PARAM` | servizio |
| 23 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 24 | `GEST_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI` | servizio |
| 25 | `GEST_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI_TMP` | temporaneo |
| 26 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 27 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 28 | `GEST_UTIL_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_UTIL_ATTIVITA` | servizio |
| 29 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 30 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 31 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 32 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (48)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbArchNonEstr_Vs01________________AMBI_ArchiviNonEstratti` |  | separatore |
| 2 | `AmbArchNonEstr_Vs01_N00_TbAMB_ARCHIVIO_NON_ESTRATTI_CampiTabella` |  | lotto |
| 3 | `AmbArchNonEstr_Vs01_N05_AmbiNonEstratti_conEstr=0` |  | lotto |
| 4 | `AmbArchNonEstr_Vs01_N06_CodiceAmbi_01` |  | lotto |
| 5 | `AmbArchNonEstr_Vs01_N07_CodiceAmbi_BASE_1-10` |  | lotto |
| 6 | `AmbArchNonEstr_Vs01_N07_CodiceAmbi_BASE_1-10_Quaterne` |  | lotto |
| 7 | `AmbArchNonEstr_Vs01_N08_CodiceAmbi_BASE_4` |  | lotto |
| 8 | `AmbArchNonEstr_Vs01_N08_CodiceAmbi_VisualizzaQuaterne` |  | lotto |
| 9 | `AmbArchNonEstr_Vs01_N12_CodiceAmbi_Base_1-2` |  | lotto |
| 10 | `QUAT______________________QUADERNE______________________________` |  | separatore |
| 11 | `QUAT_ESTRAI_Vs01___________________EstrazioneDataCorrene` |  | separatore |
| 12 | `QUAT_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 13 | `QUAT_ESTRAI_VS04_N01_Codici_QuaterneEstratte_Giorno_Corrente` |  | lotto |
| 14 | `QUAT_ESTRAI_VS04_N01_GruppoCodici_Giorno_Corrente` |  | lotto |
| 15 | `QUAT_ESTRAI_VS05_N01_Codici_QuaterneEstratte_Giorno_Corrente` |  | lotto |
| 16 | `QuatArchivi_VS01____________QuaterneArchivi` |  | separatore |
| 17 | `QuatArchivi_VS01_N01_TbQUAT_ARCHIVIO` |  | lotto |
| 18 | `QuatArchiviNonEstr_VS00____________QuaterneArchiviNonEstratti` |  | separatore |
| 19 | `QuatArchNonEstr_Vs01_TbQUAT_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 20 | `QuatArchNonEstr_Vs03_______________QuaterneAnnoCorrente` |  | separatore |
| 21 | `QuatArchNonEstr_Vs03_LeQuaterneAnnoCorrente` |  | lotto |
| 22 | `QuatArchNonEstr_Vs03_LeQuaterneAnnoCorrente_CampiIncrociati` |  | lotto |
| 23 | `QuatArchNonEstr_Vs04_______________QuaterneArchivioNonEstratti` |  | separatore |
| 24 | `QuatArchNonEstr_Vs04_QuaterneArchivioNonEstratti_EstrazCorrente` |  | lotto |
| 25 | `QuatArchNonEstr_Vs05_______________Quaterne=AmbiNonEstratti` |  | separatore |
| 26 | `QuatArchNonEstr_Vs05_N01_QuaterneConEstrazione=0` |  | lotto |
| 27 | `QuatArchNonEstr_Vs06_______________Quaterne=AmbiNonEstratti` |  | separatore |
| 28 | `QuatArchNonEstr_Vs06_N01-` |  | lotto |
| 29 | `QuatArchNonEstr_Vs10_______________QuaterneArchiviNonEstratti` |  | separatore |
| 30 | `QuatArchNonEstr_Vs10_N01_Base1-2-3_QUATERNE_NonEstratte` |  | lotto |
| 31 | `QuatArchNonEstr_Vun05_???` |  | lotto |
| 32 | `QuatArchNonEstr_Vun05_____________QuaterneDerubricateInAmbi` |  | separatore |
| 33 | `QuatArchNonEstr_Vun05_N01_QuaterneNonEstratte_DerubricateinAmbi` |  | lotto |
| 34 | `QuatArchNonEstr_Vun05_N02_codiciAmbo` |  | lotto |
| 35 | `QuatArchNonEstr_VUp10______________AggiornaLeBasi` |  | separatore |
| 36 | `QuatArchNonEstr_VUp10_N01_AggiornaTutteLeQuaterneNonEstrate` |  | lotto |
| 37 | `QuatArchNonEstr_VUp11_N01_AggiornaLeQuaterneNonEstratte=Correnti` |  | lotto |
| 38 | `QuatVs01__________________________Aggiorna` |  | separatore |
| 39 | `QuatVs02___________________________QuaterneCorrenti` |  | separatore |
| 40 | `QuatVS02_N03_VISUALIZZA_ESTRAZIONE_QUADERNE_Correnti` |  | lotto |
| 41 | `QuatVUN00__________________________Union` |  | separatore |
| 42 | `QuatVUN02_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 43 | `QuatVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 44 | `QuatVUp00__________________________Aggiorna` |  | separatore |
| 45 | `Query0__________________________Query___________________________` |  | separatore |
| 46 | `Query1` |  | lotto |
| 47 | `Query2` |  | lotto |
| 48 | `Query3` |  | lotto |

### FORM (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Maschera1` |  | lotto |

### MODULI (17)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Amb_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_AMBI_NON_ESTRATTI` |  | lotto |
| 2 | `GestLTT_Nro10_n02_COSTRUISCI_CODICI_AMBO_CON_PARAMETRI` |  | lotto |
| 3 | `GestLTT_Nro10_n03_COSTRUISCI_TUTTI_I_CODICI_AMBO` |  | lotto |
| 4 | `GestLTT_Nro10_n04_COSTRUISCI_TUTTI_I_CODICI_TERNO` |  | lotto |
| 5 | `GestLTT_Nro10_n05_COSTRUISCI_TUTTI_I_CODICI_TERNO_NON_ESTRATTI` |  | lotto |
| 6 | `GestLTT_Nro10_n06_COSTRUISCI_TUTTI_I_CODICI_QUADERNE` |  | lotto |
| 7 | `GestLTT_Nro10_n06_COSTRUISCI_TUTTI_I_CODICI_QUAT_NON_ESTRATTI` |  | lotto |
| 8 | `GestLTT_Nro20_n01_CONTA_NRO_ESTRAZIONI` |  | lotto |
| 9 | `GestLTT_Nro30_n01_CALCOLA_NRO_RUOTE_ESTRATTE` |  | lotto |
| 10 | `GestLTT_Nro40_n01_AGGIORNA_DATA_DI_ESTRAZIONE` |  | lotto |
| 11 | `GestLTT_Nro41_N01_AGGIORNAMENTO_ARCHIVI` |  | lotto |
| 12 | `GestLTT_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | lotto |
| 13 | `Quad_Nro01_N02_COSTRUISCI_TUTTI_CODICI_QUADERNE` |  | lotto |
| 14 | `Tern_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_TERNI_NON_ESTRATTI` |  | lotto |
| 15 | `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL` |  | servizio |
| 16 | `UTIL_Nro20_N01_BLOCCO_ITERAZIONE` |  | servizio |
| 17 | `UTIL_Nro42_N01_ITERAZIONE_OGETTI_FORM_DEL_DB` |  | servizio |

### MACRO (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `QuatArchNonEstr_Mcr11_N01_AggiornaQuanterneNonEstratte=Correnti` |  | lotto |

## QUAT\QUAT_Basi_1e2e3.MDB
Quaterne: basi 1, 2 e 3 (di appoggio). 20,5 MB, modificato il 27/12/2026 20:15.

### TABELLE (4)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `QUAT____________________QUATENE_BASI_1-2________________________` | 1 | separatore |
| 2 | `QUAT_Tb20_ARCHIVIO_BASI_1e2` | 3.258 | lotto |
| 3 | `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | 113.564 | lotto |
| 4 | `QUAT_Tb20_CODICI` | 0 | lotto |

### LINK (32)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 4 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 5 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 6 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 7 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 8 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | lotto |
| 9 | `TbQUAT_CODICI_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_CODICI_NON_ESTRATTI` | lotto |
| 10 | `TbTERN____________________TERNI________________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 11 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 12 | `Tabella1_giocati_oggi` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `Tabella1_giocati_oggi` | lotto |
| 13 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 14 | `TbTERN_DATA_RICOSTRUZIONE` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_DATA_RICOSTRUZIONE` | lotto |
| 15 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 16 | `QUAT_Tb21_PARAMETRI_BASI_1e2_TMP` | `TMP\TMP.mdb` | `QUAT_Tb21_PARAMETRI_BASI_1e2_TMP` | temporaneo |
| 17 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 18 | `GEST____________________PARAMETRI______________________________` | `UTILTT\UTILTT.mdb` | `GEST____________________PARAMETRI______________________________` | separatore |
| 19 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 20 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 21 | `GEST_MENU_COMANDI` | `UTILTT\UTILTT.mdb` | `GEST_MENU_COMANDI` | servizio |
| 22 | `GEST_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI` | servizio |
| 23 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 24 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 25 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 26 | `GEST_UTIL_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_UTIL_ATTIVITA` | servizio |
| 27 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 28 | `UTIL_Tb00_______________________UTILITA_________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 29 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 30 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 31 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |
| 32 | `UTILITb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |

### QUERY (64)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `GESTIONE________________GESTIONE_OGGETTI________________________` |  | separatore |
| 2 | `GESTIONE_Vs34001_N01_OGGETTI_GESTIONE_QUATERNE_BASI_1-2` |  | lotto |
| 3 | `GestVS01_N01_PARAMETRI_Gruppo_CODICE_OGGETTO` |  | lotto |
| 4 | `GestVS01_N02_PARAMETRI_Gruppo_TIPO_OGGETTO` |  | lotto |
| 5 | `GestVS01_N03_PARAMETRI_Gruppo_CODATTIVITA` |  | lotto |
| 6 | `GestVS01_N04_PARAMETRI_Gruppo_PROPRIETA` |  | lotto |
| 7 | `GestVS01_N05_PARAMETRI_Gruppo_EVENTO` |  | lotto |
| 8 | `GestVS01_N06_PARAMETRI_Gruppo_ATTIVITAEVENTO` |  | lotto |
| 9 | `GestVS01_N07_PARAMETRI_Gruppo_METODO` |  | lotto |
| 10 | `GestVS01_N08_PARAMETRI_Gruppo_NOMEOGGETTO` |  | lotto |
| 11 | `MENU____________________________________________________________` |  | separatore |
| 12 | `MENU_INIZIALE_della_Form` |  | servizio |
| 13 | `MENU_INIZIALE_QUATERNE` |  | servizio |
| 14 | `prova` |  | lotto |
| 15 | `QuadV________________________VISTE______________________________` |  | separatore |
| 16 | `QuadVS20_N01_GRUPPO_CODICI_AMBO` |  | lotto |
| 17 | `QuadVS30_N01_GRUPPO_CODICI_TERNO` |  | lotto |
| 18 | `QuadVS39_N01_QUATERNE_Archivio_Basi_1-2` |  | lotto |
| 19 | `QuadVS40_N01_QUATERNE_ESTRATTE_GESTIONE_Anno_Cor_CampiIncrociati` |  | lotto |
| 20 | `QuadVS40_N01_QUATERNE_ESTRATTE_GESTIONE_Anno_Corrente` |  | lotto |
| 21 | `QuadVS40_N01_QUATERNE_ESTRATTE_GESTIONE_Anno_Corrente_Gruppo` |  | lotto |
| 22 | `QuadVS41_N02_QUATERNE_Raggruppa_BASI_1` |  | lotto |
| 23 | `QuadVS41_N03_QUATERNE_NroEstratti_BASI_1` |  | lotto |
| 24 | `QuadVS41_N04_QUATERNE_Nro_BASI_1_non_Estratte` |  | lotto |
| 25 | `QuadVS42_N01_QUATERNE_Raggruppa_BASI_1-2` |  | lotto |
| 26 | `QuadVS42_N01_QUATERNE_Raggruppa_BASI_1-2-3` |  | lotto |
| 27 | `QuadVS42_N02_QUATERNE_Nro_BASI_1-2` |  | lotto |
| 28 | `QuadVS42_N02_QUATERNE_Nro_BASI_1-2-3` |  | lotto |
| 29 | `QuadVS42_N03_QUATERNE_Nro_BASI_1-2-3_non_Estratte` |  | lotto |
| 30 | `QuadVS43_N01_QUATERNE_Raggruppa_BASI_1-2-3` |  | lotto |
| 31 | `QuadVS43_N02_QUATERNE_NroEstratti_BASI_1-2-3` |  | lotto |
| 32 | `QuadVS43_N03_QUATERNE_NroEstratti_BASI_1-2-3_NonEstr` |  | lotto |
| 33 | `QuadVS44_N01_Transcodifica_Terni_Estratti_Basi_1-2` |  | lotto |
| 34 | `QuadVS44_N01_Transcodifica_Terni_Estratti_Basi_1-2-3` |  | lotto |
| 35 | `QuadVUN02_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 36 | `QUAT_ESTRAI_Vs00_________________ESTRAZIONE_QUATERNE____________` |  | separatore |
| 37 | `QUAT_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 38 | `QUAT_Vs00_n00______________basi_Quaterne` |  | separatore |
| 39 | `QUAT_Vs20_n01_Tb20_ARCHIVIO_BASI_1e2` |  | lotto |
| 40 | `QUAT_Vs30_n01_BASI_QUATERNE_1-2` |  | lotto |
| 41 | `QUAT_Vs30_n01_NRO_ESTRAZ_BASI_QUATERNE_dal_2000` |  | lotto |
| 42 | `QUAT_Vs30_n02_DATA_ESTRAZIONI` |  | lotto |
| 43 | `QUAT_VS31_N01_BASI_QUATERNE_1-2-3` |  | lotto |
| 44 | `QUAT_VS31_N02_NRO_ESTRAZIONI_BASI_1e2e3_QUATERNE_Correnti` |  | lotto |
| 45 | `QUAT_VUP31_N01_Reset_Basi_1_2_3_Tutti_i_campi` |  | lotto |
| 46 | `QUAT_VUP31_N02_Reset_Basi_1_2_3_anno_2010` |  | lotto |
| 47 | `Query1` |  | lotto |
| 48 | `Query10` |  | lotto |
| 49 | `Query11` |  | lotto |
| 50 | `Query12` |  | lotto |
| 51 | `Query13` |  | lotto |
| 52 | `Query14` |  | lotto |
| 53 | `Query1_Orientamento_base_1-2_quaderne` |  | lotto |
| 54 | `Query2` |  | lotto |
| 55 | `Query3` |  | lotto |
| 56 | `Query4` |  | lotto |
| 57 | `Query5` |  | lotto |
| 58 | `Query6` |  | lotto |
| 59 | `Query7` |  | lotto |
| 60 | `Query7_AGGIORNA_CON_PARAMETRO` |  | lotto |
| 61 | `Query8` |  | lotto |
| 62 | `Query9` |  | lotto |
| 63 | `TERN_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 64 | `TERN_ESTRAI_VS02_N01_Codici_TerniNonEstratti_Anno_Corrente` |  | lotto |

### FORM (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `MOD00_Frm01________________Modelli_Form_________________________` |  | separatore |
| 2 | `MOD30_Frm01_S01_ELENCO_SCH01_65txt_campi` |  | lotto |

### MODULI (25)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AAGESTFrm02_S01_OGGETTI_BASE` |  | servizio |
| 2 | `DAOQueryDef_n01_Query_di_CREAZIONE_di_un_Recordset` |  | lotto |
| 3 | `DAOQueryDef_n02_Query_di_AGGIORNAMENTO_con_parametri` |  | lotto |
| 4 | `Modulo1` |  | servizio |
| 5 | `QUAT_________________Moduli_Quaterne____________________________` |  | separatore |
| 6 | `QUAT_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1EST_2ESTR_3ESTR` |  | lotto |
| 7 | `QUAT_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1EST_2ESTR_3ESTR_prova_nw` |  | lotto |
| 8 | `UTIL01_n35_COSTRUISCI_QUERY_SELECT_ATTI_PER_SOGGETTO` |  | servizio |
| 9 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 10 | `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE` |  | servizio |
| 11 | `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM` |  | servizio |
| 12 | `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB` |  | servizio |
| 13 | `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB` |  | servizio |
| 14 | `UTIL_Nro60_n02_MENU_GESTITI` |  | servizio |
| 15 | `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM` |  | servizio |
| 16 | `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM` |  | servizio |
| 17 | `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function` |  | servizio |
| 18 | `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function` |  | servizio |
| 19 | `UTIL_Nro60_N07_RECUPERO_PARAMETRI_da_TMP_Function` |  | temporaneo |
| 20 | `UTIL_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | servizio |
| 21 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 22 | `UTIL_Nro99_N02_GLOBAL_Nro02_FORM` |  | servizio |
| 23 | `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM` |  | servizio |
| 24 | `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM` |  | servizio |
| 25 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |

## QUAT\QUAT_CODICI.MDB
Quaterne: codici (id_quat). 30,8 MB, modificato il 27/12/2026 20:15.

### TABELLE (1)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbQUAT_CODICI` | 388.630 | lotto |

### LINK (5)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 2 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | lotto |
| 3 | `TbQUAT_CODICI_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_CODICI_NON_ESTRATTI` | lotto |
| 4 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 5 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |

### QUERY (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `QuatCodici_VD02_N01_CANCELLA_CODICI_QUADERNE` |  | lotto |
| 2 | `QuatCodici_VD0_____________Delete` |  | separatore |
| 3 | `QuatVs100_N01_Controllo_CodiciQuat=Archivio_Quaterne` |  | lotto |

## QUAT\QUAT_LE_BASI.mdb
Quaterne: basi. 37,3 MB, modificato il 27/12/2026 20:15.

### TABELLE (3)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `QUAT_Tb20_ARCHIVIO_BASI_1e2` | 3.258 | lotto |
| 2 | `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | 113.564 | lotto |
| 3 | `QUAT_Tb20_CODICI` | 0 | lotto |

### LINK (48)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 4 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 5 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 6 | `DF________________________Definizioni Tabelle` | `DATI\DATI.mdb` | `DF________________________Definizioni Tabelle` | separatore |
| 7 | `DF_CALEND` | `DATI\DATI.mdb` | `DF_CALEND` | definizione |
| 8 | `DF_CODICE` | `DATI\DATI.mdb` | `DF_CODICE` | definizione |
| 9 | `DF_ESTRAZ` | `DATI\DATI.mdb` | `DF_ESTRAZ` | definizione |
| 10 | `DF_GIOCATE` | `DATI\DATI.mdb` | `DF_GIOCATE` | definizione |
| 11 | `DF_GRUPP_SCH` | `DATI\DATI.mdb` | `DF_GRUPP_SCH` | definizione |
| 12 | `DF_PARAMETRI` | `DATI\DATI.mdb` | `DF_PARAMETRI` | definizione |
| 13 | `DF_PREMI` | `DATI\DATI.mdb` | `DF_PREMI` | definizione |
| 14 | `DF_RUOTE` | `DATI\DATI.mdb` | `DF_RUOTE` | definizione |
| 15 | `DF_TABELLONE_DI_GIOCO` | `DATI\DATI.mdb` | `DF_TABELLONE_DI_GIOCO` | definizione |
| 16 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 17 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 18 | `TbDATI_MENU` | `DATI\DATI.mdb` | `TbDATI_MENU` | lotto |
| 19 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 20 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 21 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 22 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 23 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 24 | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_ARCHIVIO_NON_ESTRATTI` | lotto |
| 25 | `TbQUAT_CODICI_NON_ESTRATTI` | `QUAT\QUAT_ARCHIVI_NON_ESTRATTI.mdb` | `TbQUAT_CODICI_NON_ESTRATTI` | lotto |
| 26 | `TbQUAT_CODICI` | `QUAT\QUAT_CODICI.MDB` | `TbQUAT_CODICI` | lotto |
| 27 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 28 | `TbTERN____________________TERNI________________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 29 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 30 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 31 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 32 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 33 | `TbQUAT_CODICI_TMP` | `TMP\TMP.mdb` | `TbQUAT_CODICI_TMP` | temporaneo |
| 34 | `TbQUAT_PARAM_TMP` | `TMP\TMP.mdb` | `TbQUAT_PARAM_TMP` | temporaneo |
| 35 | `TbQUAT_TMP` | `TMP\TMP.mdb` | `TbQUAT_TMP` | temporaneo |
| 36 | `GEST____________________PARAMETRI______________________________` | `UTILTT\UTILTT.mdb` | `GEST____________________PARAMETRI______________________________` | separatore |
| 37 | `GEST_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_ATTIVITA` | servizio |
| 38 | `GEST_MENU` | `UTILTT\UTILTT.mdb` | `GEST_MENU` | servizio |
| 39 | `GEST_MENU_COMANDI` | `UTILTT\UTILTT.mdb` | `GEST_MENU_COMANDI` | servizio |
| 40 | `GEST_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI` | servizio |
| 41 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 42 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 43 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 44 | `GEST_UTIL_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_UTIL_ATTIVITA` | servizio |
| 45 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 46 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 47 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 48 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (42)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `MENU____________________________________________________________` |  | separatore |
| 2 | `MENU_INIZIALE_della_Form` |  | servizio |
| 3 | `QuadVS20_N01_GRUPPO_CODICI_AMBO` |  | lotto |
| 4 | `QuadVS30_N01_GRUPPO_CODICI_TERNO` |  | lotto |
| 5 | `QUAT_________________________VISTE______________________________` |  | separatore |
| 6 | `QUAT_ESTRAI_Vs00___________ESTRAZIONE_QUATERNE` |  | separatore |
| 7 | `QUAT_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 8 | `QUAT_ESTRAI_VS02_N01_Codici_QuaterneEstratte_Tutte` |  | lotto |
| 9 | `QUAT_ESTRAI_VS03_N01_Codici_QuaterneEstratte_Anno_Corrente` |  | lotto |
| 10 | `QUAT_ESTRAI_VS04_N01_Codici_QuaterneEstratte_Giorno_Corrente` |  | lotto |
| 11 | `QUAT_ESTRAI_VS04_N01_GruppoCodici_Giorno_Corrente` |  | lotto |
| 12 | `QUAT_ESTRAI_VS05_N01_Codici_QuaterneEstratte_dal_1939_al_2000` |  | lotto |
| 13 | `QUAT_ESTRAI_VS05_N01_VISUALIZZA_QUATERNE` |  | lotto |
| 14 | `QUAT_ESTRAI_VS10_N01_TUTTE_LE_BASI` |  | lotto |
| 15 | `QUAT_ESTRAI_VS10_N01_TUTTE_LE_BASI_TMP` |  | temporaneo |
| 16 | `QUAT_ESTRAI_VS10_N02_ESTRAZIONE_Corrente` |  | lotto |
| 17 | `QUAT_ESTRAI_VS20_N01_TOTALI_ESTRAZIONI_BASI_TERNO` |  | lotto |
| 18 | `QUAT_LE_BASI_V00_____________VISTE______________________________` |  | separatore |
| 19 | `QUAT_LE_BASI_Vs02_N01_LE_BASI_QUATERNE_ESTRATTE_AnnoCorrente` |  | lotto |
| 20 | `QUAT_LE_BASI_Vs02_N02_QUATERNE=BASI_1_2_3_AnnoCorrente=True` |  | lotto |
| 21 | `QUAT_LE_BASI_Vs03_N01_LE_BASI_QUATERNE_non_ESTRATTE_AnnoCorrente` |  | lotto |
| 22 | `QUAT_LE_BASI_Vs03_N02_QUATERNE=BASI_1_2_3_AnnoCorrente=False` |  | lotto |
| 23 | `QUAT_Vs00_n00______________basi_Quaterne` |  | separatore |
| 24 | `QUAT_Vs20_n01__Tb20_ARCHIVIO_BASI_1e2` |  | lotto |
| 25 | `QUAT_Vs30_n01_BASI_QUATERNE` |  | lotto |
| 26 | `QUAT_Vs30_n01_NRO_ESTRAZ_BASI_QUATERNE_dal_2000` |  | lotto |
| 27 | `QUAT_Vs30_n02_DATA_ESTRAZIONI` |  | lotto |
| 28 | `QUAT_Vup03_N03_aggiorna_Note_BASI_QUAT_NON_ESTRATTE` |  | lotto |
| 29 | `QUAT_VUp10_N02_ESTRAZIONE_Corrente_Aggiorno_campo_Descrizione` |  | lotto |
| 30 | `QUAT_VUp30_N01_RESETTA_campi_MESI` |  | lotto |
| 31 | `QuatVS03_N02_VISUALIZZA_QUADERNE` |  | lotto |
| 32 | `QuatVUN02_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 33 | `QuatVUN10_N01_ELENCO_NroEstratti_xAnno` |  | lotto |
| 34 | `Query1` |  | lotto |
| 35 | `Query2` |  | lotto |
| 36 | `Query21` |  | lotto |
| 37 | `Query3` |  | lotto |
| 38 | `Query3_controlla_BASI_QUAT=QUAD_ARCHIVIO` |  | lotto |
| 39 | `Query4` |  | lotto |
| 40 | `Query5_ESTRAI_VS02_N01_Codici_TerniNonEstratti_Anno_Corrente` |  | lotto |
| 41 | `TERN_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 42 | `TernVS03_N02_VISUALIZZA_TERNI` |  | lotto |

### FORM (12)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `QUAT_LE_BASI_Frm01_M00_PROGETTO_BASI_QUATERNE_GEST` |  | lotto |
| 2 | `QUAT_LE_BASI_Frm01_S01_QUATERNE_TUTTE_LE_BASI` |  | lotto |
| 3 | `QUAT_LE_BASI_Frm01_S01_QUATERNE_TUTTE_LE_BASI_TMP` |  | temporaneo |
| 4 | `QUAT_LE_BASI_Frm02_S00_MASTER_SCH01_SCH02_Le_basiCorrenti` |  | lotto |
| 5 | `QUAT_LE_BASI_Frm02_S02_TERNI_ESTRATTI_GIORNO_CORRENTE` |  | lotto |
| 6 | `QUAT_LE_BASI_Frm09_M01_GRUPPO_Quaterne` |  | lotto |
| 7 | `QUAT_LE_BASI_Frm10_M01_LE_BASI_QUATERNE_Estr` |  | lotto |
| 8 | `QUAT_LE_BASI_Frm10_S01_ElencoBasiQuaterne_Estr` |  | lotto |
| 9 | `QUAT_LE_BASI_Frm11_M01_LE_BASI_QUATERNE_NonEstr` |  | lotto |
| 10 | `QUAT_LE_BASI_Frm11_S01_ElencoBasiQuaterne_NonEstr` |  | lotto |
| 11 | `QUAT_LE_BASI_Frm_00________LE_BASI______________________________` |  | separatore |
| 12 | `TERN_LE_BASI_Frm02_S01_TERNI_ESTRATTI_ANNO_CORRENTE` |  | lotto |

### MODULI (19)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AAGESTFrm02_S01_OGGETTI_BASE` |  | servizio |
| 2 | `QUAT_LE_BASI_Mdl01_N01_AGGIORNA_ARCHIVIO_BASI-1ESTR_2ESTR_3ESTR` |  | lotto |
| 3 | `UTIL01_n35_COSTRUISCI_QUERY_SELECT_ATTI_PER_SOGGETTO` |  | servizio |
| 4 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 5 | `UTIL_Nro11_N01_TROVA_CLASSE_DI_GESTIONE` |  | servizio |
| 6 | `UTIL_Nro30_N01_GESTIONE_SCHEDE_FORM` |  | servizio |
| 7 | `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB` |  | servizio |
| 8 | `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB` |  | servizio |
| 9 | `UTIL_Nro60_n02_MENU_GESTITI` |  | servizio |
| 10 | `UTIL_Nro60_N03_IMPOSTA_PROPRIETA_DELLE_SOTTOFORM` |  | servizio |
| 11 | `UTIL_Nro60_N04_IMPOSTA_PROPRIETA_COMANDI_FORM` |  | servizio |
| 12 | `UTIL_Nro60_N05_RECUPERO_CODOGGETTO_Function` |  | servizio |
| 13 | `UTIL_Nro60_N06_RECUPERO_CODOATTIVITA_Function` |  | servizio |
| 14 | `UTIL_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | servizio |
| 15 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 16 | `UTIL_Nro99_N02_GLOBAL_Nro02_FORM` |  | servizio |
| 17 | `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM` |  | servizio |
| 18 | `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM` |  | servizio |
| 19 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |

## SCHED\SCHED.mdb
Schedine giocate. 21,6 MB, modificato il 27/12/2026 20:13.

### TABELLE (7)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `SCHED_Tb00_______________SCHEDINE_______________________________` | 0 | separatore |
| 2 | `SCHED_Tb01_SCHEDINE_GIOCATE` | 6 | lotto |
| 3 | `SCHED_Tb01_SCHEDINE_GIOCATE_TMP` | 4 | temporaneo |
| 4 | `TbSCHED__________________SCHEDINE_ARCHIVIO______________________` | 0 | separatore |
| 5 | `TbSCHED_ARCH` | 56.139 | lotto |
| 6 | `TbSCHED_GIOC` | 67 | lotto |
| 7 | `TbSCHED_TMP` | 0 | temporaneo |

### LINK (34)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI_________________________________1` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 3 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 4 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 5 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 6 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 7 | `DF________________________Definizioni Tabelle` | `DATI\DATI.mdb` | `DF________________________Definizioni Tabelle` | separatore |
| 8 | `DF_CALEND` | `DATI\DATI.mdb` | `DF_CALEND` | definizione |
| 9 | `DF_CODICE` | `DATI\DATI.mdb` | `DF_CODICE` | definizione |
| 10 | `DF_ESTRAZ` | `DATI\DATI.mdb` | `DF_ESTRAZ` | definizione |
| 11 | `DF_GIOCATE` | `DATI\DATI.mdb` | `DF_GIOCATE` | definizione |
| 12 | `DF_GRUPP_SCH` | `DATI\DATI.mdb` | `DF_GRUPP_SCH` | definizione |
| 13 | `DF_PARAMETRI` | `DATI\DATI.mdb` | `DF_PARAMETRI` | definizione |
| 14 | `DF_PREMI` | `DATI\DATI.mdb` | `DF_PREMI` | definizione |
| 15 | `DF_RUOTE` | `DATI\DATI.mdb` | `DF_RUOTE` | definizione |
| 16 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 17 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 18 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 19 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 20 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 21 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 22 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 23 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 24 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 25 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 26 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 27 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 28 | `SCHED_Tb03_SCHEDINE_RECORD_TMP` | `TMP\TMP.mdb` | `SCHED_Tb03_SCHEDINE_RECORD_TMP` | temporaneo |
| 29 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 30 | `GEST_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI` | servizio |
| 31 | `GEST_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI_TMP` | temporaneo |
| 32 | `UTIL_Tb00_______________________UTILITA________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 33 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 34 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (61)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Ambi_Non_Estr_V0____________Schedine_Da_Giocare_AmbiNonEstratti` |  | separatore |
| 2 | `Ambi_Non_Estr_Vs01_N01_Schedine_Ambi_Da_Giocare` |  | lotto |
| 3 | `Ambi_Non_Estr_Vs03_N01_Terni_Non_Estratti=Base_Ambi` |  | lotto |
| 4 | `AmbiBasi_ESTRAI_N0___________ESTRAZIONE_AMBI____________________` |  | separatore |
| 5 | `AmbiBasi_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 6 | `AmbVS02_N03_VISUALIZZA_ESTRAZIONE_AMBI_corrente` |  | lotto |
| 7 | `AmbVs0______________Select` |  | separatore |
| 8 | `AmbVUN02_______________UnionAmbi` |  | separatore |
| 9 | `AmbVUN02_N03_ESTRAZIONE_AMBI_corrente` |  | lotto |
| 10 | `AmbVUN02_N04_ESTRAZIONE_AMBI_Annocorrente` |  | lotto |
| 11 | `DATI________________Viste_AMBI__________________________________` |  | separatore |
| 12 | `Dati_ESTRAI_Vs01_N02_Estrazione_DATI_ORDINATI` |  | lotto |
| 13 | `ESTRAZIONE______________________________________________________` |  | separatore |
| 14 | `ESTRAZIONE_TUTTI_NUMERI_corrente_VUn01_N01` |  | lotto |
| 15 | `LTT_DF________________DEFINIZIONI__________________________Viste` |  | separatore |
| 16 | `LTT_DF_GIOCATE_VS01` |  | definizione |
| 17 | `QuaTVS02_N03_VISUALIZZA_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 18 | `QUATVs0___________________QUADERNE______________________________` |  | separatore |
| 19 | `QuatVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 20 | `Query1` |  | lotto |
| 21 | `Query2` |  | lotto |
| 22 | `Sched_V00______________SCHEDINE_VISTE___________________________` |  | separatore |
| 23 | `Sched_Vd0______________Delete` |  | separatore |
| 24 | `Sched_VDel03_N01_Cancella_SCHEDINE_RECORD_TMP` |  | temporaneo |
| 25 | `Sched_VIns01_N01_MODELLO_Inserisci_Nw_schedina` |  | lotto |
| 26 | `Sched_VIns02_N01_Accoda_Schedina_in_Tmp` |  | temporaneo |
| 27 | `Sched_VIns02_N01_Accoda_Schedina_in_Tmp_1Par` |  | temporaneo |
| 28 | `Sched_VIns0____________Insert` |  | separatore |
| 29 | `Sched_Vs01_N01_SCHEDINE_GIOCATE` |  | lotto |
| 30 | `Sched_Vs01_N01_SCHEDINE_GIOCATE_TMP` |  | temporaneo |
| 31 | `Sched_Vs01_N01_SCHEDINE_GIOCATE_Tutto` |  | lotto |
| 32 | `Sched_Vs01_N02_TOTALE_SCHEDINE_GIOCATE` |  | lotto |
| 33 | `Sched_Vs02_N01_SCHEDINE_GIOCATE_AMBI_giocati` |  | lotto |
| 34 | `Sched_Vs02_N02_ControlloSCHEDINE=AmbiCorrenti` |  | lotto |
| 35 | `Sched_Vs02_N02_ControlloSCHEDINE=AmbiCorrenti_old` |  | lotto |
| 36 | `Sched_Vs03_N01_SCHEDINE_GIOCATE_TERNI_giocati` |  | lotto |
| 37 | `Sched_Vs03_N02_ControlloSCHEDINE=TerniCorrenti` |  | lotto |
| 38 | `Sched_Vs0______________Select` |  | separatore |
| 39 | `Sched_Vs10_N02_TOTALE_QUOTE_GIOCATE` |  | lotto |
| 40 | `Sched_Vs20_____________EstrazioneAnnualeAmbi` |  | separatore |
| 41 | `Sched_Vs20_N01_ESTRAZIONE_ANNUALE_AMBI` |  | lotto |
| 42 | `Sched_Vs20_N02_________EstrSchedineGiocateNonEstratte` |  | separatore |
| 43 | `Sched_Vs20_N02_Schedine_Ambi_giocate_NonEstratte` |  | lotto |
| 44 | `Sched_Vs20_N02_Schedine_Ambi_giocate_NonEstratte_Base_1` |  | lotto |
| 45 | `Sched_Vs20_N03_________EstrazioneAnnualeGruppoAmbi` |  | separatore |
| 46 | `Sched_Vs20_N03_ESTRAZIONE_ANNUALE_Ambi_GruppoAmbi` |  | lotto |
| 47 | `Sched_Vs20_N03_Schedine_Ambi_Giocate_Estratte` |  | lotto |
| 48 | `Sched_Vs20_N03_Schedine_Ambi_Giocate_Estratte_BASE_1` |  | lotto |
| 49 | `Sched_Vs20_N04_________EstrazioneAnnualeCercaEstrazione` |  | separatore |
| 50 | `Sched_Vs20_N04_ESTRAZIONE_ANNUALE_Ambi_CercaEstrazione` |  | lotto |
| 51 | `Sched_Vs20_N04_Trova_la_Base1_delle_schedineNonEstratte` |  | lotto |
| 52 | `Sched_Vs20_N05_________EstrazioneAnnualeAmbiNonEstratti` |  | separatore |
| 53 | `Sched_Vs20_N05_Base1_Schedine_Ambi_NonEstratte_AnnoCorrente` |  | lotto |
| 54 | `Sched_Vs20_N05_ESTRAZIONE_ANNUALE_Ambi_AmbiNonEstratti` |  | lotto |
| 55 | `Sched_Vs20_N06_________ConteggioSchedine` |  | separatore |
| 56 | `Sched_Vs20_N06_Conteggio_Schedine_GiocateEstratte` |  | lotto |
| 57 | `Sched_Vs30_N01_Totalizza_Schedine_GiocateEstratte` |  | lotto |
| 58 | `Sched_Vup00____________Update` |  | separatore |
| 59 | `TernVS02_N03_VISUALIZZA_ESTRAZIONE_TERNI_corrente` |  | lotto |
| 60 | `TernVS0________________Select` |  | separatore |
| 61 | `TernVUN02_N03_ESTRAZIONE_TERNI_corrente` |  | lotto |

### FORM (16)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Sched_Frm01_M01_SCHEDINE` |  | lotto |
| 2 | `Sched_Frm01_S01_SCHEDINE_GIOCATE` |  | lotto |
| 3 | `Sched_Frm01_S02_TOTALE_SCHEDINE_GIOCATE` |  | lotto |
| 4 | `Sched_Frm01_S03_Gruppo_Schedine` |  | lotto |
| 5 | `Sched_Frm02_S01_SCHEDINE_GIOCATE_AMBI_giocati` |  | lotto |
| 6 | `Sched_Frm02_S02_ControlloSCHEDINE=AmbiCorrenti` |  | lotto |
| 7 | `Sched_Frm02_S04_SchedineAmbi_Giocate_NonEstratteAnnoCorrente` |  | lotto |
| 8 | `Sched_Frm02_S05_SchedAmbiGiocate_Conteggio` |  | lotto |
| 9 | `Sched_Frm02_S06_Gruppo_Schedine_Ambi` |  | lotto |
| 10 | `Sched_Frm02_S07_Gruppo_SchedineAmbi_NonEstratte` |  | lotto |
| 11 | `Sched_Frm03_S01_SCHEDINE_GIOCATE_TERNI_giocati` |  | lotto |
| 12 | `Sched_Frm03_S02_ControlloSCHEDINE=TerniCorrenti` |  | lotto |
| 13 | `Sched_Frm03_S03_Gruppo_Schedine_Terni` |  | lotto |
| 14 | `Sched_Frm04_M01_SCHEDINE_DEFINIZIONI` |  | lotto |
| 15 | `Sched_Frm04_S01_Elenco_Schedine_Tutto` |  | lotto |
| 16 | `X4_FORM_Maschera1` |  | lotto |

### MODULI (35)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `GE_V_N00____________________FUNZIONI__________________________` |  | separatore |
| 2 | `GE_V_N01_pfRotazione_BA-CA` |  | lotto |
| 3 | `LTT_AMB01_N01_pfEsegui_Bilanciamento` |  | lotto |
| 4 | `LTT_AMB01_N01_pfRotazione_ad_1ruota` |  | lotto |
| 5 | `LTT_AMB0______________________FUNZIONI__________________________` |  | separatore |
| 6 | `LTT_AMB_Fc01_N01_CANCELLA_FLAG_RUOTE` |  | lotto |
| 7 | `LTT_AMB_Fc01_N03_AGGIORNA_FLAG_AMBI_ESTRATTI` |  | lotto |
| 8 | `LTT_AMB_Fc02_N01_CALCOLA_ESTRAZIONI` |  | lotto |
| 9 | `LTT_MDL_N001_VARIABILI_GLOBALI` |  | lotto |
| 10 | `LTT_MDL_N002_ORDINA_ESTRATTI` |  | lotto |
| 11 | `LTT_MDL_N003_AGGIORNA_RECORD` |  | lotto |
| 12 | `LTT_MDL_N004_CALCOLA_VINCITE` |  | lotto |
| 13 | `LTT_MDL_N010_CONTROLLA_NUMERI_GIOCATI` |  | lotto |
| 14 | `LTT_MDL_N010_Controllo_bis_Matrici+Schedine_ESTRATTE` |  | lotto |
| 15 | `LTT_MDL_N010_Controllo_bis_Matrici+Schedine_GIOCATE` |  | lotto |
| 16 | `LTT_MDL_N0_________________MODULI______________________________` |  | separatore |
| 17 | `Macro cerca_Qry convertita` |  | servizio |
| 18 | `Macro_________________________Macro_____________________________` |  | separatore |
| 19 | `Macro_Convertita` |  | servizio |
| 20 | `Md_01_DEFINIZIONE_CAMPI` |  | servizio |
| 21 | `Md_01_MODELLI_CAMPI` |  | servizio |
| 22 | `Md_02_MODELLI_SQL` |  | servizio |
| 23 | `Md_03_MODELLI_FUNCTION` |  | servizio |
| 24 | `Md_INVIA_TASTI` |  | servizio |
| 25 | `Md_Pbl_01_OpenDatabase_DAO_DB_NON_FUNZIONA` |  | servizio |
| 26 | `Md_PblFc_22_CANCELLA_SEZ1_CND` |  | servizio |
| 27 | `Md_PblFc_30_CONTROLLO_OGGETTI_DB` |  | servizio |
| 28 | `Mod_globals_SEZ4_Md_01_Globali` |  | lotto |
| 29 | `Modulo1` |  | servizio |
| 30 | `Modulo2` |  | servizio |
| 31 | `Sched_Mdl01_N01_SALVA_SCHEDINA_TMP` |  | temporaneo |
| 32 | `SEZ8_000_CLS_Mdl_______________UTILITA______________________SEZ8` |  | separatore |
| 33 | `SEZX_Mdl________________LE_PROCEDURE_COMUNI_________________SEZX` |  | separatore |
| 34 | `SEZX_Mdl_n100_001_Costanti_Globali_TUTTI_PROGETTI` |  | servizio |
| 35 | `SEZX_Mdl_n100_003_Le_Funzioni_Pubbliche` |  | servizio |

### MACRO (6)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `cerca_FORM` |  | servizio |
| 2 | `cerca_Qry` |  | servizio |
| 3 | `cerca_TABELLA` |  | servizio |
| 4 | `GE_V_N01_Mcr01_N01_pfRotazione_BA-CA` |  | lotto |
| 5 | `LTT_AMB_Mcr01_N01_Esegui_funzione_bilanciamento_10_ruote` |  | lotto |
| 6 | `LTT_AMB_Mcr01_N02_Esegui_Rotazione_ad_1ruota` |  | lotto |

## SCHED\SCHED_CARICA_DATI.mdb
Maschere per caricare le schedine. 5,9 MB, modificato il 27/12/2026 20:31.

### TABELLE (10)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `E00_T_______________ESPORTA_____________________________LTT_SORG` | 1 | separatore |
| 2 | `EL00_______________ELENCO_______________________________________` | 0 | separatore |
| 3 | `ELENCO_NUMERI_ESTRATTI` | 0 | lotto |
| 4 | `ELENCO_SCHEDINE_TMP` | 86 | temporaneo |
| 5 | `INDIRIZZI_ESTRAZIONI_LOTTO` | 2 | lotto |
| 6 | `LTT_AMBI_non_Usciti` | 2.987 | lotto |
| 7 | `LTT_ARCHIVIO_DATI_AGG` | 0 | lotto |
| 8 | `LTT_DF_PARAMETRI` | 1 | definizione |
| 9 | `LTT_SORTE_TMP` | 0 | temporaneo |
| 10 | `TbDATI_AGG` | 2.079 | lotto |

### LINK (57)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 2 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 3 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 4 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 5 | `TbCINQ____________________CINQUINE______________________________` | `CINQ\CINQ.mdb` | `TbCINQ____________________CINQUINE______________________________` | separatore |
| 6 | `TbCINQ_ARCHIVIO` | `CINQ\CINQ.mdb` | `TbCINQ_ARCHIVIO` | lotto |
| 7 | `TbCINQ_TMP` | `CINQ\CINQ.mdb` | `TbCINQ_TMP` | temporaneo |
| 8 | `CINQ___________________CINQUINE_LE_BASI_________________________` | `CINQ\CINQ_LE_BASI.MDB` | `CINQ___________________CINQUINE_LE_BASI_________________________` | separatore |
| 9 | `CINQ_Tb20_ARCHIVIO_BASI_1e2e3` | `CINQ\CINQ_LE_BASI.MDB` | `CINQ_Tb20_ARCHIVIO_BASI_1e2e3` | lotto |
| 10 | `DF________________________Definizioni Tabelle` | `DATI\DATI.mdb` | `DF________________________Definizioni Tabelle` | separatore |
| 11 | `DF_CALEND` | `DATI\DATI.mdb` | `DF_CALEND` | definizione |
| 12 | `DF_CODICE` | `DATI\DATI.mdb` | `DF_CODICE` | definizione |
| 13 | `DF_ESTRAZ` | `DATI\DATI.mdb` | `DF_ESTRAZ` | definizione |
| 14 | `DF_GIOCATE` | `DATI\DATI.mdb` | `DF_GIOCATE` | definizione |
| 15 | `DF_GRUPP_SCH` | `DATI\DATI.mdb` | `DF_GRUPP_SCH` | definizione |
| 16 | `DF_PARAMETRI` | `DATI\DATI.mdb` | `DF_PARAMETRI` | definizione |
| 17 | `DF_PREMI` | `DATI\DATI.mdb` | `DF_PREMI` | definizione |
| 18 | `DF_RUOTE` | `DATI\DATI.mdb` | `DF_RUOTE` | definizione |
| 19 | `DF_TABELLONE_DI_GIOCO` | `DATI\DATI.mdb` | `DF_TABELLONE_DI_GIOCO` | definizione |
| 20 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 21 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 22 | `TbDATI_MENU` | `DATI\DATI.mdb` | `TbDATI_MENU` | lotto |
| 23 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 24 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 25 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 26 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 27 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 28 | `TbQUAT_CODICI` | `QUAT\QUAT_CODICI.MDB` | `TbQUAT_CODICI` | lotto |
| 29 | `TbSCHED__________________SCHEDINE_ARCHIVIO______________________` | `SCHED\SCHED.mdb` | `TbSCHED__________________SCHEDINE_ARCHIVIO______________________` | separatore |
| 30 | `TbSCHED_ARCH` | `SCHED\SCHED.mdb` | `TbSCHED_ARCH` | lotto |
| 31 | `TbSCHED_GIOC` | `SCHED\SCHED.mdb` | `TbSCHED_GIOC` | lotto |
| 32 | `TbSCHED_TMP` | `SCHED\SCHED.mdb` | `TbSCHED_TMP` | temporaneo |
| 33 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 34 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 35 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 36 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 37 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 38 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | `TERN\TERN_LE_BASI.mdb` | `TERN_Tb20_ARCHIVIO_BASI_1e2` | lotto |
| 39 | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 40 | `TbAMB_ARCHIVIO_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_TMP` | temporaneo |
| 41 | `TbQUAT_CODICI_TMP` | `TMP\TMP.mdb` | `TbQUAT_CODICI_TMP` | temporaneo |
| 42 | `TbQUAT_PARAM_TMP` | `TMP\TMP.mdb` | `TbQUAT_PARAM_TMP` | temporaneo |
| 43 | `TbQUAT_TMP` | `TMP\TMP.mdb` | `TbQUAT_TMP` | temporaneo |
| 44 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |
| 45 | `GEST____________________PARAMETRI______________________________` | `UTILTT\UTILTT.mdb` | `GEST____________________PARAMETRI______________________________` | separatore |
| 46 | `GEST_MENU_COMANDI` | `UTILTT\UTILTT.mdb` | `GEST_MENU_COMANDI` | servizio |
| 47 | `GEST_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_OGGETTI` | servizio |
| 48 | `GEST_PARAM` | `UTILTT\UTILTT.mdb` | `GEST_PARAM` | servizio |
| 49 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | separatore |
| 50 | `GEST_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI` | servizio |
| 51 | `GEST_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_PARAM_OGGETTI_TMP` | temporaneo |
| 52 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 53 | `GEST_UTIL_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_UTIL_ATTIVITA` | servizio |
| 54 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 55 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 56 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |
| 57 | `UTILITb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |

### QUERY (255)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `A00________________AGGIORNA____________________________LTT_SORG` |  | separatore |
| 2 | `A1_Controllo_Estrazione_Terni=Basi_Terni` |  | lotto |
| 3 | `A__Query12_TERNI_ESTRATTI_CORRENTI_e_basi_mensili` |  | lotto |
| 4 | `A_Accoda_Ambi_tmp` |  | temporaneo |
| 5 | `A_ESTRAZIONE_CORRENTE PROVA` |  | lotto |
| 6 | `a_parametri` |  | lotto |
| 7 | `A_Query2_PROVA_QUADERNA` |  | lotto |
| 8 | `ACCODA_DATI_Da_Tb_AGG_in_Tb_Tmp_se_non_duplicati` |  | temporaneo |
| 9 | `AGGIORNA_A01_VS01` |  | lotto |
| 10 | `AGGIORNA_CINQUINE_EstrazCorrente_VUP01_N01` |  | lotto |
| 11 | `AGGIORNA_N01_campo_ID_ARCH_tabella_DATI` |  | lotto |
| 12 | `AGGIORNA_QUADERNE_EstrazCorrente_VUP01_N01` |  | lotto |
| 13 | `AmbVins01_n01_ACCODA_Estrazione_Ambo_Corrente_in_Tmp` |  | temporaneo |
| 14 | `AmbVIns0_____________Insert` |  | separatore |
| 15 | `AmbVs01_N01_AMBI_VISUALIZZA_ESTRAZIONE_corrente_in_Tmp` |  | temporaneo |
| 16 | `AmbVS02_N03_VISUALIZZA_ESTRAZIONE_AMBI_corrente` |  | lotto |
| 17 | `AmbVs0______________Select` |  | separatore |
| 18 | `AmbVS0_N01_Campi_AMBI_ARCHIVIO` |  | lotto |
| 19 | `AmbVS0_N02_Campi_AMBI_ARCHIVIO_TMP` |  | temporaneo |
| 20 | `AmbVUN02_N03_ESTRAZIONE_AMBI_corrente` |  | lotto |
| 21 | `AmbVUp01_N01_Aggiorna_Campi_Tmp` |  | temporaneo |
| 22 | `AmbVUp0______________Update` |  | separatore |
| 23 | `CANCELLA_________________` |  | separatore |
| 24 | `CANCELLA_AMBI_TMP` |  | temporaneo |
| 25 | `CANCELLA_CINQ_SCHEDINE_INTEGRALI_VD01_N01` |  | lotto |
| 26 | `CANCELLA_CINQ_TMP_VD01_N01` |  | temporaneo |
| 27 | `CANCELLA_DATI_TMP` |  | temporaneo |
| 28 | `CANCELLA_QUAD_SCHEDINE_INTEGRALI_TMP` |  | temporaneo |
| 29 | `CANCELLA_QUAD_TMP` |  | temporaneo |
| 30 | `CANCELLA_SCHEDINE_QUADERNE_TMP` |  | temporaneo |
| 31 | `CinqVS02_N03_VISUALIZZA_ESTRAZIONE_CINQUINE_correnti` |  | lotto |
| 32 | `CinqVs0______________Select` |  | separatore |
| 33 | `CinqVUN02_N03_ESTRAZIONE_CINQUINE_correnti` |  | lotto |
| 34 | `DATI________________Viste_AMBI__________________________________` |  | separatore |
| 35 | `DatiVI01_N01_ACCODA_NWRC_in_TbDATI` |  | lotto |
| 36 | `DatiVI01_N02_ACCODA_NWRC_in_TbDATI_ORDINATI` |  | lotto |
| 37 | `DatiVs02_N01_ELENCO_NWRC_DATI` |  | lotto |
| 38 | `DatiVs02_N02_ELENCO_NWRC_DATI_ORDINATI` |  | lotto |
| 39 | `DatiVS30_N01_DF_CODICE` |  | lotto |
| 40 | `DatiVS30_N02_DF_GIOCATE` |  | lotto |
| 41 | `DatiVS30_N03_DF_TIPO_RUOTA` |  | lotto |
| 42 | `DatiVS40_N01_DF_PREMI_AMBO` |  | lotto |
| 43 | `DatiVS40_N02_DF_PREMI_TERNO` |  | lotto |
| 44 | `DatiVS40_N03_DF_PREMI_QUADERNA` |  | lotto |
| 45 | `DatiVS40_N04_DF_PREMI_CINQUINA` |  | lotto |
| 46 | `E00_________________ESPORTA_____________________________LTT_SORG` |  | separatore |
| 47 | `ELENCO_SCHEDINE_ACCODA_VUP01_N01` |  | lotto |
| 48 | `ELENCO_SCHEDINE_AGGIORNA_VUP01_N01` |  | lotto |
| 49 | `ESPORTA_E01_VS01_Aggiornamenti_LTT_ARCHIVIO_DATI` |  | lotto |
| 50 | `ESTRAI_E02_Aggionramenti_archivio_TMP` |  | temporaneo |
| 51 | `ESTRAI_ID_CINQUINE_EstrazCorrente_VUP01_N01` |  | lotto |
| 52 | `ESTRAI_ID_QUADERNE_EstrazCorrente_VUP01_N01` |  | lotto |
| 53 | `ESTRAZIONE______________________________________________________` |  | separatore |
| 54 | `ESTRAZIONE_corrente_Vs01_n01` |  | lotto |
| 55 | `ESTRAZIONE_TUTTI_NUMERI_>2_corrente_Vs01_N01` |  | lotto |
| 56 | `ESTRAZIONE_TUTTI_NUMERI_corrente_VUn01_N01` |  | lotto |
| 57 | `ESTRAZIONE_ULTIMA_VS01_N01` |  | lotto |
| 58 | `ESTRAZIONI_VS01_N01` |  | lotto |
| 59 | `GestVs00______________________VISTE_____________________________` |  | separatore |
| 60 | `GestVS01_N01_PARAMETRI_Gruppo_CODICE_OGGETTO` |  | lotto |
| 61 | `GestVS01_N02_PARAMETRI_Gruppo_TIPO_OGGETTO` |  | lotto |
| 62 | `GestVS01_N03_PARAMETRI_Gruppo_CODICE_ATTIVITA` |  | lotto |
| 63 | `GestVS01_N04_PARAMETRI_Gruppo_PROPRIETA` |  | lotto |
| 64 | `GestVS01_N05_PARAMETRI_Gruppo_EVENTO` |  | lotto |
| 65 | `I00________________INSERISCI____________________________LTT_SORG` |  | separatore |
| 66 | `INSERISCI_NW_CINQUINE_EstrazCorrente_tabella_archivio_VUP03_N01` |  | lotto |
| 67 | `INSERISCI_NW_QUADERNE_EstrazCorrente_tabella_archivio_VUP03_N01` |  | lotto |
| 68 | `LTT_DF________________DEFINIZIONI__________________________Viste` |  | separatore |
| 69 | `LTT_DF_CODICE_VS01` |  | definizione |
| 70 | `LTT_DF_CODICE_VU01_update_nw` |  | definizione |
| 71 | `LTT_DF_GIOCATE_VS01` |  | definizione |
| 72 | `LTT_DF_GIOCATE_VU01_update_nw` |  | definizione |
| 73 | `LTT_DF_GRUPP_SCH_VS01` |  | definizione |
| 74 | `LTT_ORDINA_DATI_CampiIncrociati` |  | lotto |
| 75 | `LTT_VArchivi________________LTT_ARCHIVIO_DATI________________` |  | separatore |
| 76 | `LTT_VD02_ORDINA_DATI` |  | lotto |
| 77 | `LTT_VD03_ORDINA_DATI_TMP` |  | temporaneo |
| 78 | `LTT_VD03_ORDINA_DATI_TMP_Nw` |  | temporaneo |
| 79 | `LTT_VD04_ARCHIVIO_DATI_TMP` |  | temporaneo |
| 80 | `LTT_VD04_LTT_ARCHIVIO_DATI` |  | lotto |
| 81 | `LTT_VD05_SORTE_TMP` |  | temporaneo |
| 82 | `LTT_VD06_LTT_ARCHIVIO_DATI_AGG` |  | lotto |
| 83 | `LTT_VD06_LTT_ORDINA_DATI_AGG` |  | lotto |
| 84 | `LTT_VD12_ARCHIVIO_GIOCO_TMP` |  | temporaneo |
| 85 | `LTT_VD20_______________________AMBO_DELETE` |  | separatore |
| 86 | `LTT_VI00________________________INSERT_ARCHIVIO` |  | separatore |
| 87 | `LTT_VI01_IMPORTA_FILE_TXT_in_LTT_ARCHIVIO_DATI` |  | lotto |
| 88 | `LTT_VI01_IMPORTA_FILE_TXT_in_LTT_ARCHIVIO_DATI_NW` |  | lotto |
| 89 | `LTT_VI02_inserisci_nw_FILE_TXT_in_LTT_ARCHIVIO_DATI_TMP` |  | temporaneo |
| 90 | `LTT_VI02_inserisci_nw_FILE_TXT_in_LTT_ARCHIVIO_DATI_TMP_nw` |  | temporaneo |
| 91 | `LTT_VI03_inserisci_nw_estrazioni_Ordinati_in_LTT_ORDINA_DATI` |  | lotto |
| 92 | `LTT_VI03_inserisci_nw_estrazioni_Ordinati_in_LTT_ORDINA_DATI_nW` |  | lotto |
| 93 | `LTT_VI30_______________________INSERT_TERNI` |  | separatore |
| 94 | `LTT_VI30_Inserisci_nw_TERNI_cd110` |  | lotto |
| 95 | `LTT_VS01_ARCHIVIO_GIOCO_1Parm*` |  | lotto |
| 96 | `LTT_VS01_ARCHIVIO_GIOCO_2ParForm` |  | lotto |
| 97 | `LTT_VS01_ARCHIVIO_GIOCO_CORRENTE` |  | lotto |
| 98 | `LTT_VS01_DATA_ESTRAZIONE_TUTTO_Visualizzo_elenco` |  | lotto |
| 99 | `LTT_VS01_dati_txt` |  | lotto |
| 100 | `LTT_VS01_ESTRAZIONE_DELLE_BASI_CORRENTI_solo_AMBO_Par1Form` |  | lotto |
| 101 | `LTT_VS01_ESTRAZIONE_DELLE_BASI_CORRENTI_solo_CINQUINA_Par1Form` |  | lotto |
| 102 | `LTT_VS01_ESTRAZIONE_DELLE_BASI_CORRENTI_solo_QUADERNA_Par1Form` |  | lotto |
| 103 | `LTT_VS01_ESTRAZIONE_DELLE_BASI_CORRENTI_solo_TERNO_Par1Form` |  | lotto |
| 104 | `LTT_VS01_ESTRAZIONE_nw_da_accodare` |  | lotto |
| 105 | `LTT_VS01_ESTRAZIONE_nw_da_accodare_nw` |  | lotto |
| 106 | `LTT_VS01_ESTRAZIONE_Par1Form` |  | lotto |
| 107 | `LTT_VS01_RUOTE_transcodifica_codici` |  | lotto |
| 108 | `LTT_VS01_SCHEDINE_DA_ORDINARE` |  | lotto |
| 109 | `LTT_VS01_SCHEDINE_DA_ORDINARE_inserisci_nw` |  | lotto |
| 110 | `LTT_VS01_SORTE_TMP` |  | temporaneo |
| 111 | `LTT_VS01_SORTE_TMP_2Parm_Data+Codice` |  | temporaneo |
| 112 | `LTT_VS01_SORTE_TMP_solo_BA` |  | temporaneo |
| 113 | `LTT_VS02_ESTRAI_TUTTE_LE_DATE` |  | lotto |
| 114 | `LTT_VS02_ESTRAZIONE_Dg1Par*` |  | lotto |
| 115 | `LTT_VS03_ARCHIVIO_DATI` |  | lotto |
| 116 | `LTT_VS03_ARCHIVIO_DATI_ultimo_anno` |  | lotto |
| 117 | `LTT_VS03_ESTRAI_RUOTE` |  | lotto |
| 118 | `LTT_VS03_ORDINA_DATI` |  | lotto |
| 119 | `LTT_VS03_ORDINA_DATI_ultimo_anno` |  | lotto |
| 120 | `LTT_VS04_____________LE_ESTRAZIONI______________________________` |  | separatore |
| 121 | `LTT_VS04_ESTRAZIONE_SCHEDINE_ARCHIVIO_GIOCO` |  | lotto |
| 122 | `LTT_VS04_ESTRAZIONE_SCHEDINE_ARCHIVIO_GIOCO_2Parm*` |  | lotto |
| 123 | `LTT_VS04_ESTRAZIONE_SCHEDINE_dettaglio_+_USCITE` |  | lotto |
| 124 | `LTT_VS04_ESTRAZIONE_SCHEDINE_dettaglio_1Parm*` |  | lotto |
| 125 | `LTT_VS04_ESTRAZIONE_SCHEDINE_GRUPPO_+_USCITE` |  | lotto |
| 126 | `LTT_VS04_ESTRAZIONI_SCHEDINE_TMP+conteggio_Estrazioni` |  | temporaneo |
| 127 | `LTT_VS05_SORTE_TMP_Par1Form` |  | temporaneo |
| 128 | `LTT_VS0________________SELECT__LTT______________________________` |  | separatore |
| 129 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI` |  | lotto |
| 130 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_BA_tmp` |  | temporaneo |
| 131 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_CA_tmp` |  | temporaneo |
| 132 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_FI_tmp` |  | temporaneo |
| 133 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_GE_tmp` |  | temporaneo |
| 134 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_MI_tmp` |  | temporaneo |
| 135 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_NA_tmp` |  | temporaneo |
| 136 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_PA_tmp` |  | temporaneo |
| 137 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_RM_tmp` |  | temporaneo |
| 138 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_RN_tmp` |  | temporaneo |
| 139 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_TO_tmp` |  | temporaneo |
| 140 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_ruota_VE_tmp` |  | temporaneo |
| 141 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_accoda_tmp` |  | temporaneo |
| 142 | `LTT_VS20_N01_DATA_ESTRAZIONE_SORTE_solo_AMBI_BA+CA+FI+GE+MI_Ins?` |  | lotto |
| 143 | `LTT_VS20_Visualizza_AMBI_CORRENTI` |  | lotto |
| 144 | `LTT_VS20_Visualizza_AMBI_CORRENTI_dall_LTT_ARCHIVIO_GIOCO` |  | lotto |
| 145 | `LTT_VS20_Visualizza_AMBI_CORRENTI_solo_CA` |  | lotto |
| 146 | `LTT_VS30_01_TERNI_2005+2006+2007_tutti` |  | lotto |
| 147 | `LTT_VS30_01_TERNI_2006+2007_individua` |  | lotto |
| 148 | `LTT_VS30_01_TERNI_2006+2007_tutti` |  | lotto |
| 149 | `LTT_VS30_01_TERNI_2007_tutti` |  | lotto |
| 150 | `LTT_VS30_______________________I_TERNI__________________________` |  | separatore |
| 151 | `LTT_VS30_conta_nro_TERNI_2005+2006+2007_estratti_=>2` |  | lotto |
| 152 | `LTT_VS30_conta_nro_TERNI_2005+2006+2007_estratti_=>2_LE_CHIAVI` |  | lotto |
| 153 | `LTT_VS30_conta_nro_TERNI_2006+2007_estratti_=1` |  | lotto |
| 154 | `LTT_VS30_conta_nro_TERNI_2006+2007_estratti_=>2` |  | lotto |
| 155 | `LTT_VS30_conta_nro_TERNI_2006+2007_estratti_=>2_LE CHIAVI` |  | lotto |
| 156 | `LTT_VS30_conta_nro_TERNI_2006+2007_estratti_=>2_LE CHIAVI_*Pr1` |  | lotto |
| 157 | `LTT_VS30_N01_ACCODA_SORTE_solo_TERNI_10num_1-40_Comb_su_TMP` |  | temporaneo |
| 158 | `LTT_VS30_N01_ACCODA_SORTE_solo_TERNI_10num_100-120_Comb_su_TMP` |  | temporaneo |
| 159 | `LTT_VS30_N01_ACCODA_SORTE_solo_TERNI_10num_41-70_Comb_su_TMP` |  | temporaneo |
| 160 | `LTT_VS30_N01_ACCODA_SORTE_solo_TERNI_10num_71-100_Comb_su_TMP` |  | temporaneo |
| 161 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI` |  | lotto |
| 162 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_10num_1-40_Comb` |  | lotto |
| 163 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_10num_100-120_Comb` |  | lotto |
| 164 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_10num_41-70_Comb` |  | lotto |
| 165 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_10num_71-100_Comb` |  | lotto |
| 166 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_BA_tmp` |  | temporaneo |
| 167 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_CA_tmp` |  | temporaneo |
| 168 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_FI_tmp` |  | temporaneo |
| 169 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_GE_tmp` |  | temporaneo |
| 170 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_MI_tmp` |  | temporaneo |
| 171 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_NA_tmp` |  | temporaneo |
| 172 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_PA_tmp` |  | temporaneo |
| 173 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_RM_tmp` |  | temporaneo |
| 174 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_RN_tmp` |  | temporaneo |
| 175 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_TO_tmp` |  | temporaneo |
| 176 | `LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_VE_tmp` |  | temporaneo |
| 177 | `LTT_VS30_N02_conta_nro_TERNI_2007_estratti_>=2` |  | lotto |
| 178 | `LTT_VS30_N02_DATA_ESTRAZIONE_SORTE_solo_TERNI_accoda_tmp` |  | temporaneo |
| 179 | `LTT_VS30_N03_conta_nro_TERNI_2007_estratti_=>2_LE CHIAVI` |  | lotto |
| 180 | `LTT_VS40______________________LE_QUADERNE______________________` |  | separatore |
| 181 | `LTT_VS40_N01_DATA_ESTRAZIONE_SORTE_solo_QUADERNE` |  | lotto |
| 182 | `LTT_VS40_N01_DATA_ESTRAZIONE_SORTE_solo_QUADERNE_accoda_BA_tmp` |  | temporaneo |
| 183 | `LTT_VS40_N01_DATA_ESTRAZIONE_SORTE_solo_QUADERNE_accoda_tmp` |  | temporaneo |
| 184 | `LTT_VS40_Visualizza_LE_QUADERNE_CORRENTI` |  | lotto |
| 185 | `LTT_VS50______________________LE_CINQUINE______________________` |  | separatore |
| 186 | `LTT_VS50_N01_DATA_ESTRAZIONE_SORTE_solo_CINQUINE` |  | lotto |
| 187 | `LTT_VS50_N01_DATA_ESTRAZIONE_SORTE_solo_CINQUINE_accoda_tmp` |  | temporaneo |
| 188 | `LTT_VS50_N01_DATA_ESTRAZIONE_SORTE_solo_CINQUINE_ruota_BA_accoda` |  | lotto |
| 189 | `LTT_VS50_Visualizza_LE_CINQUINE_CORRENTI` |  | lotto |
| 190 | `LTT_VSorte_______________________SORTE__________________` |  | separatore |
| 191 | `LTT_VSorte_SL01_cancella_SORTE` |  | lotto |
| 192 | `LTT_VU00______________________UNION_____________________________` |  | separatore |
| 193 | `LTT_VU01_DATA_ESTRAZIONE_CORRENTE_TUTTO_Par1Form` |  | lotto |
| 194 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_AMBO_Par2Form` |  | lotto |
| 195 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_CINQUINA_Par2Form` |  | lotto |
| 196 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_QUADERNA_Par2Form` |  | lotto |
| 197 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form` |  | lotto |
| 198 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-1-40_Comb` |  | lotto |
| 199 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-1-40_Selez` |  | lotto |
| 200 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-100-120_Comb` |  | lotto |
| 201 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-100-120_Selez` |  | lotto |
| 202 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-114-120_Comb` |  | lotto |
| 203 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-41-70_Comb` |  | lotto |
| 204 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-41-70_Selez` |  | lotto |
| 205 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-71-100_Comb` |  | lotto |
| 206 | `LTT_VU01_DATA_ESTRAZIONE_SORTE_SOLO_TERNO_Par2Form-71-100_Selez` |  | lotto |
| 207 | `LTT_VU01_N04_ESTRAZIONE_QUADERNA_corrente` |  | lotto |
| 208 | `LTT_VU01_N05_ESTRAZIONE_CINQUINA_corrente` |  | lotto |
| 209 | `LTT_VU0_______________________AMBO_UPDATE` |  | separatore |
| 210 | `LTT_VU12_ARCHIVIO_GIOCO_TMP` |  | temporaneo |
| 211 | `LTT_VU20_Aggiorna1_Gruppo_Schedine_seleziona` |  | lotto |
| 212 | `LTT_VU20_Aggiorna2_Gruppo_Schedine_aggiorna` |  | lotto |
| 213 | `LTT_VUNION30_TERNI_2000-2007` |  | lotto |
| 214 | `LTT_VUNION30_TERNI_2006+2007` |  | lotto |
| 215 | `LTT_VUNION30_TERNI_2007` |  | lotto |
| 216 | `LTT_VUP01_N01_ACCODA_NWRC_datiTmp_in_DATI` |  | temporaneo |
| 217 | `LTT_VUP01_N02_ACCODA_NWRC_datiOrdinatiTmp_in_ORDINA_DATI` |  | temporaneo |
| 218 | `LTT_VUTIL01_ESTRAZ_DI_CONTROLLO` |  | lotto |
| 219 | `LTT_VUTIL01_ESTRAZ_DI_CONTROLLO_Data_inizio+Data_fine_2Parm*` |  | lotto |
| 220 | `LTT_VUTIL02_TERNI_INTEGRALE_BASE_50-80_ARCHIVIO_DI_GIOCO` |  | lotto |
| 221 | `LTT_VUTIL03_conta_TERNI_ESAMINATI_BASE_50-80_DataInizio+Datafine` |  | lotto |
| 222 | `LTT_VUTIL_______________________UTILITA` |  | separatore |
| 223 | `MSsys_________________________OGGETTI_DB________________________` |  | separatore |
| 224 | `MSsys_VS01_MSys_ELENCO_OGGETTI_QUERY` |  | servizio |
| 225 | `MSsys_VS020_ELENCO_QRY_1Parm*??` |  | servizio |
| 226 | `MSsys_VS021_ELENCO_GRUPPO_qry_Transcodifica_nome??` |  | servizio |
| 227 | `QRY_AGGIORNA_ARCHIVIO_DI_GIOCO` |  | lotto |
| 228 | `QuadVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 229 | `QuaTVs01_N01_QUATERNE_VISUALIZZA_ESTRAZIONE_corrente_in_Tmp` |  | temporaneo |
| 230 | `QuaTVS02_N03_VISUALIZZA_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 231 | `QUATVs0___________________QUADERNE______________________________` |  | separatore |
| 232 | `QuaTVS0_N01_campi_QUATERNE_ARCHIVIO` |  | lotto |
| 233 | `QuaTVS0_N02_campi_TERNI_TMP` |  | temporaneo |
| 234 | `QuatVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 235 | `QuaTVUp01_N01_Aggiorna_Campi_Tmp` |  | temporaneo |
| 236 | `QuaTVUp0______________Update` |  | separatore |
| 237 | `QuaVIns01_n01_ACCODA_Estrazione_Quaterne_Correnti_in_Tmp` |  | temporaneo |
| 238 | `QuaVIns0_______________Insert` |  | separatore |
| 239 | `Query1` |  | lotto |
| 240 | `Query2` |  | lotto |
| 241 | `Query4` |  | lotto |
| 242 | `Query9` |  | lotto |
| 243 | `Query_______________________` |  | separatore |
| 244 | `TERNV0____________________TERNI_________________________________` |  | separatore |
| 245 | `TernVins01_n01_ACCODA_Estrazione_Terni_Corrente_in_Tmp` |  | temporaneo |
| 246 | `TernVIns0_____________Insert` |  | separatore |
| 247 | `TernVs01_N01_ESTRAI_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 248 | `TernVs01_N01_TERNI_VISUALIZZA_ESTRAZIONE_corrente_in_Tmp` |  | temporaneo |
| 249 | `TernVS02_N03_VISUALIZZA_ESTRAZIONE_TERNI_corrente` |  | lotto |
| 250 | `TernVS0______________Select` |  | separatore |
| 251 | `TernVS0_N01_campi_TERNI_ARCHIVIO` |  | lotto |
| 252 | `TernVS0_N02_campi_TERNI_TMP` |  | temporaneo |
| 253 | `TernVUN02_N03_ESTRAZIONE_TERNI_corrente` |  | lotto |
| 254 | `TernVUp01_N01_Aggiorna_Campi_Tmp` |  | temporaneo |
| 255 | `TernVUp0______________Update` |  | separatore |

### FORM (76)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `DATI_DA_ORDINARE` |  | lotto |
| 2 | `DATI_Frm00___________________DATI_______________________________` |  | separatore |
| 3 | `DATI_Frm00_M01_MENU` |  | lotto |
| 4 | `DATI_Frm01_M01_NUOVI_DATI` |  | lotto |
| 5 | `DATI_Frm01_S01_ELENCO_NWRC_DATI` |  | lotto |
| 6 | `DATI_Frm01_S02_ELENCO_NWRC_DATI_DA_ORDINARE` |  | lotto |
| 7 | `DATI_Frm30_M01_DF_PREMI` |  | lotto |
| 8 | `DATI_Frm30_S01_DF_PREMI_AMBO` |  | lotto |
| 9 | `DATI_Frm30_S02_DF_PREMI_TERNO` |  | lotto |
| 10 | `DATI_Frm30_S03_DF_PREMI_QUADERNA` |  | lotto |
| 11 | `DATI_Frm30_S04_DF_PREMI_CINQUINA` |  | lotto |
| 12 | `DATI_LISTA_DA_ORDINARE` |  | lotto |
| 13 | `DATI_LISTA_ORDINATA` |  | lotto |
| 14 | `GELTT_Frm01_M01_AGGIORNAMENTI` |  | lotto |
| 15 | `GELTT_Frm01_S01_ARCHIVIO_DATI_AGG` |  | lotto |
| 16 | `GELTT_Frm01_S02_ORDINA_DATI_AGG` |  | lotto |
| 17 | `GELTT_Frm_________________GESTIONE_LOTTO________________________` |  | separatore |
| 18 | `GEST_Frm00__________________GESTIONI____________________________` |  | separatore |
| 19 | `Gruppo03_S01_CONTROLLI_ARCHIVIO` |  | lotto |
| 20 | `LTT_Frm01_N001_____________LTT__________________________________` |  | separatore |
| 21 | `LTT_Frm01_N001_ACCOD_NW_ESTRAZIONI` |  | lotto |
| 22 | `LTT_Frm02_N002_LISTA_nuovi_ESTRATTI_S01` |  | lotto |
| 23 | `LTT_Frm03_N003_LISTA_nuovi_estratti_ORDINATI_S02` |  | lotto |
| 24 | `Ltt_Frm20_________________________________` |  | separatore |
| 25 | `LTT_Frm20_N001_GESTIONE_SCHEDINE_SORG` |  | lotto |
| 26 | `LTT_Frm20_N002_LISTA_ESTRATTI_SORG_S01` |  | lotto |
| 27 | `LTT_Frm20_N003_CONTROLLO_SORTE_SORG_S02` |  | lotto |
| 28 | `LTT_Frm20_N003_CONTROLLO_SORTE_SORG_S02_LIST_WIEW` |  | lotto |
| 29 | `LTT_Frm20_N004_ARCHIVIO_GIOCO_S03` |  | lotto |
| 30 | `LTT_Frm20_N010_GESTIONE_ESTRATTI_TMP` |  | temporaneo |
| 31 | `LTT_FrM20_N011_ELENCO_ESTRATTI_TMP+USCITI_S01` |  | temporaneo |
| 32 | `LTT_Frm21_N001_ELENCO_SCHEDINE_ATTIVE` |  | lotto |
| 33 | `LTT_Frm21_N001_GESTIONE_ESTRATTI_CORRENTI` |  | lotto |
| 34 | `LTT_Frm21_N001_LISTA_ESTRATTI_CORRENTI_S01` |  | lotto |
| 35 | `LTT_Frm21_N002_LISTA_AMBI_CORRENTI_S02` |  | lotto |
| 36 | `LTT_Frm21_N002_LISTA_CINQUINE_CORRENTI_S04` |  | lotto |
| 37 | `LTT_Frm21_N002_LISTA_QUADERNE_CORRENTI_S04` |  | lotto |
| 38 | `LTT_Frm21_N002_LISTA_TERNI_CORRENTI_S03` |  | lotto |
| 39 | `LTT_Frm21_N003_GESTIONE_BASI_CORRENTI` |  | lotto |
| 40 | `LTT_Frm21_N003_LISTA_BASI_CORRENTI_AMBO_S01` |  | lotto |
| 41 | `LTT_Frm21_N003_LISTA_BASI_CORRENTI_CINQUINA_S04` |  | lotto |
| 42 | `LTT_Frm21_N003_LISTA_BASI_CORRENTI_QUADERNA_S03` |  | lotto |
| 43 | `LTT_Frm21_N003_LISTA_BASI_CORRENTI_TERNO_S02` |  | lotto |
| 44 | `LTT_Frm22_N001_GEST_BASI_CORRENTI_AMBO` |  | lotto |
| 45 | `LTT_Frm22_N002_LISTA_BASI_CORRENTI_AMBO_S01` |  | lotto |
| 46 | `LTT_Frm22_N003_LISTA_OCCORRENZE_AMBO_S02` |  | lotto |
| 47 | `LTT_Frm30_N001_GESTIONE_TERNO_da_5-10numeri` |  | lotto |
| 48 | `LTT_Frm30_N002_ELENCO_TERNI_S01` |  | lotto |
| 49 | `LTT_Frm30_N002_ELENCO_TERNI_S02` |  | lotto |
| 50 | `LTT_Frm30_N002_ELENCO_TERNI_S03` |  | lotto |
| 51 | `LTT_Frm30_N002_ELENCO_TERNI_S04` |  | lotto |
| 52 | `LTT_Frm80_N001____________LISTA_SCHEDINE______________________` |  | separatore |
| 53 | `LTT_Frm90_N001_LISTA_SCHEDINE_SORG` |  | lotto |
| 54 | `LTT_Frm90_n002_ELENCO_SCHEDINE_SORG_S01` |  | lotto |
| 55 | `LTT_Frm90_n003_CAMBIA_DETTAGLI_SCHEDINE` |  | lotto |
| 56 | `LTT_Frm90_n010_vincite_Ambo` |  | lotto |
| 57 | `LTT_Frm91_N001____________ORDINA_SCHEDINE_______________________` |  | separatore |
| 58 | `LTT_Frm91_N001_ORDINA_SCHEDINE_DI_GIOCO` |  | lotto |
| 59 | `LTT_Frm91_N002_LISTA_SCHEDINE_DI_GIOCO_NON_ORDINATE_S01` |  | lotto |
| 60 | `LTT_Frm91_N002_LISTA_SCHEDINE_DI_GIOCO_ORDINATE_S02` |  | lotto |
| 61 | `LTT_Frm999_MSys01_OGGETTI_DB` |  | lotto |
| 62 | `LTT_Frm999_MSys02_ELENCO_OGGETTI_DB_S01` |  | lotto |
| 63 | `LTT_Frm99______________________Oggetti_di_sistema_______________` |  | separatore |
| 64 | `QUAD_FrmM00_____________________________________` |  | separatore |
| 65 | `QUAD_FrmM01_N01_GESTIONE_QUADERNE` |  | lotto |
| 66 | `QUAD_FrmM01_S01_ARCHIVIO_QUADERNE_elenco` |  | lotto |
| 67 | `QUAD_FrmM01_S02_LISTA_QUADERNE_ARCHIVIATE` |  | lotto |
| 68 | `QUAD_FrmM01_S03_CODICI_QUADERNE_ESTRATTE` |  | lotto |
| 69 | `TERNI_FrmM00_____________________________________` |  | separatore |
| 70 | `TERNI_FrmM01_N01_GESTIONE_TERNI` |  | lotto |
| 71 | `TERNI_FrmM01_S01_ARCHIVIO_TERNI_elenco` |  | lotto |
| 72 | `TERNI_FrmM01_S02_LISTA_TERNI_ARCHIVIATI` |  | lotto |
| 73 | `UTIL_Frm00__________________UTILITA_____________________________` |  | separatore |
| 74 | `UTILIT_FrmN02_M01_CERCA_OGGETTI` |  | servizio |
| 75 | `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE` |  | servizio |
| 76 | `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE_TMP` |  | temporaneo |

### REPORT (5)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `ESTRAZIONE_CORRENTE_SOLO_AMBI_Rpt01_N02` |  | lotto |
| 2 | `ESTRAZIONE_CORRENTE_SOLO_CINQUINE_Rpt01_N05` |  | lotto |
| 3 | `ESTRAZIONE_CORRENTE_SOLO_QUADERNE_Rpt01_N04` |  | lotto |
| 4 | `ESTRAZIONE_CORRENTE_SOLO_TERNI_Rpt01_N03` |  | lotto |
| 5 | `ESTRAZIONE_CORRENTE_TUTTI_I_NUMERI_>2` |  | lotto |

### MODULI (50)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Classe1` |  | servizio |
| 2 | `GE_V_N00____________________FUNZIONI__________________________` |  | separatore |
| 3 | `GestLTTMdl60_n02_MENU_GESTITI` |  | lotto |
| 4 | `LTT_MDL_N001_VARIABILI_GLOBALI` |  | lotto |
| 5 | `LTT_MDL_N002_ORDINA_ESTRATTI` |  | lotto |
| 6 | `LTT_MDL_N003_AGGIORNA_RECORD` |  | lotto |
| 7 | `LTT_MDL_N004_CALCOLA_VINCITE` |  | lotto |
| 8 | `LTT_MDL_N010_CONTROLLA_NUMERI_GIOCATI` |  | lotto |
| 9 | `LTT_MDL_N010_Controllo_bis_Matrici+Schedine_ESTRATTE` |  | lotto |
| 10 | `LTT_MDL_N010_Controllo_bis_Matrici+Schedine_GIOCATE` |  | lotto |
| 11 | `LTT_MDL_N020_________________CALCOLI____________________________` |  | separatore |
| 12 | `LTT_MDL_N020_CALCOLO_AMBI` |  | lotto |
| 13 | `LTT_MDL_N030_ACCODA_TERNI_SU_10_NUMERI` |  | lotto |
| 14 | `LTT_MDL_N030_CALCOLO_TERNI` |  | lotto |
| 15 | `LTT_MDL_N040_CALCOLO_QUADERNA` |  | lotto |
| 16 | `LTT_MDL_N050_CALCOLO_CINQUINA` |  | lotto |
| 17 | `LTT_MDL_N060_CALCOLO_COSTO_SCHEDINA` |  | lotto |
| 18 | `Macro_N001_Convertita` |  | servizio |
| 19 | `Macro_N002_ cerca_Qry convertita` |  | servizio |
| 20 | `Macro_N00_____________________Macro_____________________________` |  | separatore |
| 21 | `Md_01_DEFINIZIONE_CAMPI` |  | servizio |
| 22 | `Md_01_MODELLI_CAMPI` |  | servizio |
| 23 | `Md_02_MODELLI_SQL` |  | servizio |
| 24 | `Md_03_MODELLI_FUNCTION` |  | servizio |
| 25 | `Md_INVIA_TASTI` |  | servizio |
| 26 | `Md_Pbl_01_OpenDatabase_DAO_DB_NON_FUNZIONA` |  | servizio |
| 27 | `Md_PblFc_22_CANCELLA_SEZ1_CND` |  | servizio |
| 28 | `Md_PblFc_30_CONTROLLO_OGGETTI_DB` |  | servizio |
| 29 | `Mod_globals_SEZ4_Md_01_Globali` |  | lotto |
| 30 | `Modulo1` |  | servizio |
| 31 | `Modulo11` |  | servizio |
| 32 | `Modulo12` |  | servizio |
| 33 | `Modulo2` |  | servizio |
| 34 | `Modulo3` |  | servizio |
| 35 | `Modulo4` |  | servizio |
| 36 | `SEZ8_000_CLS_Mdl_______________UTILITA______________________SEZ8` |  | separatore |
| 37 | `SEZX_Mdl________________LE_PROCEDURE_COMUNI_________________SEZX` |  | separatore |
| 38 | `SEZX_Mdl_n100_001_Costanti_Globali_TUTTI_PROGETTI` |  | servizio |
| 39 | `SEZX_Mdl_n100_003_Le_Funzioni_Pubbliche` |  | servizio |
| 40 | `UTIL00_N00___________________Moduli_UTILITA_____________________` |  | separatore |
| 41 | `UTIL01_N01_RECUPERO_STRINGA_SQL` |  | servizio |
| 42 | `UTIL02_N01_RICERCA_OGGETTO` |  | servizio |
| 43 | `UTIL03_N01_CREA_TABELLA_COLLEGATA` |  | servizio |
| 44 | `UTIL10_N01_Recupero_Nome_Pagina_Corrente` |  | servizio |
| 45 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 46 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 47 | `UTIL_Nro99_N02_GLOBAL_Nro01_FORM` |  | servizio |
| 48 | `UTIL_Nro99_N03_VARIABILI_GLOBALI_CARTELLA_ESATTORIALE` |  | servizio |
| 49 | `UTILITA_Mdl________________UTILITA_PROGRAMMI_________________` |  | separatore |
| 50 | `UTILITA_Mdl_n001_003_ITERAZIONE_CAMPI_RECORD` |  | servizio |

### MACRO (10)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AGGIORNO_e_ACCODO_nuove_estrazioni` |  | lotto |
| 2 | `cerca_FORM` |  | servizio |
| 3 | `cerca_Qry_1` |  | servizio |
| 4 | `cerca_Qry_1_trova_LTT_VS30_N01_DATA_ESTRAZIONE_SORTE_solo_TERNI` |  | servizio |
| 5 | `cerca_Qry_Creata_in_lavorazione` |  | servizio |
| 6 | `Cerca_Qry_ESTRAZIONE_CORRENTE` |  | servizio |
| 7 | `cerca_Qry_LTT_VS01_DATA_ESTRAZIONE_per_AMBO_Par1Form_union` |  | servizio |
| 8 | `cerca_Qry_SORTE_AMBO_con_SCHEDINA_10_NUMERI_2ParForm` |  | servizio |
| 9 | `cerca_TABELLA` |  | servizio |
| 10 | `Macro1` |  | servizio |

## TERN\TERN_ARCHIVI.mdb
Terni: archivio. 35,0 MB, modificato il 27/12/2026 21:21.

### TABELLE (2)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbTERN____________________TERNI_______________________________` | 0 | separatore |
| 2 | `TbTERN_ARCHIVIO` | 117.480 | lotto |

### LINK (13)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 4 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 5 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 6 | `TbDATI_MENU` | `DATI\DATI.mdb` | `TbDATI_MENU` | lotto |
| 7 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 8 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 9 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 10 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 11 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 12 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | `TERN\TERN_LE_BASI.mdb` | `TERN_Tb20_ARCHIVIO_BASI_1e2` | lotto |
| 13 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |

### QUERY (9)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TernArchivi_VIns0_____________Insert` |  | separatore |
| 2 | `TernArchivi_VS0______________Select` |  | separatore |
| 3 | `TernArchivi_VS10_N01_ID_TERN_Tra_Terni_e_Archivi_Non_Estratti` |  | lotto |
| 4 | `TernArchivi_VS10_N01_TERN_ARCHIVIO` |  | lotto |
| 5 | `TernArchivi_VUN02_N03_ESTRAZIONE_TERNI_corrente` |  | lotto |
| 6 | `TernArchivi_VUn0_____________Union` |  | separatore |
| 7 | `TernArchivi_VUP03_N01_RESET_campi_TbTERN_ARCHIVIO` |  | lotto |
| 8 | `TernArchivi_VUp0_____________Update` |  | separatore |
| 9 | `TernVUN02_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |

### FORM (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TERN_Frm01_S01_ARCHIVIO` |  | lotto |

### MODULI (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TernArchivi_Mdl01_N01_COSTRUISCI_ID_TERN` |  | lotto |
| 2 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |

## TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb
Terni: non estratti. 56,5 MB, modificato il 27/12/2026 21:18.

### TABELLE (4)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `Tabella1_giocati_oggi` | 22 | lotto |
| 2 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | 117.480 | lotto |
| 3 | `TbTERN_ARCHIVIO_NON_ESTRATTI_CodiciBasi` | 340.692 | lotto |
| 4 | `TbTERN_DATA_RICOSTRUZIONE` | 1 | lotto |

### LINK (12)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 4 | `TbQUAT____________________QUADERNE______________________________` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT____________________QUADERNE______________________________` | separatore |
| 5 | `TbQUAT_ARCHIVIO` | `QUAT\QUAT_ARCHIVI.mdb` | `TbQUAT_ARCHIVIO` | lotto |
| 6 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 7 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 8 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | `TERN\TERN_BASI_ESTRATTE.mdb` | `TERN_Tb20_ARCHIVIO_BASI_1e2` | lotto |
| 9 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 10 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 11 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 12 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |

### QUERY (47)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `QUAT_LE_BASI_Vs10_N01_Base1-2_QUATERNE` |  | lotto |
| 2 | `Query1` |  | lotto |
| 3 | `Query2` |  | lotto |
| 4 | `Query3` |  | lotto |
| 5 | `Query4` |  | lotto |
| 6 | `Query5` |  | lotto |
| 7 | `QUERY___________________Viste___________________________________` |  | separatore |
| 8 | `TERN_AGGIORNA_N01_Codice_schedina_Archivio_non_Estratti` |  | lotto |
| 9 | `TERN_AGGIORNA_N0________AGGIORNAMENTO_TERNI_____________________` |  | separatore |
| 10 | `TERN_ESTRAI_N0___________ESTRAZIONE_TERNI_______________________` |  | separatore |
| 11 | `TERN_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 12 | `TERN_ESTRAI_VS02_N01_Codici_TerniNonEstratti_Anno_Corrente` |  | lotto |
| 13 | `TERN_ESTRAI_VS03_N01_BASI_1e2_Raggruppa_Codici` |  | lotto |
| 14 | `TERN_ESTRAI_VS03_N02_BASI_1e2_Calcola_Nro_Estratti` |  | lotto |
| 15 | `TERN_ESTRAI_VS03_N03_BASI_1e2_Transcodifica_Codici_Ambo-Terni` |  | lotto |
| 16 | `TERN_ESTRAI_VS03_N04_BASI_1e2_Non_Estratte` |  | lotto |
| 17 | `TERN_ESTRAI_VS05_N01_Codici_NonEstratti_2010_CampiIncrociati` |  | lotto |
| 18 | `TERN_LE_BASI_Vs10_N01_Base1-2_TERNI+TERNI_NonEstratti` |  | lotto |
| 19 | `TERN_RESET_N01_CAMPI_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 20 | `TERN_RESET_N0____________RESETTA_TERNI__________________________` |  | separatore |
| 21 | `TernArchNon_Vs100_N01_Controllo_CodiciTernNonEstr=Archivio_Terni` |  | lotto |
| 22 | `TernArchNon_VS10_N01_TERN_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 23 | `TernArchNonEstr_V0_________________Delete` |  | separatore |
| 24 | `TernArchNonEstr_Vd30_N01_CANCELLA_ARCHIVIO_TERNI_NON_ESTRATT_TMP` |  | temporaneo |
| 25 | `TernArchNonEstr_Vd30_N02_CANC_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 26 | `TernArchNonEstr_Vs10________________TerniArchiviNonEstratti` |  | separatore |
| 27 | `TernArchNonEstr_VS10_N04_TERN_ARCHIVIO_NON_ESTRATTI_Flag` |  | lotto |
| 28 | `TernArchNonEstr_VS30_N01_BaseAmbi_da_Estrarre` |  | lotto |
| 29 | `TernArchNonEstr_VS30_N02_TranscodBaseAmbi=TerniNonEstr` |  | lotto |
| 30 | `TernArchNonEstr_VS30_N03_TranscodBaseAmbi=Quaterne` |  | lotto |
| 31 | `TernArchNonEstr_VS31_______________BasiTerno1-2` |  | separatore |
| 32 | `TernArchNonEstr_VS31_N01_BasiTerno1-2_TerniNonEstratti` |  | lotto |
| 33 | `TernArchNonEstr_VS31_N02_BasiTerno1-2_` |  | lotto |
| 34 | `TernArchNonEstr_VUn00______________Union` |  | separatore |
| 35 | `TernArchNonEstr_VUn01_N01_Decodifica_Ambi_Terni_Non_Estratti` |  | lotto |
| 36 | `TernArchNonEstr_VUn03_N01_EstraiBasi_1-2TerniNonEstratti` |  | lotto |
| 37 | `TernIstruzV00________________AMBO_Istruzioni_Inizio___________` |  | separatore |
| 38 | `TernIstruzVs25_N01_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 39 | `TernIstruzVs25_N02_CANCELLA_TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 40 | `TernIstruzVs25_N02_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 41 | `TernIstruzVs25_N03_Accoda_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 42 | `TernIstruzVs25_N04_AGGIORNA_NroEstratti+RuoteEstratte_in_tmp` |  | temporaneo |
| 43 | `TernIstruzVs25_N05_AGGIORNA_DATI_in_archivio` |  | lotto |
| 44 | `TernIstruzVx9________________AMBO_Istruzione_fine__________` |  | separatore |
| 45 | `TernVs0_________________________Select` |  | separatore |
| 46 | `TernVS10_N01_ELENCO_TERNI_NON_ESTRATTI` |  | lotto |
| 47 | `x1_Transcodifica_Terni_NonEstratti=Basi` |  | lotto |

### FORM (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TERN_Frm01_S01_CODICI_TERNI_ESTRATTI` |  | lotto |
| 2 | `TERN_Frm02_S01_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 3 | `TERN_Frm25_S01_ARCHIVIO_NON_ESTRATTI` |  | lotto |

### MODULI (5)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Modulo1_AGGIORNA_CODICE_SCHEDINA` |  | servizio |
| 2 | `TERN_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1ESTR_2ESTR` |  | lotto |
| 3 | `TernArchNon_Mdl01_N01_COSTRUISCI_ID_TERN_NON_ESTR` |  | lotto |
| 4 | `TernMdl20_N01_AGGIORNA_DATI_IN_ARCHIVIO_TERNI_NON_ESTRATTI` |  | lotto |
| 5 | `UTIL_Nrx1003_n01_RECUPERO_PARAMETRI_TABELLA_OGGETTI` |  | servizio |

## TERN\TERN_BASI_ESTRATTE.mdb
Terni: basi estratte (di appoggio). 1,1 MB, modificato il 27/12/2026 20:15.

### TABELLE (2)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbAMB_PARAM` | 1 | lotto |
| 2 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | 4.003 | lotto |

### LINK (25)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 4 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 5 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 6 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 7 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 8 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 9 | `TbTERN____________________TABELLE_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 10 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 11 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 12 | `TbTERN_DATA_RICOSTRUZIONE` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_DATA_RICOSTRUZIONE` | lotto |
| 13 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 14 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 15 | `TbTERN_SCHEDINE_INTEGRALI` | `TERN\TERN_SCHEDINE_INTEGRALI.mdb` | `TbTERN_SCHEDINE_INTEGRALI` | lotto |
| 16 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 17 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |
| 18 | `GEST_PARAM` | `UTILTT\UTILTT.mdb` | `GEST_PARAM` | servizio |
| 19 | `GEST_PARAMETRI_LOTTO` | `UTILTT\UTILTT.mdb` | `GEST_PARAMETRI_LOTTO` | servizio |
| 20 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 21 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 22 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 23 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 24 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 25 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (25)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `ESEMPIO_N01_TERNI` |  | lotto |
| 2 | `Query1` |  | lotto |
| 3 | `Query2` |  | lotto |
| 4 | `TERN_AGGIORNA_N01_Codice_schedina_Archivio_non_Estratti` |  | lotto |
| 5 | `TERN_AGGIORNA_N0________AGGIORNAMENTO_TERNI_____________________` |  | separatore |
| 6 | `TERN_ESTRAI_N0___________ESTRAZIONE_TERNI_______________________` |  | separatore |
| 7 | `TERN_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 8 | `TERN_ESTRAI_VS01_N02_Codici_TerniNonEstratti_Giorno_Corrente` |  | lotto |
| 9 | `TERN_ESTRAI_VS02_N01_Codici_TerniNonEstratti_Anno_Corrente` |  | lotto |
| 10 | `TERN_ESTRAI_VS03_N01_BASI_1e2_Raggruppa_Codici` |  | lotto |
| 11 | `TERN_ESTRAI_VS03_N02_BASI_1e2_Calcola_Nro_Estratti` |  | lotto |
| 12 | `TERN_ESTRAI_VS03_N03_BASI_1e2_Transcodifica_Codici_Ambo-Terni` |  | lotto |
| 13 | `TERN_ESTRAI_VS03_N04_BASI_1e2_Non_Estratte` |  | lotto |
| 14 | `TERN_ESTRAI_VS05_N01_Codici_NonEstratti_2010_CampiIncrociati` |  | lotto |
| 15 | `TERN_RESET_N01_CAMPI_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 16 | `TERN_RESET_N02_CAMPI_AGG_ARCHIVIO_NON_ESTRATTI_Anno_corrente` |  | lotto |
| 17 | `TERN_RESET_N0____________RESETTA_TERNI__________________________` |  | separatore |
| 18 | `TERN_VS03_N02_Estrazione_Corrente_Basi_Terni` |  | lotto |
| 19 | `TernArchNonEstr_Vs00_______________EstraiBasi_1-2` |  | separatore |
| 20 | `TernArchNonEstr_VUn00_____________UnionEstraiBasi_1-2` |  | separatore |
| 21 | `TernArchNonEstr_VUn03_N01_EstraiBasi_1-2TerniNonEstratti` |  | lotto |
| 22 | `Terni_Vs01_________________________Terni` |  | separatore |
| 23 | `TERNI_Vs01_ESTRAZIONE_Anno_corrente` |  | lotto |
| 24 | `TerniVUn00_________________________Union` |  | separatore |
| 25 | `TernVUN02_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |

### MODULI (1)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TERN_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1ESTR_2ESTR` |  | lotto |

### MACRO (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TERN_Mcrx01_N01_CALCOLA_BASI_1-2_TERNI_PER_ANNO` |  | lotto |
| 2 | `TERN_Mcrx02_N01_CALCOLA_BASI_1-2_TERNI_Estrazione_corrente` |  | lotto |

## TERN\TERN_CODICI.MDB
Terni: codici (id_tern). 159,1 MB, modificato il 27/12/2026 20:22.

### TABELLE (2)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbTERN_CODICI` | 777.260 | lotto |
| 2 | `TbTERN_CODICI_NON_ESTRATTI` | 777.260 | lotto |

### LINK (5)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 2 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 3 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 4 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 5 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |

### QUERY (11)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TerArchNonEstr_V0_________________Delete` |  | separatore |
| 2 | `TerArchNonEstr_Vd30_N02_CANC_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 3 | `Tern_VD0________________________Delete` |  | separatore |
| 4 | `Tern_VD10_N01_CANCELLA_TERNI_TMP` |  | temporaneo |
| 5 | `Tern_VD30_N01_CANCELLA_ARCHIVIO_TERNI_NON_ESTRATTI_TMP` |  | temporaneo |
| 6 | `Tern_VD30_N02_CANCELLA_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 7 | `TernCodici_Vd01_N01_ELIMINA_TUTTI_I_CODICI_TERNI` |  | lotto |
| 8 | `TernCodici_Vd01_N02_ELIMINA_TUTTI_I_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 9 | `TernCodici_Vd0____________________Delete` |  | separatore |
| 10 | `TernCodici_Vs100_N01_Controllo_CodiciTerno=Archivio_Terni` |  | lotto |
| 11 | `TernVS90_N01_transcodifica_DATI_ORDINATI=CODICI=ARCHIVIO_TERNI` |  | lotto |

## TERN\TERN_LE_BASI.mdb
Terni: basi. 2,2 MB, modificato il 27/12/2026 20:15.

### TABELLE (3)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbAMB_PARAM` | 1 | lotto |
| 2 | `TbQUAD____________________QUADERNE______________________________` | 0 | separatore |
| 3 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | 3.916 | lotto |

### LINK (29)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 4 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 5 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 6 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 7 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 8 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 9 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 10 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 11 | `TbTERN____________________TABELLE_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 12 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 13 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 14 | `TbTERN_DATA_RICOSTRUZIONE` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_DATA_RICOSTRUZIONE` | lotto |
| 15 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 16 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 17 | `TbTERN_SCHEDINE_INTEGRALI` | `TERN\TERN_SCHEDINE_INTEGRALI.mdb` | `TbTERN_SCHEDINE_INTEGRALI` | lotto |
| 18 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 19 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |
| 20 | `GEST_PARAM` | `UTILTT\UTILTT.mdb` | `GEST_PARAM` | servizio |
| 21 | `GEST_PARAMETRI_LOTTO` | `UTILTT\UTILTT.mdb` | `GEST_PARAMETRI_LOTTO` | servizio |
| 22 | `GEST_Tb01_N01_PARAM_OGGETTI` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI` | servizio |
| 23 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | `UTILTT\UTILTT.mdb` | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | temporaneo |
| 24 | `GEST_UTIL_ATTIVITA` | `UTILTT\UTILTT.mdb` | `GEST_UTIL_ATTIVITA` | servizio |
| 25 | `GESTtb10_CERCA_OGGETTI` | `UTILTT\UTILTT.mdb` | `GESTtb10_CERCA_OGGETTI` | servizio |
| 26 | `UTIL_Tb00_______________________UTILITA_________________________` | `UTILTT\UTILTT.mdb` | `UTIL_Tb00_______________________UTILITA________________________` | separatore |
| 27 | `UTIL_Tb02_ATTIVITA` | `UTILTT\UTILTT.mdb` | `UTIL_Tb02_ATTIVITA` | servizio |
| 28 | `UTIL_Tb10_PARAM_LOTTO` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO` | servizio |
| 29 | `UTIL_Tb10_PARAM_LOTTO_TMP` | `UTILTT\UTILTT.mdb` | `UTIL_Tb10_PARAM_LOTTO_TMP` | temporaneo |

### QUERY (50)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AMB_V0__________________Viste_Ambo______________________________` |  | separatore |
| 2 | `AmbVS20_N01_ELENCO_AMBI_NON_ESTRATTI` |  | lotto |
| 3 | `AmbVS20_N01_ELENCO_AMBI_NON_ESTRATTI_=>Base1` |  | lotto |
| 4 | `ESEMPI_____________________________` |  | separatore |
| 5 | `ESEMPIO_N01_TERNI` |  | lotto |
| 6 | `ESEMPIO_N02_TERNI` |  | lotto |
| 7 | `GESTVs02_n01_DATE_ESTRAZIONI` |  | lotto |
| 8 | `QuadVS40_N01_QUATERNE_ESTRATTE_GESTIONE_Anno_Corrente` |  | lotto |
| 9 | `QuadVS41_N02_QUATERNE_Raggruppa_BASI_1` |  | lotto |
| 10 | `QuadVUN02_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 11 | `Query1` |  | lotto |
| 12 | `Query3_TENI_NonEstratti_BASI_1e2_Sortite` |  | lotto |
| 13 | `Query_____________________________` |  | separatore |
| 14 | `TERN_AGGIORNA_N01_Codice_schedina_Archivio_non_Estratti` |  | lotto |
| 15 | `TERN_AGGIORNA_N0________AGGIORNAMENTO_TERNI_____________________` |  | separatore |
| 16 | `TERN_AGGORNA_VUp01_N01_CODICE_ID_AMB_ID_TERN` |  | lotto |
| 17 | `TERN_ESTRAI_N0___________ESTRAZIONE_TERNI_______________________` |  | separatore |
| 18 | `TERN_ESTRAI_Vs01_N01_Estrazione_DATA_ANNO_MESE_Corrente` |  | lotto |
| 19 | `TERN_ESTRAI_VS01_N02_Codici_TerniNonEstratti_Giorno_Corrente` |  | lotto |
| 20 | `TERN_ESTRAI_VS02_N01_Codici_TerniNonEstratti_Anno_Corrente` |  | lotto |
| 21 | `TERN_ESTRAI_VS03_N01_BASI_1e2_Raggruppa_Codici` |  | lotto |
| 22 | `TERN_ESTRAI_VS03_N02_BASI_1e2_Calcola_Nro_Estratti` |  | lotto |
| 23 | `TERN_ESTRAI_VS03_N03_BASI_1e2_Transcodifica_Codici_Ambo-Terni` |  | lotto |
| 24 | `TERN_ESTRAI_VS03_N04_BASI_1e2_Non_Estratte` |  | lotto |
| 25 | `TERN_ESTRAI_VS05_N01_Codici_NonEstratti_2010_CampiIncrociati` |  | lotto |
| 26 | `TERN_ESTRAI_VS10_N01_TUTTE_LE_BASI` |  | lotto |
| 27 | `TERN_ESTRAI_VS10_N01_TUTTE_LE_BASI_TMP` |  | temporaneo |
| 28 | `TERN_ESTRAI_VS10_N02_ESTRAZIONE_Corrente` |  | lotto |
| 29 | `TERN_ESTRAI_VS10_N03_ESTRAZIONE_Anno_corrente` |  | lotto |
| 30 | `TERN_ESTRAI_VS10_N04_ESTRAZIONE_base=0` |  | lotto |
| 31 | `TERN_LE_BASI_` |  | lotto |
| 32 | `TERN_LE_BASI_V0___________VISTE_________________________________` |  | separatore |
| 33 | `TERN_LE_BASI_Vs00_________Select` |  | separatore |
| 34 | `TERN_LE_BASI_Vs02_N01_LE_BASI_TERNO_ESTRATTE_AnnoCorrente` |  | lotto |
| 35 | `TERN_LE_BASI_Vs02_N02_TERNONonESTR=BASI_1_2_AnnoCorrente=True` |  | lotto |
| 36 | `TERN_LE_BASI_Vs03_N01_LE_BASI_TERNO_non_ESTRATTE_AnnoCorrente` |  | lotto |
| 37 | `TERN_LE_BASI_Vs03_N02_TERNONonESTR=BASI_1_2_AnnoCorrente=False` |  | lotto |
| 38 | `TERN_LE_BASI_Vs10_N01_Controllo_ID_AMB` |  | lotto |
| 39 | `TERN_LE_BASI_VUp00________Update` |  | separatore |
| 40 | `TERN_LE_BASI_VUp10_N04_Aggiorna_Basi_Estratte` |  | lotto |
| 41 | `TERN_LE_BASI_VUp10_N05_Aggiorna_Basi_NON_Estratte` |  | lotto |
| 42 | `TERN_RESET_N01_CAMPI_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 43 | `TERN_RESET_N02_CAMPI_AGG_ARCHIVIO_NON_ESTRATTI_Anno_corrente` |  | lotto |
| 44 | `TERN_RESET_N0____________RESETTA_TERNI__________________________` |  | separatore |
| 45 | `TERN_V00________________TERNI_VISTE` |  | separatore |
| 46 | `TERN_VS03_N02_ESTRAZIONE_Corrente_Basi_Terni` |  | lotto |
| 47 | `TERNI_N01_ESTRAZIONE_Anno_corrente` |  | lotto |
| 48 | `TERNI_N02_ESTRAZIONE_Anno_corrente_Basi_1e2` |  | lotto |
| 49 | `TERNI_N03_ESTRAZIONE_Anno_Corrente_BasiNonEstr` |  | lotto |
| 50 | `TernVUN02_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |

### FORM (22)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AMB_Frm00__________________AMBI_________________________________` |  | separatore |
| 2 | `AMB_Frm25_S01_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 3 | `AMB_Frm25_S02_CODICI_AMBI_NON_ESTRATTI` |  | lotto |
| 4 | `Maschera1` |  | lotto |
| 5 | `Maschera3` |  | lotto |
| 6 | `TERN_LE_BASI_Frm01_M00_PROGETTO_BASI_TERNO_GEST` |  | lotto |
| 7 | `TERN_LE_BASI_Frm01_M01_PROGETTO_BASI_TERNO` |  | lotto |
| 8 | `TERN_LE_BASI_Frm01_S01_TERNI_TUTTE_LE_BASI` |  | lotto |
| 9 | `TERN_LE_BASI_Frm01_S01_TERNI_TUTTE_LE_BASI_TMP` |  | temporaneo |
| 10 | `TERN_LE_BASI_Frm02_S00_MASTER_SCH01_SCH02_Le_basiCorrenti` |  | lotto |
| 11 | `TERN_LE_BASI_Frm02_S01_TERNI_ESTRATTI_ANNO_CORRENTE` |  | lotto |
| 12 | `TERN_LE_BASI_Frm02_S02_TERNI_ESTRATTI_GIORNO_CORRENTE` |  | lotto |
| 13 | `TERN_LE_BASI_Frm02_S03_MASTER_SCH01_SCH02_Basi_Non_estratte` |  | lotto |
| 14 | `TERN_LE_BASI_Frm02_S04_BASI_TERNO_ANNO_CORRENTE_Non_estratte` |  | lotto |
| 15 | `TERN_LE_BASI_Frm02_S04_TERNI_NON_ESTRATTI_base=0_2` |  | lotto |
| 16 | `TERN_LE_BASI_Frm02_S05_TERNI_BASI_NON_ESTRATTE_Collegati` |  | lotto |
| 17 | `TERN_LE_BASI_Frm09_M01_GRUPPO_Terni` |  | lotto |
| 18 | `TERN_LE_BASI_Frm10_M01_LE_BASI_TERNO_Estr` |  | lotto |
| 19 | `TERN_LE_BASI_Frm10_S01_ElencoBasiTerno_Estr` |  | lotto |
| 20 | `TERN_LE_BASI_Frm11_M01_LE_BASI_TERNO_NonEstr` |  | lotto |
| 21 | `TERN_LE_BASI_Frm11_S01_ElencoBasiTerno_NonEstr` |  | lotto |
| 22 | `TERN_LE_BASI_Frm_00________LE_BASI______________________________` |  | separatore |

### MODULI (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `Modulo1_nuovo_calcolo` |  | servizio |
| 2 | `TERN_Mdl19_N01_AGGIORNA_ARCHIVIO_BASI-1ESTR_2ESTR` |  | lotto |

### MACRO (3)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `TERN_Mcrx01_N01_CALCOLA_BASI_1-2_TERNI_PER_ANNO` |  | lotto |
| 2 | `TERN_Mcrx02_N01_CALCOLA_BASI_1-2_TERNI_Estrazione_corrente` |  | lotto |
| 3 | `TERN_Mcrx10_N01_RESET_BASI_1-2_TERNI` |  | lotto |

## TERN\TERN_SCHEDINE_INTEGRALI.mdb
Terni: schedine integrali (di appoggio). 2,0 MB, modificato il 27/12/2026 20:20.

### TABELLE (3)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `TbAMB_SCHEDINE_INTEGRALI_TMP` | 0 | temporaneo |
| 2 | `TbTERN_GIOCATE` | 10 | lotto |
| 3 | `TbTERN_SCHEDINE_INTEGRALI` | 17.326 | lotto |

## TMP\TMP.mdb
Tabelle temporanee. 3,1 MB, modificato il 27/12/2026 21:21.

### TABELLE (34)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `10ELTT_____________________WIN_________________________________` | 0 | separatore |
| 2 | `10ELTT_Tb01_ARCHIVIO_TMP` | 0 | temporaneo |
| 3 | `10ELTT_Tb02_ARCHIVIO_AMBO_TMP` | 0 | temporaneo |
| 4 | `10ELTT_Tb03_ARCHIVIO_TERNO_TMP` | 0 | temporaneo |
| 5 | `10ELTT_Tb20_SCHEDINA_AMBO_TMP` | 0 | temporaneo |
| 6 | `Agg_____________________AGGIORNAMENTI__________________________` | 0 | separatore |
| 7 | `Agg_Tb01_TbAMB_ARCHIVIO_TMP` | 0 | temporaneo |
| 8 | `Agg_Tb02_AMB_CODICI_TMP` | 0 | temporaneo |
| 9 | `Agg_Tb03_TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | 0 | temporaneo |
| 10 | `Agg_Tb04_TbAMB_CODICI_NON_ESTRATTI_TMP` | 0 | temporaneo |
| 11 | `Agg_Tb05_TbTERN_ARCHIVIO_TMP` | 0 | temporaneo |
| 12 | `Agg_Tb06_TbTERN_CODICI_TMP` | 0 | temporaneo |
| 13 | `Agg_Tb07_TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | 0 | temporaneo |
| 14 | `Agg_Tb08_TbTERN_CODICI_NON_ESTRATTI_TMP` | 0 | temporaneo |
| 15 | `Agg_Tb09_TbQUAT_ARCHIVIO_TMP` | 0 | temporaneo |
| 16 | `Agg_Tb10_QUAT_CODICI_TMP` | 0 | temporaneo |
| 17 | `Agg_Tb13_DATI_TMP` | 0 | temporaneo |
| 18 | `Agg_Tb14_TbDATI_ORDINATI_TMP` | 0 | temporaneo |
| 19 | `PARAMETRI_______________Parametri_TMP___________________________` | 1 | separatore |
| 20 | `PARAMETRI_TB01_BASI_1-2-3-4-5` | 1 | servizio |
| 21 | `QUAT_Tb21_PARAMETRI_BASI_1e2_TMP` | 0 | temporaneo |
| 22 | `SCHED_Tb00_______________SCHEDINE_______________________________` | 0 | separatore |
| 23 | `SCHED_Tb03_SCHEDINE_RECORD_TMP` | 0 | temporaneo |
| 24 | `TbAMB__________________AMBI_TMP_________________________________` | 1 | separatore |
| 25 | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | 110 | temporaneo |
| 26 | `TbAMB_ARCHIVIO_TMP` | 970 | temporaneo |
| 27 | `TbQUAT___________________QUATERNE_TMP___________________________` | 1 | separatore |
| 28 | `TbQUAT_CODICI_TMP` | 0 | temporaneo |
| 29 | `TbQUAT_PARAM_TMP` | 1 | temporaneo |
| 30 | `TbQUAT_TMP` | 55 | temporaneo |
| 31 | `TbTERN____________________TERNI_TMP_____________________________` | 1 | separatore |
| 32 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | 110 | temporaneo |
| 33 | `TbTERN_SCHEDINE_INTEGRALI_TMP` | 1 | temporaneo |
| 34 | `TbTERN_TMP` | 110 | temporaneo |

### QUERY (26)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `10ELTT_V00______________SCHEDINE_VISTE__________________________` |  | separatore |
| 2 | `10ELTT_Vd0______________Delete` |  | separatore |
| 3 | `10ELTT_VDl01_N01_CANCELLA_Tb02_ARCHIVIO_AMBO_TMP` |  | temporaneo |
| 4 | `10ELTT_VDl01_N01_CANCELLA_TMP` |  | temporaneo |
| 5 | `10ELTT_VDl03_N01_CANCELLA_Tb03_ARCHIVIO_TERNI_TMP` |  | temporaneo |
| 6 | `10ELTT_VDl20_N05_CANCELLA_SCHEDINA_AMBO_TMP` |  | temporaneo |
| 7 | `Agg_Vd0______________Delete` |  | separatore |
| 8 | `Agg_VDel01_N02_Cancella_in_Tb01_TbAMB_ARCHIVIO_TMP` |  | temporaneo |
| 9 | `Agg_VDel02_N02_Cancella_in_Tb01_CODICI_TMP` |  | temporaneo |
| 10 | `Agg_VDel03_N02_Cancella_in_TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 11 | `Agg_VDel04_N02_Cancella_in_TbAMB_CODICI_NON_ESTRATTI_TMP` |  | temporaneo |
| 12 | `Agg_VDel05_N02_Cancella_in_Tb05_TbTERN_ARCHIVIO_TMP` |  | temporaneo |
| 13 | `Agg_VDel06_N02_Cancella_in_Tb06_TbTERN_CODICI_TMP` |  | temporaneo |
| 14 | `Agg_VDel07_N02_Cancella_in_TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 15 | `Agg_VDel08_N02_Cancella_in_TbTERN_CODICI_NON_ESTRATTI_TMP` |  | temporaneo |
| 16 | `Agg_VDel09_N02_Cancella_in_TbQUAT_ARCHIVIO_TMP` |  | temporaneo |
| 17 | `Agg_VDel10_N02_Cancella_in_Tb10_QUAT_CODICI_TMP` |  | temporaneo |
| 18 | `Agg_VDel13_N02_Cancella_in_Tb13_DATI_TMP` |  | temporaneo |
| 19 | `CANCELLA__________________________________________________` |  | separatore |
| 20 | `CANCELLA_N01_AMBI_ARCHIVIO_TMP` |  | temporaneo |
| 21 | `CANCELLA_N01_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 22 | `CANCELLA_N02_TERNI_TMP` |  | temporaneo |
| 23 | `CANCELLA_N03_TERNI_NON_ESTRATTI_TMP` |  | temporaneo |
| 24 | `CANCELLA_N04_QUATERNE_TMP` |  | temporaneo |
| 25 | `Sched_V00______________SCHEDINE_VISTE___________________________` |  | separatore |
| 26 | `Sched_VDel03_N01_Cancella_SCHEDINE_RECORD_TMP` |  | temporaneo |

### MACRO (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `CANCELLA_TMP` |  | temporaneo |
| 2 | `Compatta_Database` |  | lotto |

## UFF\MDB\08_UFF_DATI.mdb
Archivio ufficiale (in costruzione). 8,0 MB, modificato il 27/12/2026 21:54.

### TABELLE (3)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `P08_UFF_TB01_ESTRAZIONI` | 77.726 | lotto |
| 2 | `P08_UFF_TB02_SCARICHI` | 1 | lotto |
| 3 | `P08_UFF_TB51_DEF_RUOTE` | 11 | lotto |

## UFF\MDB\08_UFF_GE_NUOVO.mdb
Gestore dell'archivio ufficiale (in costruzione). 0,3 MB, modificato il 27/12/2026 20:21.

### LINK (4)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 2 | `P08_UFF_TB01_ESTRAZIONI` | `UFF\MDB\08_UFF_DATI.mdb` | `P08_UFF_TB01_ESTRAZIONI` | lotto |
| 3 | `P08_UFF_TB02_SCARICHI` | `UFF\MDB\08_UFF_DATI.mdb` | `P08_UFF_TB02_SCARICHI` | lotto |
| 4 | `P08_UFF_TB51_DEF_RUOTE` | `UFF\MDB\08_UFF_DATI.mdb` | `P08_UFF_TB51_DEF_RUOTE` | lotto |

### QUERY (12)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `P08_UFF_TB01_QrySlc_01_QUADRO` |  | lotto |
| 2 | `P08_UFF_TB01_QrySlc_02_CONCORSO` |  | lotto |
| 3 | `P08_UFF_TB01_QrySlc_03_CERCA` |  | lotto |
| 4 | `P08_UFF_TB01_QrySlc_04_NUMERI` |  | lotto |
| 5 | `P08_UFF_TB01_QrySlc_05_FREQUENZA` |  | lotto |
| 6 | `P08_UFF_TB01_QrySlc_10_GIORNI` |  | lotto |
| 7 | `P08_UFF_TB01_QrySlc_11_ANNI` |  | lotto |
| 8 | `P08_UFF_TB01_QrySlc_12_INCOMPLETI` |  | lotto |
| 9 | `P08_UFF_TB01_QrySlc_13_NON_VALIDE` |  | lotto |
| 10 | `P08_UFF_TB01_QrySlc_14_CONTRO_LOTTO` |  | lotto |
| 11 | `P08_UFF_TB01_QrySlc_15_SOLO_LOTTO` |  | lotto |
| 12 | `P08_UFF_TB02_QrySlc_01_SCARICHI` |  | lotto |

### FORM (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `P08_UFF_TB01_Frm_01_QUADRO` |  | lotto |
| 2 | `P08_UFF_TB01_Frm_02_CONCORSO` |  | lotto |

### MODULI (2)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `P08_UFF_TB00_Mdl_01_SCARICO` |  | lotto |
| 2 | `P08_UFF_TB00_Mdl_02_GESTIONE` |  | lotto |

## UTILTT\UTILTT.mdb
Menu, parametri e oggetti di servizio. 5,7 MB, modificato il 27/12/2026 21:54.

### TABELLE (21)
| N. | Nome | Righe | Tipo |
|---|---|---|---|
| 1 | `GEST_____________________GESTIONI_______________________________` | 0 | separatore |
| 2 | `GEST____________________PARAMETRI______________________________` | 0 | separatore |
| 3 | `GEST_ATTIVITA` | 45 | servizio |
| 4 | `GEST_MENU` | 199 | servizio |
| 5 | `GEST_MENU_COMANDI` | 1 | servizio |
| 6 | `GEST_OGGETTI` | 52 | servizio |
| 7 | `GEST_OGGETTI_2` | 49 | servizio |
| 8 | `GEST_OGGETTI_TMP` | 20 | temporaneo |
| 9 | `GEST_PARAM` | 1 | servizio |
| 10 | `GEST_PARAM_GEN____________PARAMETRI_____________________________` | 1 | separatore |
| 11 | `GEST_PARAM_OGGETTI` | 0 | servizio |
| 12 | `GEST_PARAM_OGGETTI_TMP` | 20 | temporaneo |
| 13 | `GEST_PARAMETRI_LOTTO` | 1 | servizio |
| 14 | `GEST_Tb01_N01_PARAM_OGGETTI` | 686 | servizio |
| 15 | `GEST_Tb01_N01_PARAM_OGGETTI_TMP` | 1 | temporaneo |
| 16 | `GEST_UTIL_ATTIVITA` | 45 | servizio |
| 17 | `GESTtb10_CERCA_OGGETTI` | 5 | servizio |
| 18 | `UTIL_Tb00_______________________UTILITA________________________` | 0 | separatore |
| 19 | `UTIL_Tb02_ATTIVITA` | 79 | servizio |
| 20 | `UTIL_Tb10_PARAM_LOTTO` | 1 | servizio |
| 21 | `UTIL_Tb10_PARAM_LOTTO_TMP` | 1 | temporaneo |

### LINK (39)
| N. | Tabella | Database di origine | Tabella di origine | Tipo |
|---|---|---|---|---|
| 1 | `TbAMB____________________AMBI___________________________________` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB____________________AMBI___________________________________` | separatore |
| 2 | `TbAMB_ARCHIVIO` | `AMB\AMB_ARCHIVI.mdb` | `TbAMB_ARCHIVIO` | lotto |
| 3 | `TbAMB_ARCHIVIO_NON_ESTRATTI` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI` | lotto |
| 4 | `TbAMB_DATA_RICOSTRUZIONE` | `AMB\AMB_ARCHIVI_NON_ESTRATTI.mdb` | `TbAMB_DATA_RICOSTRUZIONE` | lotto |
| 5 | `TbAMB_CODICI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI` | lotto |
| 6 | `TbAMB_CODICI_NON_ESTRATTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_NON_ESTRATTI` | lotto |
| 7 | `TbAMB_CODICI_SALV` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_SALV` | lotto |
| 8 | `TbAMB_CODICI_TUTTI` | `AMB\AMB_CODICI.mdb` | `TbAMB_CODICI_TUTTI` | lotto |
| 9 | `TbAMB_FLAG_GIOC` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_GIOC` | lotto |
| 10 | `TbAMB_FLAG_GIOC_DATE` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_GIOC_DATE` | lotto |
| 11 | `TbAMB_FLAG_SCEL` | `AMB\AMB_FLAG.mdb` | `TbAMB_FLAG_SCEL` | lotto |
| 12 | `DF________________________Definizioni Tabelle` | `DATI\DATI.mdb` | `DF________________________Definizioni Tabelle` | separatore |
| 13 | `DF_CALEND` | `DATI\DATI.mdb` | `DF_CALEND` | definizione |
| 14 | `DF_CODICE` | `DATI\DATI.mdb` | `DF_CODICE` | definizione |
| 15 | `DF_ESTRAZ` | `DATI\DATI.mdb` | `DF_ESTRAZ` | definizione |
| 16 | `DF_GIOCATE` | `DATI\DATI.mdb` | `DF_GIOCATE` | definizione |
| 17 | `DF_GRUPP_SCH` | `DATI\DATI.mdb` | `DF_GRUPP_SCH` | definizione |
| 18 | `DF_PARAMETRI` | `DATI\DATI.mdb` | `DF_PARAMETRI` | definizione |
| 19 | `DF_PREMI` | `DATI\DATI.mdb` | `DF_PREMI` | definizione |
| 20 | `DF_RUOTE` | `DATI\DATI.mdb` | `DF_RUOTE` | definizione |
| 21 | `DF_TABELLONE_DI_GIOCO` | `DATI\DATI.mdb` | `DF_TABELLONE_DI_GIOCO` | definizione |
| 22 | `TbDAT0___________________ARCHIVI______________________________1` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 23 | `TbDAT0___________________ARCHIVI________________________________` | `DATI\DATI.mdb` | `TbDAT0___________________ARCHIVI________________________________` | separatore |
| 24 | `TbDATI` | `DATI\DATI.mdb` | `TbDATI` | lotto |
| 25 | `TbDATI_MENU` | `DATI\DATI.mdb` | `TbDATI_MENU` | lotto |
| 26 | `TbDATI_ORDINATI` | `DATI\DATI.mdb` | `TbDATI_ORDINATI` | lotto |
| 27 | `TbDATI_ORDINATI_TMP` | `DATI\DATI.mdb` | `TbDATI_ORDINATI_TMP` | temporaneo |
| 28 | `TbDATI_TMP` | `DATI\DATI.mdb` | `TbDATI_TMP` | temporaneo |
| 29 | `TbTERN____________________TERNI_______________________________` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN____________________TERNI_______________________________` | separatore |
| 30 | `TbTERN_ARCHIVIO` | `TERN\TERN_ARCHIVI.mdb` | `TbTERN_ARCHIVIO` | lotto |
| 31 | `TbTERN_ARCHIVIO_NON_ESTRATTI` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI` | lotto |
| 32 | `TbTERN_DATA_RICOSTRUZIONE` | `TERN\TERN_ARCHIVIO_NON_ESTRATTI.mdb` | `TbTERN_DATA_RICOSTRUZIONE` | lotto |
| 33 | `TERN_Tb20_ARCHIVIO_BASI_1e2` | `TERN\TERN_BASI_ESTRATTE.mdb` | `TERN_Tb20_ARCHIVIO_BASI_1e2` | lotto |
| 34 | `TbTERN_CODICI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI` | lotto |
| 35 | `TbTERN_CODICI_NON_ESTRATTI` | `TERN\TERN_CODICI.MDB` | `TbTERN_CODICI_NON_ESTRATTI` | lotto |
| 36 | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 37 | `TbAMB_ARCHIVIO_TMP` | `TMP\TMP.mdb` | `TbAMB_ARCHIVIO_TMP` | temporaneo |
| 38 | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | `TMP\TMP.mdb` | `TbTERN_ARCHIVIO_NON_ESTRATTI_TMP` | temporaneo |
| 39 | `TbTERN_TMP` | `TMP\TMP.mdb` | `TbTERN_TMP` | temporaneo |

### QUERY (194)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `A_ANNO` |  | lotto |
| 2 | `A_individuo_ID` |  | lotto |
| 3 | `a_Query1_ESTRAZIONE` |  | lotto |
| 4 | `ACCODA_V0_______________VISTE___________________________________` |  | separatore |
| 5 | `Amb0_______________AMBO_VISTE_________________________________` |  | separatore |
| 6 | `Amb_VD01_N01_CANCELLA_AMBI_TMP` |  | temporaneo |
| 7 | `AmbArchNonEstr_Vd0_______________Delete` |  | separatore |
| 8 | `AmbArchNonEstr_VD30_N01_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 9 | `AmbArchNonEstr_VI01_N01_ACCODA_Codici_Ambi_nonEstr_in_Archivio` |  | lotto |
| 10 | `AmbIstruzV00________________AMBO_Istruzioni_Inizio___________` |  | separatore |
| 11 | `AmbIstruzVs25_N01_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 12 | `AmbIstruzVs25_N02_CANCELLA_TbAMB_ARCHIVIO_NON_ESTRATTI_TMP` |  | temporaneo |
| 13 | `AmbIstruzVs25_N02_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 14 | `AmbIstruzVs25_N03_Accoda_ESTRAZIONI_DALLA_DATA_DI_RICOSTRUZIONE` |  | lotto |
| 15 | `AmbIstruzVs25_N04_AGGIORNA_NroEstratti+RuoteEstratte_in_tmp` |  | temporaneo |
| 16 | `AmbIstruzVs25_N05_AGGIORNA_DATI_in_archivio` |  | lotto |
| 17 | `AmbIstruzVx9________________AMBO_Istruzione_fine__________` |  | separatore |
| 18 | `AmbVD02_N01_CANCELLA_CODICI_AMBI` |  | lotto |
| 19 | `AmbVD04_N01_CANCELLA_CODICI_AMBI_NON_ESTRATTI` |  | lotto |
| 20 | `AmbVD30_N01_CANCELLA_CODICI_SCELTI` |  | lotto |
| 21 | `AmbVI01_N01_ACCODA_CODICI_AMBI_Parametrica` |  | lotto |
| 22 | `AmbVI01_N01_ACCODA_TUTTI_I_CODICI_AMBI` |  | lotto |
| 23 | `AmbVI01_N02_ACCODA_CODICI_AMBI_in_Tmp` |  | temporaneo |
| 24 | `AmbVI02_N02_ACCODA_NUOVI_CODICI_AMBO` |  | lotto |
| 25 | `AmbVs01_N01_ESTRAZIONE_DI_TUTTI_GLI_AMBI` |  | lotto |
| 26 | `AmbVS01_N01_Tabella_CODICI_CONTA_NRO_ESTR` |  | lotto |
| 27 | `AmbVS02_N01_Tabella_CODICI_RAGGRUPPA_RUOTE` |  | lotto |
| 28 | `AmbVS02_N02_TbAMB_CODICI=TbAMB_TMP_CONTA_NRO_ESTRATTI_E_RUOTE` |  | temporaneo |
| 29 | `AmbVS03_N01_VISUALIZZA_PARAMETRI_AMBO` |  | lotto |
| 30 | `AmbVS04_N01_ELENCO_GRUPPO_RUOTE_AMBO_CODICI` |  | lotto |
| 31 | `AmbVS04_N01_ELENCO_GRUPPO_RUOTE_AMBO_CODICI_Ambi_non_estratti` |  | lotto |
| 32 | `AmbVS04_N01_ESTRAZIONE_ARCHIVIO_AMBI` |  | lotto |
| 33 | `AmbVS04_N01_VISUALIZZA_AMBI_NON_ESTRATTI_TMP` |  | temporaneo |
| 34 | `AmbVS04_N01_VISUALIZZA_AMBI_TMP` |  | temporaneo |
| 35 | `AmbVS04_N02_CONTA_NRO_ESTR_TMP_nw_totalizza` |  | temporaneo |
| 36 | `AmbVS04_N02_RAGGRUPPA_NRO_ESTRATTI_da_codici=TMP` |  | temporaneo |
| 37 | `AmbVS04_N03_CONTA_NRO_ESTRATTI_da_codici_in_TMP` |  | temporaneo |
| 38 | `AmbVS05_N01_CONTA_NRO_RUOTE_in_AMBI_TMP` |  | temporaneo |
| 39 | `AmbVS05_N02_CONTA_NRO_RUOTE_Ambi_non_estratti_in_AMBI_TMP` |  | temporaneo |
| 40 | `AmbVS05_N02_ELENCO_AMBI_CON_PARAMETRI` |  | lotto |
| 41 | `AmbVS05_N02_RAGGRUPPA_RUOTE_in_AMB_TMP` |  | temporaneo |
| 42 | `AmbVS05_N03_RAGGRUPPA_RUOTE_in_AMBI_NON_ESTRATTI_TMP` |  | temporaneo |
| 43 | `AmbVS20_N01_ELENCO_AMBI_NON_ESTRATTI` |  | lotto |
| 44 | `AmbVUN02_N01_ELENCO_AMBI_CON_PARAMETRI` |  | lotto |
| 45 | `AmbVUN03_N01_ESTRAZIONE_DI_TUTTI_GLI_AMBI` |  | lotto |
| 46 | `AmbVUP02_N03_AGGIORNA_FLAG_ESTRATTI_in_ARCHIVIO=false` |  | lotto |
| 47 | `AmbVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True` |  | lotto |
| 48 | `AmbVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True_corrente` |  | lotto |
| 49 | `AmbVUP03_N01_AGGIORNA_ESTRAZIONE_in_AMBO_ARCHIVIO_corrente` |  | lotto |
| 50 | `AmbVUP03_N01_RESET_campi_NroESTR_RuoteESTR_EstrFLAG` |  | lotto |
| 51 | `AmbVUP04_N01_RESET_campi_AMBI_NON_ESTRATTI` |  | lotto |
| 52 | `AmbVUP04_N02_RESET_campi_AMBI_TMP` |  | temporaneo |
| 53 | `CANCELLA________________________________________________________` |  | separatore |
| 54 | `CANCELLA_DATI_in_PARAMETRI_OGGETTI_TMP` |  | temporaneo |
| 55 | `CONTA___________________________________________________________` |  | separatore |
| 56 | `DATIVs0____________Select` |  | separatore |
| 57 | `DatiVS30_N03_DF_TIPO_RUOTA` |  | lotto |
| 58 | `ESEMPI_V0___________Esempi_Viste________________________________` |  | separatore |
| 59 | `ESEMPIO_Vs01` |  | lotto |
| 60 | `GEST_V00_________GESTIONE_OGGETTI_DATABASE______________________` |  | separatore |
| 61 | `GEST_VS01_N01_OGGETTI_DATABASE` |  | servizio |
| 62 | `GESTIONE________________GESTIONE_OGGETTI________________________` |  | separatore |
| 63 | `GESTIONE_Vs00001_N01_OGGETTI_FORM_GESTIONI` |  | lotto |
| 64 | `GESTIONE_Vs30000_N01_OGGETTI_LOTTO_ARCHIVI_AMBO` |  | lotto |
| 65 | `GESTIONE_Vs30000_N02_OGGETTI_LOTTO_ARCHIVI_AMBO_NON_ESTRATTI` |  | lotto |
| 66 | `GESTIONE_Vs30001_N01_OGGETTI_LOTTO_DATI` |  | lotto |
| 67 | `GESTIONE_Vs30001_N01_OGGETTI_LOTTO_DATI_COMANDO?` |  | lotto |
| 68 | `GESTIONE_Vs30002_N01_OGGETTI_LOTTO_ARCHIVI_AMBO_TERNO_QUADERNA` |  | lotto |
| 69 | `GESTIONE_Vs30500_N01_OGGETTI_LOTTO_ARCHIVI_TERNO` |  | lotto |
| 70 | `GESTIONE_Vs30501_N02_OGGETTI_LOTTO_ARCHIVI_TERNO_NON_ESTRATTI` |  | lotto |
| 71 | `GESTIONE_Vs30600_N01_OGGETTI_LOTTO_ARCHIVI_QUADERNE` |  | lotto |
| 72 | `GESTIONE_Vs40001_N01_OGGETTI_TRIBUTI_ATTIVITA` |  | lotto |
| 73 | `GESTIONE_Vs40002_N01_OGGETTI_TRIBUTI_COMUNE` |  | lotto |
| 74 | `GESTIONE_Vs40003_N01_OGGETTI_TRIBUTI_ANAGRAFICHE` |  | lotto |
| 75 | `GESTIONE_Vs40005_N01_OGGETTI_TRIBUTI_COMUNICAZIONI` |  | lotto |
| 76 | `GestVs00______________________VISTE___________________________1` |  | separatore |
| 77 | `GestVs00______________________VISTE_____________________________` |  | separatore |
| 78 | `GestVS01_N01_PARAMETRI_Gruppo_CODICE_OGGETTO` |  | lotto |
| 79 | `GestVS01_N01_PARAMETRI_Gruppo_CODICE_OGGETTO1` |  | lotto |
| 80 | `GestVS01_N02_PARAMETRI_Gruppo_TIPO_OGGETTO` |  | lotto |
| 81 | `GestVS01_N02_PARAMETRI_Gruppo_TIPO_OGGETTO1` |  | lotto |
| 82 | `GestVS01_N03_PARAMETRI_Gruppo_CODATTIVITA` |  | lotto |
| 83 | `GestVS01_N03_PARAMETRI_Gruppo_CODATTIVITA1` |  | lotto |
| 84 | `GestVS01_N04_PARAMETRI_Gruppo_PROPRIETA` |  | lotto |
| 85 | `GestVS01_N04_PARAMETRI_Gruppo_PROPRIETA1` |  | lotto |
| 86 | `GestVS01_N05_PARAMETRI_Gruppo_EVENTO` |  | lotto |
| 87 | `GestVS01_N05_PARAMETRI_Gruppo_EVENTO1` |  | lotto |
| 88 | `GestVS01_N06_PARAMETRI_Gruppo_ATTIVITAEVENTO` |  | lotto |
| 89 | `GestVS01_N06_PARAMETRI_Gruppo_ATTIVITAEVENTO1` |  | lotto |
| 90 | `GestVS01_N07_PARAMETRI_Gruppo_METODO` |  | lotto |
| 91 | `GestVS01_N07_PARAMETRI_Gruppo_METODO1` |  | lotto |
| 92 | `GestVS01_N08_PARAMETRI_Gruppo_NOMEOGGETTO` |  | lotto |
| 93 | `GestVS01_N08_PARAMETRI_Gruppo_NOMEOGGETTO1` |  | lotto |
| 94 | `MENU____________________________________________________________` |  | separatore |
| 95 | `MENU_INIZIALE_della_Form` |  | servizio |
| 96 | `MENU_INIZIALE_TRIBUTI` |  | servizio |
| 97 | `MSsys_________________________OGGETTI_DB______________________1` |  | separatore |
| 98 | `MSsys_________________________OGGETTI_DB________________________` |  | separatore |
| 99 | `MSsys_VS01_MSys_ELENCO_OGGETTI_QUERY` |  | servizio |
| 100 | `MSsys_VS01_MSys_ELENCO_OGGETTI_QUERY1` |  | servizio |
| 101 | `MSsys_VS02_MSys_ELENCO_OGGETTI_TABELLE` |  | servizio |
| 102 | `MSsys_VS02_MSys_ELENCO_OGGETTI_TABELLE1` |  | servizio |
| 103 | `MSsys_VS03_MSys_ELENCO_OGGETTI_FORM` |  | servizio |
| 104 | `MSsys_VS20_ELENCO_QRY_1Parm*??` |  | servizio |
| 105 | `MSsys_VS21_ELENCO_GRUPPO_qry_Transcodifica_nome??` |  | servizio |
| 106 | `QUAD______________________QUADERNE______________________________` |  | separatore |
| 107 | `QuadArch_VD01_N01_CANCELLA_QUADERNE_TMP` |  | temporaneo |
| 108 | `QuadArch_VD0_________________Delete` |  | separatore |
| 109 | `QuadVD02_N01_CANCELLA_CODICI_QUADERNE` |  | lotto |
| 110 | `QuadVI01_N01_ACCODA_CODICI_QUADERNE_Parametrica` |  | lotto |
| 111 | `QuadVI01_N01_ACCODA_TUTTI_I_CODICI_QUADERNE` |  | lotto |
| 112 | `QuadVI01_N02_ACCODA_CODICI_QUADERNE_in_Tmp` |  | temporaneo |
| 113 | `QuadVI01_N02_ACCODA_CODICI_QUADERNE_in_Tmp_Parametrica` |  | temporaneo |
| 114 | `QuadVI02_N02_ACCODA_NUOVI_CODICI_QUATERNE` |  | lotto |
| 115 | `QuadVs01_N01_ESTRAZIONE_DI_TUTTE_LE_QUADERNE` |  | lotto |
| 116 | `QuadVS02_N03_VISUALIZZA_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 117 | `QuadVS03_N02_VISUALIZZA_QUADERNE` |  | lotto |
| 118 | `QuadVS04_N01_ELENCO_GRUPPO_RUOTE_QUADERNE_CODICI` |  | lotto |
| 119 | `QuadVS04_N02_CONTA_NRO_ESTR_TMP_nw_Totalizza` |  | temporaneo |
| 120 | `QuadVS04_N05_VISUALIZZA_QUADERNE_TMP` |  | temporaneo |
| 121 | `QuadVs05_N01_CONTA_NRO_RUOTE_in_QUADERNE_TMP` |  | temporaneo |
| 122 | `QuadVS05_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 123 | `QuadVS05_N02_RAGGRUPPA_RUOTE_in_QUAD_TMP` |  | temporaneo |
| 124 | `QuadVS40_N01_Visualizza_BASI_1e2_delle_QUADERNE` |  | lotto |
| 125 | `QuadVUN02_N01_ELENCO_QUADERNE_CON_PARAMETRI` |  | lotto |
| 126 | `QuadVUN02_N03_ESTRAZIONE_QUADERNE_corrente` |  | lotto |
| 127 | `QuadVUN03_N01_ESTRAZIONE_DI_TUTTE_LE_QUADERNE` |  | lotto |
| 128 | `QuadVUP02_N03_AGGIORNA_FLAG_ESTRATTI_in_ARCHIVIO=false` |  | lotto |
| 129 | `QuadVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True` |  | lotto |
| 130 | `QuadVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True_corrente` |  | lotto |
| 131 | `QuadVUP03_N01_AGGIORNA_ESTRAZIONE_in_QUADERNE_ARCHIVIO_corrente` |  | lotto |
| 132 | `QuadVUP03_N01_RESET_campi_NroESTR_RuoteESTR_EstrFLAG` |  | lotto |
| 133 | `Query0__________________________Query___________________________` |  | separatore |
| 134 | `Query1` |  | lotto |
| 135 | `Query2` |  | lotto |
| 136 | `Query3` |  | lotto |
| 137 | `Query4` |  | lotto |
| 138 | `Query5` |  | lotto |
| 139 | `Query6` |  | lotto |
| 140 | `TerArchNonEstr_V0_________________Delete` |  | separatore |
| 141 | `TerArchNonEstr_Vd30_N01_CANCELLA_ARCHIVIO_TERNI_NON_ESTRATTI_TMP` |  | temporaneo |
| 142 | `TerArchNonEstr_Vd30_N02_CANC_CODICI_TERNI_NON_ESTRATTI` |  | lotto |
| 143 | `Tern_VD0________________________Delete` |  | separatore |
| 144 | `Tern_VD10_N01_CANCELLA_TERNI_TMP` |  | temporaneo |
| 145 | `TernV0______________________TERNI______________________________` |  | separatore |
| 146 | `TernVD02_N01_CANCELLA_CODICI_TERNI` |  | lotto |
| 147 | `TernVI01_N01_ACCODA_CODICI_TERNI_Parametrica` |  | lotto |
| 148 | `TernVI01_N01_ACCODA_TUTTI_I_CODICI_TERNI` |  | lotto |
| 149 | `TernVI01_N01_ACCODA_TUTTI_I_CODICI_TERNI_OLD` |  | lotto |
| 150 | `TernVI01_N02_ACCODA_CODICI_TERNI_in_TMP` |  | temporaneo |
| 151 | `TernVI01_N02_ACCODA_CODICI_TERNI_in_Tmp_Parametrica` |  | temporaneo |
| 152 | `TernVI02_N02_ACCODA_NUOVI_CODICI_TERNI` |  | lotto |
| 153 | `TernVS01_N01_ESTRAZIONE_DI_TUTTI_I_TERNI` |  | lotto |
| 154 | `TernVS03_N02_VISUALIZZA_TERNI` |  | lotto |
| 155 | `TernVS04_N01_ELENCO_GRUPPO_RUOTE_TERNO_CODICI` |  | lotto |
| 156 | `TernVS04_N01_ELENCO_GRUPPO_RUOTE_TERNO_CODICI_NON_ESTRATTI` |  | lotto |
| 157 | `TernVS04_N02_RAGGRUPPA_NRO_ESTRATTI_da_codici=TMP` |  | temporaneo |
| 158 | `TernVS04_N03_CONTA_NRO_ESTRATTI_da_codici_in_TMP` |  | temporaneo |
| 159 | `TernVS04_N04_CONTA_NRO_ESTR_TMP_nw_totalizza` |  | temporaneo |
| 160 | `TernVS04_N05_VISUALIZZA_TERNI_TMP` |  | temporaneo |
| 161 | `TernVS05_N01_CONTA_NRO_RUOTE_dei_TERNI_NON_ESTRATTI_in_TERNI_TMP` |  | temporaneo |
| 162 | `TernVS05_N01_CONTA_NRO_RUOTE_in_TERNI_TMP` |  | temporaneo |
| 163 | `TernVS05_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |
| 164 | `TernVS05_N02_ELENCO_TERNI_TUTTI` |  | lotto |
| 165 | `TernVS05_N02_RAGGRUPPA_RUOTE_in_TERNI_TMP` |  | temporaneo |
| 166 | `TernVS05_N03_CONTA_RUOTE_in_TERNI_TMP` |  | temporaneo |
| 167 | `TernVS05_N03_TERNI_FLAG_ESTR=false` |  | lotto |
| 168 | `TernVs06_N01_DATA_ESTRAZIONE_TERNI_NON_ESTRATTI` |  | lotto |
| 169 | `TernVS10_N01_ELENCO_TERNI_NON_ESTRATTI` |  | lotto |
| 170 | `TernVS10_N02_Transcodifica_AMBI_da_ARCHIVIO_TERNI_FlagEstr=False` |  | lotto |
| 171 | `TernVS20_N01_CODICI_TERNI_Estrazione_Corrente` |  | lotto |
| 172 | `TernVS20_N02_Archivio_TERNI_Nro=1_Estrazione_Corrente` |  | lotto |
| 173 | `TernVS20_N03_Archivio_TERNI_NON_ESTR_Nro=1_Estrazione_Corrente` |  | lotto |
| 174 | `TernVS20_N04_Tutti_i_Terni_con_Nro=1_Estrazione_Corrente` |  | lotto |
| 175 | `TernVS90_N01_transcodifica_DATI_ORDINATI=CODICI=ARCHIVIO_TERNI` |  | lotto |
| 176 | `TernVUN02_N01_ELENCO_TERNI_CON_PARAMETRI` |  | lotto |
| 177 | `TernVUN03_N01_Decofica_Ambi_Da_ARCHIVIO_TERNI_FLAG_ESTR=False` |  | lotto |
| 178 | `TernVUN03_N01_ESTRAZIONE_DI_TUTTI_I_TERNI` |  | lotto |
| 179 | `TernVUP01_N01_AGGIORNA_ID_ARCH+RUOTA_in_Tmp` |  | temporaneo |
| 180 | `TernVUP02_N03_AGGIORNA_FLAG_ESTRATTI_in_ARCHIVIO=false` |  | lotto |
| 181 | `TernVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True` |  | lotto |
| 182 | `TernVUP02_N04_AGGIORNA_FLAG_ESTRATTO_RN=True_corrente` |  | lotto |
| 183 | `TernVUP02_N05_AGG_FLAG_RN=True_TbTERN_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 184 | `TernVUP03_N01_AGGIORNA_ESTRAZIONE_in_TERNO_ARCHIVIO_corrente` |  | lotto |
| 185 | `TernVUP03_N01_RESET_campi_ESTR_Ruote_FLAG_in_Terni_non_Estratti` |  | lotto |
| 186 | `TernVUP03_N01_RESET_campi_NroESTR_RuoteESTR_EstrFLAG` |  | lotto |
| 187 | `TernVUP03_N02_AGGIORNA_ESTRATTI_in_TbTERN_ARCHIVIO_NON_ESTRATTI` |  | lotto |
| 188 | `UTILIT_____________VISTE______________________________________1` |  | separatore |
| 189 | `Utilit_____________VISTE________________________________________` |  | separatore |
| 190 | `UtilitVUP01_N01_AGGIORNA_PARAM_LOTTO_TMP` |  | temporaneo |
| 191 | `UtilitVUP01_N01_AGGIORNA_PARAM_LOTTO_TMP1` |  | temporaneo |
| 192 | `UtilitVUP05_N01_AGGIORNA_PARAMETRI_da_PARM_TMP_in_PARAM_ARCHIVIO` |  | temporaneo |
| 193 | `UtilitVUP30_N01_AGGIORNA_data_di_Estrazione_in_PARAM_LOTTO_TMP` |  | temporaneo |
| 194 | `X0__________________________ESEMPI______________________________` |  | separatore |

### FORM (8)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `MSsys______________________Oggetti_di_sistema_______________` |  | separatore |
| 2 | `MSsys_Frm999_MSys01_OGGETTI_DB` |  | servizio |
| 3 | `MSsys_Frm999_MSys02_ELENCO_OGGETTI_DB_S01` |  | servizio |
| 4 | `UTIL_Frm00__________________UTILITA_____________________________` |  | separatore |
| 5 | `UTIL_UTILITA_TUTTI_PROGETTI_sistemare???` |  | servizio |
| 6 | `UTILIT_FrmN02_M01_CERCA_OGGETTI` |  | servizio |
| 7 | `UTILIT_FrmN02_S01_ELENCO_OGGETTI_DA_RICERCARE` |  | servizio |
| 8 | `UTILIT_FrmN20_M01_RICERCA_DATA_INIZIO_E_DATA_FINE` |  | servizio |

### REPORT (6)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbRpt01_N01_ELENCO_AMB_SCELTI` |  | lotto |
| 2 | `CONTA____________________CONTEGGI_______________________________` |  | separatore |
| 3 | `GestRpt30_N01_UTILITA_Testata_Parametri` |  | lotto |
| 4 | `Report0____________________Report_______________________________` |  | separatore |
| 5 | `TernRpt0___________________Report_Terni_________________________` |  | separatore |
| 6 | `TernRpt20_N04_Tutti_i_Terni_con_Nro=1_Estrazione_Corrente` |  | lotto |

### MODULI (45)
| N. | Nome | Note | Tipo |
|---|---|---|---|
| 1 | `AmbMdl02_n01_ACCODA_CODICI_AMBI_nuovi_estratti` |  | lotto |
| 2 | `AmbMdl10_N01_Accoda_Ambi_Scelti` |  | lotto |
| 3 | `GestLTT_Nro10_n02_COSTRUISCI_CODICI_AMBO_CON_PARAMETRI` |  | lotto |
| 4 | `GestLTT_Nro10_n03_COSTRUISCI_TUTTI_I_CODICI_AMBO` |  | lotto |
| 5 | `GestLTT_Nro10_n04_COSTRUISCI_TUTTI_I_CODICI_TERNO` |  | lotto |
| 6 | `GestLTT_Nro11_n01_COSTRUISCI_AMBO` |  | lotto |
| 7 | `GestLTT_Nro11_n02_COSTRUISCI_AMBO_NON_ESTRATTI` |  | lotto |
| 8 | `GestLTT_Nro11_N03_COSTRUISCI_CODICI_TERNO` |  | lotto |
| 9 | `GestLTT_Nro11_n04_COSTRUISCI_CODICI_TERNO_ NON_ESTRATTI` |  | lotto |
| 10 | `GestLTT_Nro11_n05_COSTRUISCI_CODICI_QUATERNE` |  | lotto |
| 11 | `GestLTT_Nro12_n01_LOTTO_Chiama_LeRoutine` |  | lotto |
| 12 | `GestLTT_Nro20_n01_CONTA_NRO_ESTRAZIONI` |  | lotto |
| 13 | `GestLTT_Nro30_n01_CALCOLA_NRO_RUOTE_ESTRATTE` |  | lotto |
| 14 | `GestLTT_Nro40_n01_AGGIORNA_DATA_DI_ESTRAZIONE` |  | lotto |
| 15 | `GestLTT_Nro41_N01_AGGIORNAMENTO_ARCHIVI` |  | lotto |
| 16 | `GestLTT_Nro70_N02_LE_FUNZIONI_PUBBLICHE` |  | lotto |
| 17 | `LTT_Amb_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_AMBI_NON_ESTRATTI` |  | lotto |
| 18 | `LTT_Quad_Nro01_N02_COSTRUISCI_TUTTI_CODICI_QUADERNE` |  | lotto |
| 19 | `LTT_Tern_Nro20_N01_AGGIORNA_DATI_IN_ARCHIVIO_TERNI_NON_ESTRATTI` |  | lotto |
| 20 | `Md_01_DEFINIZIONE_CAMPI` |  | servizio |
| 21 | `Md_01_MODELLI_CAMPI` |  | servizio |
| 22 | `Md_02_MODELLI_SQL` |  | servizio |
| 23 | `Md_03_MODELLI_FUNCTION` |  | servizio |
| 24 | `Md_INVIA_TASTI` |  | servizio |
| 25 | `Md_Pbl_01_OpenDatabase_DAO_DB_NON_FUNZIONA` |  | servizio |
| 26 | `Modulo1` |  | servizio |
| 27 | `Modulo2` |  | servizio |
| 28 | `Modulo_Nr0________________Moduli________________________________` |  | separatore |
| 29 | `UTIL_Nr0_____________________Moduli_UTILITA_____________________` |  | separatore |
| 30 | `UTIL_Nro01_N01_RECUPERO_STRINGA_SQL` |  | servizio |
| 31 | `UTIL_Nro03_N01_CREA_TABELLA_COLLEGATA` |  | servizio |
| 32 | `UTIL_Nro04_N01_ESPORTA_OGGETTI` |  | servizio |
| 33 | `UTIL_Nro10_N01_Recupero_Nome_Pagina_Corrente` |  | servizio |
| 34 | `UTIL_Nro20_N01_BLOCCO_ITERAZIONE` |  | servizio |
| 35 | `UTIL_Nro40_N01_CONTROLLO_OGGETTI_DB` |  | servizio |
| 36 | `UTIL_Nro41_N01_CONTROLLO_OGGETTI_QUERY_DEL_DB` |  | servizio |
| 37 | `UTIL_Nro50_N01_Apri_Db_Access` |  | servizio |
| 38 | `UTIL_Nro50_N02_CERCA_FILE_NELLA_DIRECTORY` |  | servizio |
| 39 | `UTIL_Nro60_n02_MENU_GESTITI` |  | servizio |
| 40 | `UTIL_Nro99_N01_GLOBAL_Nro01_COLORI` |  | servizio |
| 41 | `UTIL_Nro99_N02_GLOBAL_Nro02_FORM` |  | servizio |
| 42 | `UTIL_Nro99_N03_VARIABILI_GLOBALI_CARTELLA_ESATTORIALE` |  | servizio |
| 43 | `UTIL_Nrx1001_n01_CLASSE_OGGETTI_DELLA_FORM` |  | servizio |
| 44 | `UTIL_Nrx1002_n01_CLASSE_DELLE_ATTIVITA_DEI_COMANDI_DELLA_FORM` |  | servizio |
| 45 | `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE` |  | servizio |
