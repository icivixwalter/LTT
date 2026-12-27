# README_LTT.MD

## NOTE
progetto LOTTO ORIGINALE

## ANALISI
Analisi di `GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`, fatta il 27/12/2026 leggendo maschere, moduli e query e controllando i dati in sola lettura (estrazioni dal 07/01/1939 al 21/03/2020). **Dopo l'analisi, lo stesso giorno, gli archivi sono stati corretti e portati al 24/12/2026** (`DONE_LTT.md`): numeri e date qui sotto sono quelli di prima. I singoli pulsanti non sono stati premuti. Dove il motivo di una scelta non è scritto nel codice, è segnato come *interpretazione*.

### 1. IN BREVE
- Ogni combinazione possibile ha **un numero solo**: `ID_AMB` per l'ambo, `ID_TERN` per il terno, `ID_QUAT` per la quaterna. I numeri non cambiano mai.
- **Archivio** = tutte le combinazioni possibili, una riga ciascuna, uscite o no. **Codici** = una riga per ogni uscita. Chi sta in archivio e non ha codici non è uscito.
- Il primo gruppo di tabelle (*tutti*) contiene la storia dal 1939. Il secondo (*non estratti*) ha gli stessi ID ma parte da una data scelta: serve a sapere chi manca **da quella data**.
- Il primo gruppo non può rispondere alla seconda domanda: dal 1939 tutti i 4.005 ambi sono usciti almeno 104 volte, quindi lì "non estratto" non esiste più.
- `ID_AMB` (primi due numeri) e `ID_TERN` (primi tre) sono scritti anche dentro la quaterna: dalla quaterna si risale alle sue basi senza confrontare i numeri.

### 2. COME È FATTO IL GESTORE
| Parte | Contenuto |
|---|---|
| Maschera principale | `AAGESTFrm01_N01_GESTIONI`: primo menu (LOTTO…), secondo menu con 12 voci, 11 pagine, pulsanti da `Cmd_02` a `Cmd_11` |
| Oggetti | 49 maschere, 78 moduli, 385 query, 61 tabelle collegate, 9 locali |
| Comandi dei pulsanti | Non sono fissi nel codice: li decide la tabella `GEST_Tb01_N01_PARAM_OGGETTI` (619 righe) in base alla linguetta |
| Date di lavoro | `UTIL_Tb10_PARAM_LOTTO_TMP`: data unica oppure inizio e fine, separate per ogni tipo |

Percorso di un pulsante: pulsante → tabella dei parametri → `ESEGUI_LE_ROUTINE_DELLA_CLASSE` → `LOTTO_Chiama_LeRoutine_pSub` → routine del tipo.

| Linguetta | Comando | Routine |
|---|---|---|
| Ambo archivi | `Chiama_Routine(2)` | `COSTRUISCI_AMBO_pFunc` |
| Ambi non estratti | `Chiama_Routine(22)` | `COSTRUISCI_AMBO_NON_ESTRATTI_pFunc` |
| Terno archivi | `Chiama_Routine(3)` | `COSTRUISCI_CODICI_TERNO_pFunct` |
| Terno non estratti | `Chiama_Routine(33)` | `COSTRUISCI_CODICI_TERNO_NON_ESTRATTI_pFunct` |
| Quaterne archivi | `Chiama_Routine(4)` | `COSTRUISCI_CODICI_QUATERNE_pFunct` |

### 3. LE TABELLE
| Tipo | Archivio (tutte le combinazioni) | Codici (una riga per uscita) | Periodo dei codici |
|---|---|---|---|
| Ambo, tutti | `TbAMB_ARCHIVIO` 4.005 | `TbAMB_CODICI` 638.471 | 07/01/1939 – 21/03/2020 |
| Ambo, non estratti | `TbAMB_ARCHIVIO_NON_ESTRATTI` 4.005 | `TbAMB_CODICI_NON_ESTRATTI` 20.750 | 02/01/2019 – 21/03/2020 |
| Terno, tutti | `TbTERN_ARCHIVIO` 117.480 | `TbTERN_CODICI` 638.690 | 07/01/1939 – 21/03/2020 |
| Terno, non estratti | `TbTERN_ARCHIVIO_NON_ESTRATTI` 117.480 | `TbTERN_CODICI_NON_ESTRATTI` 265.990 | 03/01/2004 – 21/03/2020 (più 180 righe del 1939 e 1943, vedi 9) |
| Quaterna, tutte | `TbQUAT_ARCHIVIO` 2.555.190 | `TbQUAT_CODICI` 319.565 | 07/01/1939 – 21/03/2020 |
| Quaterna, non estratte | `TbQUAT_ARCHIVIO_NON_ESTRATTI` 2.555.190 | `TbQUAT_CODICI_NON_ESTRATTI` vuota | ferma: ultima data in archivio 23/06/2012 |

