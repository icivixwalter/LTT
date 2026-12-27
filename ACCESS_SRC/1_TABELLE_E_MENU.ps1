param([string]$P='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO',[string]$G='GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
$ErrorActionPreference='Stop'; $S=$PSScriptRoot; $U='C:\CASA\LTT\LTT\UFF'; $f="$P\$G"
# microcartella
foreach($x in $U,"$U\EXCEL"){ if(!(Test-Path $x)){ [void](New-Item -ItemType Directory $x) } }
if(!(Test-Path "$U\storico.txt")){ Copy-Item "$P\FONTI\storico.txt" $U }
Get-ChildItem "$P\FONTI\ESTRAZIONI_20*.xlsx" -EA SilentlyContinue | %{ if(!(Test-Path "$U\EXCEL\$($_.Name)")){ Copy-Item $_.FullName "$U\EXCEL" } }
if(!(Test-Path "$U\UFFICIALE.csv")){ [IO.File]::WriteAllText("$U\UFFICIALE.csv","ESTRAZIONE;RUOTA;N1;N2;N3;N4;N5;NRO_ANNO`r`n07/01/1939;BA;58;22;47;49;69;1`r`n") }
[IO.File]::WriteAllText("$U\schema.ini","[UFFICIALE.csv]`r`nColNameHeader=True`r`nFormat=Delimited(;)`r`nDateTimeFormat=dd/mm/yyyy`r`nCharacterSet=ANSI`r`nMaxScanRows=0`r`nCol1=ESTRAZIONE DateTime`r`nCol2=RUOTA Text Width 2`r`nCol3=N1 Short`r`nCol4=N2 Short`r`nCol5=N3 Short`r`nCol6=N4 Short`r`nCol7=N5 Short`r`nCol8=NRO_ANNO Short`r`n")
# collegamenti e tabelle
$e=New-Object -ComObject DAO.DBEngine.120; $d=$e.OpenDatabase($f,$true); $n=0
foreach($t in @($d.TableDefs)){ if($t.Connect -match '^;DATABASE=C:\\CASA\\LTT\\LTT\\(?!PROVA_)(.+)$'){ $t.Connect=";DATABASE=$P\$($matches[1])"; $t.RefreshLink(); $n++ } }
"collegamenti spostati sulla copia: $n"
$d.TableDefs.Refresh(); $nomi=@($d.TableDefs|%{$_.Name})
foreach($x in 'UFF_TbPARAM','UFF_TbRIEPILOGO','UFF_TbDIFFERENZE','UFF_TbNUOVE','UFF_TbTMP','UFF_TbAIUTO','UFF_TbCONCORSI','TbUFF_ARCHIVIO'){ if($nomi -contains $x){ $d.TableDefs.Delete($x) } }
$d.Execute("CREATE TABLE UFF_TbPARAM (ID LONG CONSTRAINT PK PRIMARY KEY, CARTELLA TEXT(200), DAL DATETIME, AL DATETIME, AMB_NE_DAL DATETIME, TERN_NE_DAL DATETIME, QUAT_NE_DAL DATETIME, ULT_SCARICO DATETIME, ULT_MESSAGGIO MEMO)",128)
$d.Execute("INSERT INTO UFF_TbPARAM (ID,CARTELLA,DAL,AL,AMB_NE_DAL,TERN_NE_DAL,QUAT_NE_DAL) VALUES (1,'$U',#1/7/1939#,#12/31/2020#,#1/1/2019#,#1/7/1939#,#1/7/1939#)",128)
$d.Execute("CREATE TABLE UFF_TbRIEPILOGO (ANNO LONG CONSTRAINT PK PRIMARY KEY, ESTRAZIONI LONG, RUOTE_UFF LONG, RUOTE_ARCH LONG, MANCANO LONG, DIVERSE LONG, IN_PIU LONG, ORDINE LONG, SENZA_NUMERO LONG, AMBI_KO LONG, TERNI_KO LONG, QUAT_KO LONG, ESITO TEXT(40))",128)
$d.Execute("CREATE TABLE UFF_TbDIFFERENZE (ID COUNTER CONSTRAINT PK PRIMARY KEY, ANNO LONG, NRO_ANNO SHORT, ESTRAZIONE DATETIME, RUOTA TEXT(2), TIPO TEXT(40), ARCHIVIO TEXT(20), UFFICIALE TEXT(20))",128)
$d.Execute("CREATE TABLE UFF_TbNUOVE (ID COUNTER CONSTRAINT PK PRIMARY KEY, CARICARE YESNO, ESTRAZIONE DATETIME, NRO_ANNO SHORT, RUOTA TEXT(2), E1 SHORT, E2 SHORT, E3 SHORT, E4 SHORT, E5 SHORT, ESITO TEXT(80), FONTE TEXT(60))",128)
$d.Execute("CREATE TABLE UFF_TbTMP (ID LONG CONSTRAINT PK PRIMARY KEY, ESTRAZIONE DATETIME, RUOTA TEXT(2), E1 SHORT, E2 SHORT, E3 SHORT, E4 SHORT, E5 SHORT, O1 SHORT, O2 SHORT, O3 SHORT, O4 SHORT, O5 SHORT, Concorso TEXT(50), NRO_ANNO SHORT, ID_ARCH LONG, DATA_SALV DATETIME)",128)
$d.Execute("CREATE TABLE UFF_TbCONCORSI (ESTRAZIONE DATETIME CONSTRAINT PK PRIMARY KEY, ANNO LONG, NRO_ANNO SHORT, MESE SHORT, RUOTE SHORT, RUOTE_UFF SHORT, ESITO TEXT(40))",128)
$d.Execute("CREATE TABLE UFF_TbAIUTO (ID LONG CONSTRAINT PK PRIMARY KEY, ARGOMENTO TEXT(60), TESTO MEMO)",128)
$r=$d.OpenRecordset('UFF_TbAIUTO'); $i=0; $js=ConvertFrom-Json ([IO.File]::ReadAllText("$S\aiuto.json")); foreach($a in $js){ $i++; $r.AddNew(); $r.Fields.Item('ID').Value=$i; $r.Fields.Item('ARGOMENTO').Value=[string]$a[0]; $r.Fields.Item('TESTO').Value=[string]($a[1] -replace "`n","`r`n"); $r.Update() }; $r.Close()
$t=$d.CreateTableDef('TbUFF_ARCHIVIO'); $t.Connect="Text;DSN=;FMT=Delimited;HDR=YES;DATABASE=$U"; $t.SourceTableName='UFFICIALE.csv'; $d.TableDefs.Append($t)
# menu e comandi (nell'archivio UTILTT della copia)
$cod='LOTTO_CONTROLLO_UFFICIALE_33001-33500_PG_01'; $att='CONTROLLO UFFICIALE'
$d.Execute("DELETE FROM GEST_Tb01_N01_PARAM_OGGETTI WHERE CODOGGETTO='$cod'",128); $d.Execute("DELETE FROM GEST_MENU WHERE SwitchboardID=416",128)
$d.Execute("UPDATE GEST_MENU SET ItemText='$att', Argument='416' WHERE SwitchboardID=41 AND ItemNumber=4",128)
$d.Execute("INSERT INTO GEST_MENU (SwitchboardID,ItemNumber,ItemText,Command) VALUES (416,0,'Menu CONTROLLO UFFICIALE',0)",128)
$r=$d.OpenRecordset('SELECT * FROM GEST_Tb01_N01_PARAM_OGGETTI')
function Riga($nr,$tipo,$prop,$val,$nome,$ev,$ae,$nota){ $r.AddNew(); $h=@{CODOGGETTO=$cod;NOMEOGGETTO=$nome;NOTA_OGGETTO=$nota;TIPOGGETTO=$tipo;PROPRIETA=$prop;VALOREPROPRIETA=$val;EVENTO=$ev;ATTIVITAEVENTO=$ae;CODATTIVITA=$att;NROGGETTO=$nr}; foreach($k in $h.Keys){ [string]$v="$($h[$k])"; if($v -ne ''){ $r.Fields.Item($k).Value=$v } }; $r.Update() }
$pg=@('CONTROLLO','DIFFERENZE','NUOVE ESTRAZIONI','CONCORSI','AIUTO'); $sf=@('UFF_Frm01_S01_CONTROLLO','UFF_Frm01_S02_DIFFERENZE','UFF_Frm01_S03_NUOVE','UFF_Frm01_S06_CONCORSI','UFF_Frm01_S04_AIUTO')
for($i=1;$i -le 11;$i++){ $z='{0:00}' -f $i; $b=33000+10*$i; $v=$i -le 5
 Riga $b "Pg_$z" 'Caption' $(if($v){$pg[$i-1]}else{'?'}) "Pagina $i"; Riga ($b+1) "Pg_$z" 'Visible' "$v" "Pagina $i"; if($v){ Riga ($b+2) "SottForm_Pg_$z" 'SourceObject' $sf[$i-1] "Pagina $i" } }
$cm=@{2=@('Scarica Ufficiale','UFF_SCARICA');3=@('Verifica Archivi','UFF_VERIFICA');4=@('Correggi Archivi','UFF_CORREGGI');5=@('Nuove da Ufficiale','UFF_NUOVE');6=@('Nuove da Excel','UFF_EXCEL');7=@('Carica Nuove','UFF_CARICA');8=@('Ricalcola Non Estr.','UFF_RICALCOLA');9=@('Aiuto','UFF_AIUTO');10=@('Controllo Concorsi','UFF_CONCORSI');11=@('Stop Proc.','Stop Procedura')}
foreach($i in 2..11){ $z='{0:00}' -f $i; $b=33200+10*$i; $c=$cm[$i]; Riga $b "Cmd_$z" 'Caption' $c[0] 'Comando Form'; Riga ($b+1) "Cmd_$z" 'Visible' 'True' 'Comando Form'; Riga ($b+2) "Cmd_$z" 'Enabled' 'True' 'Comando Form'
 if($c[1]){ Riga ($b+3) "Cmd_$z" 'Value' '' $c[1] 'Click' $(if($i -eq 11){'EseguiRoutine_11'}else{'EseguiRoutine_01'}) $c[0] } }
$r.Close(); $d.Close(); [void][Runtime.InteropServices.Marshal]::ReleaseComObject($e)
"tabelle, collegamento al csv e menu: fatti"
