# README_UFF.MD - archivio ufficiale del Lotto
Stato e cose da fare: `..\TODO_LTT.md`, sezione 2.

| File | Che cosa è |
|---|---|
| `storico.txt` | archivio ufficiale dal 07/01/1939, scaricato da https://www.brightstarlottery.it/STORICO_ESTRAZIONI_LOTTO/storico.zip |
| `UFFICIALE.csv` | lo stesso con intestazione e numero di concorso; nel ge lotto di prova è la tabella collegata `TbUFF_ARCHIVIO` |
| `schema.ini` | dice ad Access come leggere il `.csv`: non cancellarlo |
| `EXCEL\` | estrazioni 2020-2026 in Excel, con i numeri dell'archivio ufficiale. Confrontate con http://www.agarymathematics.net/estrazioni-lotto.asp, che ha 9 date mancanti, 4 sbagliate e 4 estrazioni con i numeri di un altro giorno |
| `MDB\08_UFF_DATI.mdb` | proprietario: `P08_UFF_TB01_ESTRAZIONI`, `P08_UFF_TB02_SCARICHI`, `P08_UFF_TB51_DEF_RUOTE` |
| `MDB\08_UFF_GE.mdb` | gestore per navigare e controllare (non ancora creato) |
| `ACCESS_SRC\` | sorgenti: `CREA_UFF.ps1` crea i due database; il modulo `…Mdl_01_SCARICO` serve anche al ge lotto |