Le estrazioni di partenza sono in `TbDATI_ORDINATI` (63.922 righe, una per data e ruota, con i cinque numeri già in ordine crescente). L'ordine crescente è indispensabile: la combinazione 5-12 deve essere scritta sempre così, mai 12-5, altrimenti avrebbe due codici.

### 4. PERCHÉ UNA TABELLA INIZIALE CON TUTTI I CODICI
1. **Per vedere quello che manca.** Le estrazioni dicono solo che cosa è uscito. Per sapere che cosa non è uscito serve l'elenco completo delle combinazioni con cui confrontarle.
2. **Per avere un numero al posto di due, tre o quattro.** L'ID è un numero intero indicizzato: per collegare archivio, codici, schedine e segnalazioni basta un campo.
3. **Per tenere lo stato già pronto.** Ogni riga porta `FLAG_ST_ESTR` (uscito sì o no), `NRO_ESTR` (volte), `RUOTE_ESTR` (ruote diverse), `ULT_ESTRAZIONE` (ultima data), `FLAG_RUOTA_NZ` (uscito sulla Nazionale) e i campi di lavoro `COD_SCHED`, `DESCR_SCHED`, `FLAG_CONTR`, `FLAG_SCEL`, `FLAG_GIOC`.

Il numero è il posto della combinazione nell'elenco ordinato, quindi si può anche calcolare. Per l'ambo:

`ID_AMB = (n1 - 1) * (180 - n1) / 2 + (n2 - n1)`     esempi: 1-2 = 1, 2-3 = 90, 6-38 = 467, 89-90 = 4005

Controllato su tutte le righe di ambi, terni e quaterne: nessuna differenza.

### 5. PERCHÉ AMBO E TERNO SONO DUPLICATI IN "NON ESTRATTI"
La stessa domanda, "è uscito?", ha due risposte diverse secondo il periodo:

| Alla data 21/03/2020 | Usciti | Mancanti | Che cosa vuol dire |
|---|---|---|---|
| Ambi, tutti (dal 1939) | 4.005 | 0 | utile per frequenza e ultima data, non per i mancanti |
| Ambi, non estratti (dal 02/01/2019) | 3.983 | **22** | ambi che mancano da allora |
| Terni, tutti (dal 1939) | 117.010 | **470** | terni mai usciti nella storia |
| Terni, non estratti (dal 03/01/2004) | 105.116 | **12.364** | terni che mancano da allora |

- Gli ID sono **identici** nelle due copie (4.005 su 4.005 e 117.480 su 117.480): con lo stesso numero si legge la storia da una parte e la situazione del periodo dall'altra.
- La copia si può azzerare e far ripartire senza toccare la storia. *(Interpretazione: è il motivo principale della copia.)*
- L'ambo ha bisogno di un periodo corto: in un anno esce quasi tutto. Il terno è circa trenta volte più numeroso e può partire da più lontano.
- Le due copie usano lo stesso procedimento, cambiano solo le tabelle su cui scrive.
- I 22 ambi e il totale di 12.364 terni sono stati ricalcolati direttamente dalle estrazioni: il totale torna. Fra i terni, 15 sono segnati mancanti ma sono usciti e 15 il contrario (vedi 9).

Ambi mancanti dal 2019, i primi: 1-53, 6-38, 6-72, 9-30, 11-74, 12-36, 14-75, 15-68, 19-59, 22-88, 37-43, 39-45, 42-81, 43-75. La loro ultima uscita è fra il 27/02/2018 e il 24/12/2018.

### 6. ID_AMB E ID_TERN COME BASI DELLE QUATERNE
Ogni livello porta scritto il codice del livello precedente:

| Combinazione | Numeri | Codice proprio | Base |
|---|---|---|---|
| Ambo | 1-2 | `ID_AMB` 1 | |
| Terno | 1-2-4 | `ID_TERN` 2 | `ID_AMB` 1 (ambo 1-2) |
| Quaterna | 1-2-4-5 | `ID_QUAT` 88 | `ID_TERN` 2 (terno 1-2-4) e `ID_AMB` 1 (ambo 1-2) |

Controllato su tutte le righe: 117.480 terni su 117.480 e 2.555.190 quaterne su 2.555.190 hanno la base giusta.

**A che cosa serve**
- Con `ID_AMB` si prendono in un colpo tutti i terni e le quaterne che cominciano con quell'ambo; con `ID_TERN` tutte le quaterne che cominciano con quel terno (90 meno il terzo numero: la base 1-2-3 ne ha 87).
- Una quaterna può uscire solo se escono insieme anche i suoi 6 ambi e i suoi 4 terni. Lo stato della base restringe quindi il campo da 2.555.190 quaterne a pochi gruppi.
- I terni mai usciti, ricalcolati dalle estrazioni, sono 466: come base 1-2-3 reggono 10.448 quaterne; contando le quaterne che li contengono in qualunque posizione diventano 40.266. Sono tutte quaterne mai uscite.
- Attenzione: sono gruppi da studiare, non previsioni. Ogni estrazione è indipendente e una combinazione che manca da tanto non ha più probabilità di uscire delle altre.

**Le tabelle delle basi**
| Tabella | Righe | Contenuto |
|---|---|---|
| `TERN_Tb20_ARCHIVIO_BASI_1e2` | 3.916 | basi ambo dei terni, uscite per mese |
| `QUAT_Tb20_ARCHIVIO_BASI_1e2e3` | 113.564 | basi terno delle quaterne, uscite per mese e per anno |
| `TbTERN_ARCHIVIO_NON_ESTRATTI_CodiciBasi` | 340.692 | i tre ambi (1-2, 1-3, 2-3) di ogni terno che può fare da base: si cerca un ambo anche quando non è formato dai primi due numeri |

Le basi sono meno delle combinazioni perché un ambo che contiene il 90 non può cominciare un terno, e un terno che contiene il 90 non può cominciare una quaterna.

**Le etichette in `DESCR_SCHED`** dei terni non estratti: `BASE ANN. NON ESTRATTA` = base mai uscita nel periodo; `** Estratta BASE ANN. NON ESTRATTA` = era in quel gruppo ed è uscita; `Base Terno 1e2 Estr.` = base ambo già uscita.

**Gli altri codici di base**
- `COD_BASE_ID_QUAD` è il numero della prima quaterna che comincia con quell'ambo: vale nel 99,85% delle righe.
- `COD_BASE_ID_TERN` è un numero diverso per ognuna delle 3.916 basi ambo, quindi raggruppa bene; però coincide con il primo terno della base solo in 543 casi. Va usato come etichetta, non come puntatore. Per le ricerche è più sicuro `ID_AMB`.
- `ID_QUAD` nel terno indica una quaterna che comincia con quel terno (113.564 su 113.564); è vuoto se il terzo numero è 90.

### 7. CHE COSA FA "COSTRUISCI CODICI", PASSO PER PASSO
1. Legge la data unica, oppure inizio e fine, dai parametri del tipo scelto.
2. Svuota la tabella temporanea.
3. Prende da `TbDATI_ORDINATI` le estrazioni della data e scompone i cinque numeri: 10 ambi, 10 terni, 5 quaterne per ruota. Con 11 ruote sono 110, 110 e 55 codici a estrazione.
4. Cerca ogni combinazione nell'archivio e ne prende l'ID.
5. Aggiunge ai codici solo le coppie ID + data che non ci sono ancora: rifare la stessa data non crea doppioni.
6. Conta uscite, ruote diverse e ultima data.
7. Chiede conferma e aggiorna l'archivio: `NRO_ESTR`, `RUOTE_ESTR`, `ULT_ESTRAZIONE`, `FLAG_ST_ESTR = True`, poi `FLAG_RUOTA_NZ` per la ruota RN.
8. In più: per i terni non estratti aggiorna le etichette delle basi; per le quaterne aggiorna la tabella delle basi 1-2-3 per mese e per anno.

Ordine di lavoro consigliato per una nuova estrazione: ambi, ambi non estratti, terni, terni non estratti, quaterne.

**Protezione contro il doppio clic (voluta).** Il pulsante lavora una volta sola per linguetta: serve a non elaborare due volte l'estrazione di controllo scelta in partenza. Se si preme di nuovo sulla stessa linguetta compare "Comando gia impegnato"; per continuare si cambia linguetta (per esempio da Ambo a Terno) e si preme. Nel codice il nome del pulsante premuto resta scritto in `GEST_Tb01_N01_PARAM_OGGETTI_TMP` e il cambio di linguetta lo cancella.

### 8. CONTROLLI GIÀ PREVISTI
Le query `AmbVs100`, `AmbArchNonEstVs100`, `TernArchNon_Vs100` e `QuatVs100` cercano le righe segnate non uscite che hanno però dei codici: "Se esistono codici significa errore nella procedura". Risultato di oggi con lo stesso confronto: ambi non estratti nessun errore; terni non estratti 9 errori.

Contatori `NRO_ESTR` confrontati con il numero dei codici: ambi, ambi non estratti, terni e quaterne coincidono; terni non estratti 72 righe diverse.

### 9. PUNTI DEBOLI TROVATI
Niente è stato corretto: sono elencati per decidere che cosa portare nel nuovo lotto.

1. **Estrazioni senza codici.** Ambi: 108 righe data-ruota senza codici (53 fra aprile e maggio 1939, più 09/08/2012, 08/03/2016, 27/08/2016, 22/12/2018, 15/01/2019). Terni: 86 (le stesse 53 del 1939, più 30/04/2011, 22/12/2018, 06/07/2019). Ambi non estratti: 4 ruote del 30/07/2019.
2. **Codici doppi.** Per il 07/07/2011, 29/11/2012 e 13/08/2013 ogni ruota ha il doppio dei codici, sia negli ambi sia nei terni. *(Interpretazione: numeri corretti dopo il primo caricamento, con i vecchi codici rimasti.)* Causa probabile dei punti 1 e 2: *Costr.Codici* legge per intervallo di `ID`, ma in 14 punti gli `ID` di `TbDATI` e `TbDATI_ORDINATI` non seguono le date, quindi alcune estrazioni si saltano o si fanno due volte.
3. **Effetto dei punti 1 e 2.** Il conteggio è sbagliato per 1.147 ambi e 1.185 terni; 4 terni risultano mai usciti ma sono usciti (466 veri, non 470).
4. **Terni non estratti: storico iniziato e sospeso.** 80 codici del 07/01/1939 (caricati il 09/10/2019) e 100 del 20/02/1943 (caricati il 14/02/2011) sono l'inizio del caricamento 1939-1999, poi sospeso dall'utente: non sono date sbagliate. Finché non si completa, l'archivio dei terni non estratti vale solo dal 2004.
5. **La ruota non è nel controllo dei doppioni.** Caricando un'estrazione tutta insieme non succede niente. Se invece una ruota si aggiunge dopo, le sue combinazioni già uscite quel giorno altrove vengono scartate.
6. **Anni dopo il 2015 nelle basi delle quaterne.** Mancano le colonne: dal 2016 in poi il totale viene scritto sopra la colonna `1939-1999`, che ora vale 148.159 invece di 165.295.
7. **Mesi non azzerati nelle basi delle quaterne.** A gennaio restano i mesi dell'anno prima: le basi aggiornate per ultime danno 13.060 uscite contro le 1.925 vere del 2020. La routine di azzeramento esiste, ma nessun pulsante la chiama.
8. **Basi dei terni ferme al 03/05/2011.** Nessuna routine o query del gestore le aggiorna, però a ogni giro la query `TERN_LE_BASI_VUp10_N04_Aggiorna_Basi_Estratte_1e2` le usa e riscrive `DESCR_SCHED`, cancellando anche le note messe a mano su quei terni.
9. **Azzeramento dei non estratti solo a mano.** Le query ci sono (`AmbVUP04_N01`, `TernVUP03_N01`, `TerArchNonEstr_Vd30_N02`), ma nessun pulsante le chiama. Gli ambi infatti contengono 2019 e 2020 insieme. La query `AmbVD04_N01`, che dovrebbe svuotare i codici, cerca una tabella con un nome che non esiste (`TbAMB_CODICI_NON_ESTR`).
10. **Riga vuota.** Nelle estrazioni c'è una riga con cinque zeri (08/12/1962, RN) che produce codici con ID 0.

### 10. CORRISPONDENZA CON IL NUOVO LOTTO
| Vecchio lotto | Nuovo lotto (`08_LOTT`) |
|---|---|
| `TbAMB_ARCHIVIO`, `TbTERN_ARCHIVIO` | `P08_AMB_TB01_ARCHIVIO`, `P08_TERN_TB01_ARCHIVIO`: tutte le combinazioni |
| `TbQUAT_ARCHIVIO` | `P08_QUAT_TB01_ARCHIVIO`: solo le quaterne uscite (360.629), le altre si ricavano |
| `TbAMB_CODICI`, `TbTERN_CODICI`, `TbQUAT_CODICI` | `…_TB02_CODICI`, con data, **ruota** e ID |
| `ID_AMB`, `ID_TERN`, `ID_QUAT` | stessi numeri: una segnalazione passa da un lotto all'altro con il solo ID |
| Tabelle "non estratti" | nessuna copia: la sezione *Controllo tipo* calcola i mancanti dai codici |
| Segnalazioni `COD_SCHED`, `DESCR_SCHED` | `P08_SCHE_TB04_SEGNALAZIONI` |

I terni mai usciti al 21/03/2020 sono 466 con le estrazioni del vecchio lotto e **453** con quelle del nuovo. La differenza sta nelle estrazioni: il nuovo ha 549 righe data-ruota che nel vecchio mancano, il vecchio ne ha 175 che nel nuovo non ci sono e 116 hanno numeri diversi.

**Da conservare nel nuovo lotto:** gli stessi ID, l'archivio completo per ambi e terni, le due viste (dalla storia e da una data scelta), la ricerca delle quaterne per base `ID_AMB` e `ID_TERN`, la protezione contro il doppio clic sulla stessa estrazione.

**Da non riportare:** le colonne fisse per anno, gli azzeramenti a mano, le etichette che sovrascrivono le note, il controllo dei doppioni senza la ruota.

## MENU E FUNZIONI
Come funziona il menu del vecchio gestore (`GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb`), analisi del 27/12/2026. I menu non sono scritti nel codice: stanno in **due tabelle** di `UTILTT\UTILTT.mdb`. Per cambiare una voce o un pulsante si cambia una riga.

### 1. LE DUE TABELLE
| Tabella | Righe | Che cosa contiene |
|---|---|---|
| `GEST_MENU` | 198 | le voci delle caselle GESTIONI, ATTIVITA, FUNZIONI, STAMPE |
| `GEST_Tb01_N01_PARAM_OGGETTI` | 619 | che cosa compare quando si sceglie un'attività: linguette, sottomaschere, pulsanti e la loro azione |

### 2. I CAMPI DI GEST_MENU
| Campo | Significato |
|---|---|
| `SwitchboardID` | numero del pannello (41 = LOTTO) |
| `ItemNumber` | posto della voce; 0 = titolo del pannello |
| `ItemText` | testo che si legge |
| `Command` | 1 = vai al pannello scritto in `Argument` (152 voci), 2 = apri maschera per aggiungere (20), 3 = apri maschera, 4 = stampa, 6 = esci, 7 = macro, 8 = codice, 0 = titolo (15) |
| `Argument` | numero del pannello, oppure nome della maschera o della stampa |

### 3. I PANNELLI
| Pannello | Nome | Si arriva da | Stato |
|---|---|---|---|
| 1 | MENU PRINCIPALE | avvio | GESTIONI, LOTTO, UTILITA attive; CONDOMINIO, TRIBUTI, CONTABILITA spente; **MAPPA LTT.html** (voce 7, 27/12/2026) ricostruisce la pagina `HTML\LTT.html` e la apre |
| 3 | GESTIONI | 1 | due voci, le altre sono segnaposto `?gestione` |
| 41 | LOTTO | 1 | vedi griglia 4 |
| 411 | DATI | 41 | voci scritte, ma quasi tutte le maschere non ci sono più |
| 412 | AMBO | 41 | funzioni dell'ambo e stampe da inserire |
| 413, 414, 415 | TERNO, QUATERNE, CINQUINE | 41 | quasi tutto "da inserire" |
| 61 | UTILITA | 1 | segnaposto |

### 4. LE VOCI DI ATTIVITA DEL LOTTO (pannello 41)
| Voce | Pannello | Funziona? | Perché |
|---|---|---|---|
| Gestione del Lotto | 1 | no | nessuna riga in PARAM_OGGETTI: "Funzione non Abilitata!!" |
| DATI | 411 | no | le righe esistono (57) ma si chiamano `ARCHIVI DATI`: il nome non coincide |
| **ARCHIVI LOTTO** | 412 | **sì** | 70 righe: è l'unica attività completa |
| ?lotto 4, 5, 6 | 413, 414, 415 | no | segnaposto. La prima è diventata **CONTROLLO UFFICIALE** (27/12/2026) |
| ?lotto (7-10) | 1 | no | segnaposto |
| Ritorna Menu PRINCIPALE | 1 | sì | torna all'inizio |

### 5. DALLA VOCE AL PULSANTE
| Passo | Che cosa succede |
|---|---|
| 1. Scegli la GESTIONE | la casella ATTIVITA si riempie con le voci del pannello scritto in `Argument` |
| 2. Scegli l'ATTIVITA | FUNZIONI e STAMPE prendono le voci di quel pannello che contengono "Funzione" o "Stampa" |
| 3. Ricerca | si cerca in PARAM_OGGETTI la riga con `CODATTIVITA` **uguale al testo della voce**: da lì il gruppo `CODOGGETTO` |
| 4. Maschera | le righe del gruppo accendono linguette (`Pg_nn`), sottomaschere (`SottForm_Pg_nn`) e pulsanti (`Cmd_nn`) |
| 5. Clic su un pulsante | la riga con `EVENTO` = Click dice che cosa fare: `ATTIVITAEVENTO` = tipo, `NOMEOGGETTO` = che cosa |

### 6. I CAMPI DI PARAM_OGGETTI
| Campo | Significato | Esempio |
|---|---|---|
| `CODATTIVITA` | testo della voce di menu (o della linguetta) | `ARCHIVI LOTTO` |
| `CODOGGETTO` | gruppo di righe che vanno insieme | un nome per attività |
| `TIPOGGETTO` | l'oggetto: `Pg_01`-`Pg_11`, `SottForm_Pg_01`-`11`, `Cmd_02`-`Cmd_11` | `Cmd_04` |
| `PROPRIETA` e `VALOREPROPRIETA` | che cosa si imposta | `Caption` = `Costr.Codici` |
| `ATTIVITAEVENTO` | `OpenForm_01`, `OpenReport_01`, `OpenQuery_01`-`03`, `EseguiRoutine_01`, `OpenProcExtern_01`; per Stop `EseguiRoutine_11` | `EseguiRoutine_01` |
| `NOMEOGGETTO` | maschera, stampa, query o routine da lanciare | `Call Chiama_Routine(4)` |

### 7. I PULSANTI DI ARCHIVI LOTTO
| Pulsante | Che cosa fa | Stato |
|---|---|---|
| **Parametri Estraz.** | apre `GESTFrm02_M01_PARAMETRI`, la finestra delle date (griglia 10) | nel gestore vero dal 2026-12-27 |
| Accoda Nw.Codici | - | spento |
| **Costr.Codici** | costruisce i codici della linguetta aperta (griglia 8) | funziona |
| Stampa Cod.Terni | stampa dei terni | la LEGGERA non ha stampe |
| Estrai Concorsi | - | senza azione |
| Carica le Schedine | apre `C:\CASA\LTT\LTT\SCHED\SCHED_CARICA_DATI.mdb` | percorso fisso; dal 2026-12-27 non usa più `EXE` |
| Stop Proc. | ferma il servizio in corso (SERVIZI IN SOTTOFONDO) | funziona |

### 8. COSTR.CODICI SECONDO LA LINGUETTA
| Linguetta | Routine | Tabelle |
|---|---|---|
| AMBO ARCHIVI | `Chiama_Routine(2)` | `TbAMB_CODICI`, `TbAMB_ARCHIVIO` |
| AMBI NON ESTRATTI | `Chiama_Routine(22)` | le stesse, `_NON_ESTRATTI` |
| TERNO ARCHIVI | `Chiama_Routine(3)` | `TbTERN_CODICI`, `TbTERN_ARCHIVIO` |
| TERNO NON ESTRATTI | `Chiama_Routine(33)` | le stesse, `_NON_ESTRATTI` |
| QUATERNE ARCHIVI | `Chiama_Routine(4)` | `TbQUAT_CODICI`, `TbQUAT_ARCHIVIO`, basi |

Lo stesso pulsante non si preme due volte sulla stessa linguetta: è la **protezione voluta contro il doppio clic**. Si cambia linguetta e si ripreme.

### 9. COME AGGIUNGERE UN'ATTIVITÀ
| Passo | Dove | Che cosa scrivere |
|---|---|---|
| 1 | `GEST_MENU`, pannello 41 | una voce `?lotto` libera: nuovo testo e un pannello nuovo in `Argument` |
| 2 | `GEST_Tb01_N01_PARAM_OGGETTI` | un gruppo di righe con `CODATTIVITA` identico al testo: linguette, sottomaschere, pulsanti |
| 3 | la sottomaschera della prima linguetta | deve avere una casella `TXT_PORTA_DATI` |
| 4 | modulo `UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE` | un `Case` con il nome della routine |

Difetto da ricordare: la linguetta 5 riceve la sottomaschera della 4 (`SottForm_Pg_05` prende il valore di `Pg_04`).

### SERVIZI IN SOTTOFONDO
Richiesta dell'utente del 2026-12-27; script `ACCESS_SRC\11_ATTIVITA_TMP.ps1`, codice in `ATT_Mdl01_ATTIVITA_TMP`. Come si usa: help del gestore, IN GENERALE > Servizi in sottofondo.

- Ogni pulsante di servizio lavora in un secondo Access nascosto, su una copia del gestore in `%LOCALAPPDATA%\LTT_SERVIZI\<data_ora_n>`, tolta alla fine. Gli archivi collegati sono gli stessi.
- Uno alla volta, gli altri in fila. Date e AttEst si fissano quando si preme il pulsante.
- La copia e il gestore si parlano con file di testo: `servizio.txt`, `stato.txt`, `attivita.txt`, `comando.txt` (SOSPENDI, RIPRENDI, FERMA), `fine.txt`.
- Un pulsante di servizio nuovo passa da `ATT_Sfondo`; le domande si fanno prima, perché in sottofondo nessuno può rispondere.

### 10. LE DATE DEL CONTROLLO
Richiesta dell'utente del 2026-12-27; script `ACCESS_SRC\9_PARAMETRI_DATE.ps1`, codice in `PAR_Mdl01_PARAMETRI_DATE`.

| Casella | Che cosa fa |
|---|---|
| DATA INIZIO, DATA FINE | il periodo, dal 07/01/1939 all'ultima estrazione: cambiato nella testata vale per tutti i tipi e resta salvato (`UTIL_Tb10_PARAM_LOTTO`) |
| Parametri Estraz. | la stessa cosa in una finestra, con una riga per tipo se servono date diverse. Le quaterne non estratte non ci sono: il gestore non ha un controllo per loro |
| AttEst spento | Costr.Codici controlla da DATA INIZIO a DATA FINE |
| AttEst acceso | Costr.Codici controlla solo la data di ESTRAZIONE; la tabella mostra solo gli estratti di quella data, su ogni linguetta |

Il motore accetta solo giorni con un'estrazione: i vecchi parametri (01/01/2019, 01/01/2000) non lo erano e il controllo si fermava con "Data iniziale non esistente". Ora la data va da sola all'estrazione più vicina. Nei non estratti il controllo aggiunge e non toglie: per ripartire da una data più recente serve `Ricalcola Non Estr.`

## MAPPA DEGLI OGGETTI
Un proprietario = un `.mdb`. Qui il riepilogo e i link; i nomi di tutti gli oggetti, anche di servizio, sono in `HTML\MAPPA_OGGETTI.md` e nella pagina `HTML\LTT.html`. La pagina ha anche le **istruzioni** per servizio, pagina e pulsante: si scrivono solo in `ACCESS_SRC\help_generale.json` e `aiuto.json`, da cui nasce pure l'help del gestore. Le tre cose si ricostruiscono insieme con `HTML\APRI_LTT_HTML.bat`, oppure dal gestore: casella GESTIONI, voce `MAPPA LTT.html`.

<!-- MAPPA_OGGETTI INIZIO: generata, non modificare a mano -->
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

**Link fra i database**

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
<!-- MAPPA_OGGETTI FINE -->

## GITHUB
Repository pubblica: https://github.com/icivixwalter/LTT, cartella `C:\CASA\LTT\LTT` (creata dall'utente il 2026-12-27). Il `.gitignore` esclude tutto e riammette solo le cartelle con SÌ: una cartella nuova si aggiunge lì e in questa griglia. **Le cartelle visibili in `LTT` sono quelle di lavoro; salvataggi, copie e versioni vecchie stanno in `C:\CASA\LTT\LTT_SOLO_PC`, mai su GitHub** (utente, 2026-12-27). Ogni nuovo backup va in `LTT_SOLO_PC\SALVATAGGI`, ogni copia o vecchio `.mdb` in `LTT_SOLO_PC\OLD\<cartella di origine>` (regola 2.3.6).

| N. | Cartella o file | MB | Su GitHub | Perché |
|---|---|---|---|---|
| 1 | `README_LTT.MD`, `TODO_LTT.md`, `DONE_LTT.md` | 0,1 | **SÌ** | come funziona e che cosa resta |
| 2 | `UFF` senza `MDB` | 5,7 | **SÌ** | estrazioni ufficiali dal 1939 (`UFFICIALE.csv`, `storico.txt`, Excel): da qui si rifà tutto |
| 3 | `ACCESS_SRC` | 0,2 | **SÌ** | script che costruiscono maschere, menu, help e parametri |
| 4 | `BAT` | 0,1 | **SÌ** | salvataggi |
| 5 | `COLL` | 0 | - | tolta il 27/12/2026: i file `.xls` e `.xlsx` delle estrazioni vanno in `UFF\EXCEL`, i `.csv` e `.txt` ufficiali in `UFF` |
| 6 | `CSV` (da creare, griglia sotto) | circa 13 zip | **SÌ** | estrazioni, codici e archivi fuori dagli `.mdb` |
| 7 | gestore LEGGERA, i 16 `.mdb` collegati e `SCHED_CARICA_DATI.mdb` | 2.560 | **SÌ, in Releases** | per l'ufficio: un solo zip, sezione *Per l'ufficio*. Eccezione dell'utente alla regola sui dati Access (2026-12-27) |
| 8 | `CINQ` e i tre `.mdb` di appoggio di `TERN` e `QUAT` | 590 | NO | il gestore non li apre: `CINQ` serve a `Carica le Schedine`, i tre sono collegati agli archivi |
| 9 | `LTT_SOLO_PC`: `SALVATAGGI`, `LTT_ORGINALE`, `PROVA_ALLINEAMENTO`, `GEST_LTT`, `LOG`, `EXE`, `AGG`, `TMP_BAT`, `TMP_NW_BAT`, `SORG`, `OLD` (gestori vecchi e `.mdb` non usati di AMB, UTILTT, SCHED, TERN, QUAT, DATI, COLL, CINQ) | 34.600 | **MAI** | salvataggi, copie, versioni vecchie: solo sul disco C: |

**Per l'ufficio.** Zip `LTT_SOLO_PC\UFFICIO_RELEASE\LTT_UFFICIO_<AAAA_MM_GG>.zip`, da caricare nella pagina Releases. In ufficio si scompatta in `C:\CASA\LTT`, così i collegamenti funzionano senza modifiche. Prima di creare lo zip si tolgono dalle **copie**, mai dagli originali, le righe di `Errori di incollamento`, `GEST_PARAMETRI_CONDOMINIO` e `TTy_SOGGCAT_Tb02...` (condominio e catasto), poi si compatta.

**I dati in CSV** (misurati il 2026-12-27 con un'esportazione di prova; colonne utili dei codici: ID, data, ruota, concorso):

| Tabella | Righe | CSV MB | Zip MB | Va su GitHub |
|---|---|---|---|---|
| `TbDATI`, tutte le estrazioni | 77.726 | 8,0 | 1,3 | sì |
| `TbAMB_ARCHIVIO` | 4.005 | 0,3 | 0,1 | sì |
| `TbAMB_CODICI` | 777.260 | 18,8 | 3,1 | sì |
| `TbAMB_CODICI_NON_ESTRATTI` | 155.430 | 4,8 | 0,6 | sì |
| `TbTERN_ARCHIVIO` | 117.480 | 12,6 | 2,3 | sì |
| `TbTERN_CODICI` | 777.260 | 19,8 | 3,8 | sì |
| `TbQUAT_CODICI` | 388.630 | 10,5 | 2,1 | sì |
| `TbQUAT_ARCHIVIO` | 2.555.190 | 282,3 | 33,3 | solo zip: il CSV supera 100 MB. Le righe sono tutte le quaterne possibili |
| `CINQ.mdb`, `QUATERNE_CODICE_AMBI` | 34,6 milioni | - | - | no: tutte le combinazioni possibili, non dati |

Gli `.mdb` sul PC non si rimpiccioliscono: togliendo i codici le ricerche con ID_AMB, ID_TERN e ID_QUAT, oggi immediate, non funzionerebbero più. Un CSV non ha indici.

## SALVATAGGI
Nella cartella `BAT` (adattati il 2026-12-27).

| Bat o file | Che cosa fa |
|---|---|
| `ZIP_7ZIP_INCREMENTALE_{CRIPTA+DECODIFICA_INTERNO}.BAT` | Doppio clic: salva tutte le cartelle e i file liberi (`RADICE`). Con i nomi, per esempio `AMB QUAT`, salva solo quelle. Dal 27/12/2026 richiama lo script unico di RUST_PROJECT, lo stesso del navigatore master (menu `S`, voce 3; regola 2.3.6) |
| `Zip_N70_ElencoFileESCLUSI.txt` | **Che cosa non salvare**, una cartella o sottocartella per riga. `SALVATAGGI` e `LOG` sono escluse sempre |
| `Zip_N70_DECODIFICA.bat`, `Zip_N70_CRIPTA.bat` | Da `.GE614` a `.zip` e ritorno: cambia solo il nome, non c'è password |

Archivi in `C:\CASA\LTT\LTT_SOLO_PC\SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>.GE614`, con l'elenco `_LISTA.TXT`. Il primo giro del giorno è completo, i successivi aggiungono i file nuovi o cambiati; gli archivi degli altri giorni non si toccano. Prima di salvare chiudere Access. Log in `C:\CASA\RUST_PROJECT\LOG\SALVATAGGI_ESTERNI`, con il riepilogo in fondo.
