<#
 CREA_UFF.ps1 - crea il proprietario UFF\MDB\08_UFF_DATI.mdb (solo tabelle) e il gestore UFF\MDB\08_UFF_GE.mdb (query, finestra, codice).
 Regole di C:\CASA\RUST_PROJECT\97_REGOLE\REGOLE.md: nomi 4.2, Description 4.5, query come oggetti 5.1.7, _DATI e _GE 5.2.3, una finestra 5.2.13.
 Il proprietario non si rifà se c'è già. Il gestore non ha dati: si rifà quando si vuole, con 08_UFF_GE chiuso.
 Uso: powershell -NoProfile -ExecutionPolicy Bypass -File CREA_UFF.ps1
#>
param([switch]$Maschere)
$ErrorActionPreference='Stop'; $Src=$PSScriptRoot; $Uff=Split-Path -Parent $Src; $Mdb="$Uff\MDB"; $Dati="$Mdb\08_UFF_DATI.mdb"; $Ge="$Mdb\08_UFF_GE.mdb"
$TbDati='C:\CASA\LTT\LTT\DATI\DATI.mdb'      # lotto personale: collegato solo per il confronto
[void](New-Item -ItemType Directory -Force $Mdb); $ansi=[Text.Encoding]::GetEncoding(1252)
$nuovo="$Mdb\08_UFF_GE_NUOVO.mdb"
function Descrivi($o,$t){ try{ $o.Properties.Item('Description').Value=$t }catch{ $o.Properties.Append($o.CreateProperty('Description',10,$t)) } }
if(!$Maschere){
$e=New-Object -ComObject DAO.DBEngine.120
if(!(Test-Path $Dati)){
 $d=$e.CreateDatabase($Dati,';LANGID=0x0410;CP=1252;COUNTRY=0',64); $com='ATTIVO BIT, DATA_INS DATETIME, DATA_MOD DATETIME, [NOTE] TEXT(255)'
 $d.Execute("CREATE TABLE P08_UFF_TB01_ESTRAZIONI (ID COUNTER CONSTRAINT PK PRIMARY KEY, DATA_ESTR DATETIME NOT NULL, ANNO SHORT, NRO_ANNO SHORT, RUOTA TEXT(2) NOT NULL, E1 SHORT, E2 SHORT, E3 SHORT, E4 SHORT, E5 SHORT, $com)",128)
 $d.Execute('CREATE UNIQUE INDEX UK_DATA_RUOTA ON P08_UFF_TB01_ESTRAZIONI (DATA_ESTR, RUOTA)',128); $d.Execute('CREATE INDEX IX_ANNO ON P08_UFF_TB01_ESTRAZIONI (ANNO, NRO_ANNO)',128)
 $d.Execute("CREATE TABLE P08_UFF_TB02_SCARICHI (ID COUNTER CONSTRAINT PK PRIMARY KEY, DATA_LETTURA DATETIME, CONCORSI LONG, RIGHE LONG, DAL DATETIME, AL DATETIME, NUOVE LONG, CAMBIATE LONG, TOLTE LONG, $com)",128)
 $d.Execute("CREATE TABLE P08_UFF_TB51_DEF_RUOTE (ID COUNTER CONSTRAINT PK PRIMARY KEY, RUOTA TEXT(2) NOT NULL CONSTRAINT UK_RUOTA UNIQUE, NOME TEXT(20), ORDINE SHORT, $com)",128)
 $i=0; foreach($r in 'BA=Bari','CA=Cagliari','FI=Firenze','GE=Genova','MI=Milano','NA=Napoli','PA=Palermo','RM=Roma','TO=Torino','VE=Venezia','RN=Nazionale'){ $i++; $p=$r -split '='; $d.Execute("INSERT INTO P08_UFF_TB51_DEF_RUOTE (RUOTA,NOME,ORDINE,ATTIVO,DATA_INS) VALUES ('$($p[0])','$($p[1])',$i,True,Now())",128) }
 $d.TableDefs.Refresh(); Descrivi $d.TableDefs.Item('P08_UFF_TB01_ESTRAZIONI') 'Estrazioni ufficiali del Lotto dal 1939: una riga per data e ruota'; Descrivi $d.TableDefs.Item('P08_UFF_TB02_SCARICHI') 'Ogni lettura dell''archivio ufficiale e che cosa ha cambiato'; Descrivi $d.TableDefs.Item('P08_UFF_TB51_DEF_RUOTE') 'Ruote: sigla, nome, ordine'
 $d.Close(); 'proprietario creato'
}else{ 'proprietario presente: non toccato' }
if(Test-Path ($Ge -replace 'mdb$','ldb')){ throw '08_UFF_GE.mdb è aperto: chiuderlo' }
if(Test-Path $nuovo){ Remove-Item $nuovo }
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1; $esito=2
try{
 $a.NewCurrentDatabase($nuovo,10); $d=$a.CurrentDb()
 foreach($t in 'P08_UFF_TB01_ESTRAZIONI','P08_UFF_TB02_SCARICHI','P08_UFF_TB51_DEF_RUOTE','TbDATI'){ $l=$d.CreateTableDef($t); $l.Connect=";DATABASE=$(if($t -eq 'TbDATI'){$TbDati}else{$Dati})"; $l.SourceTableName=$t; $d.TableDefs.Append($l) }
 $d.TableDefs.Refresh()
 Descrivi $d.TableDefs.Item('TbDATI') 'Estrazioni del lotto personale: sola lettura, serve al confronto'
 foreach($t in 'P08_UFF_TB01_ESTRAZIONI','P08_UFF_TB02_SCARICHI','P08_UFF_TB51_DEF_RUOTE'){ Descrivi $d.TableDefs.Item($t) "Collegata a 08_UFF_DATI.mdb" }
 $tmp=Join-Path $env:TEMP "UFF_$PID.txt"
 foreach($m in 'P08_UFF_TB00_Mdl_01_SCARICO=Scarico e aggiornamento dell''archivio ufficiale','P08_UFF_TB00_Mdl_02_GESTIONE=Filtri, orologio e comandi della finestra'){ $n,$desc=$m -split '=',2; [IO.File]::WriteAllText($tmp,[IO.File]::ReadAllText("$Src\$n.bas",[Text.Encoding]::UTF8),$ansi); $a.LoadFromText(5,$n,$tmp); $dm=$a.CurrentDb().Containers.Item('Modules').Documents; $dm.Refresh(); Descrivi $dm.Item($n) $desc }
 $q=[IO.File]::ReadAllText("$Src\P08_UFF_QUERY.sql",[Text.Encoding]::UTF8) -replace "`r",''; $nq=0
 foreach($m in [regex]::Matches($q,'(?m)^-- QUERY (\S+) \| (.+)\n(.+)$')){ $x=$d.CreateQueryDef($m.Groups[1].Value,$m.Groups[3].Value); Descrivi $x $m.Groups[2].Value; $nq++ }; "query: $nq"
 $a.VBE.MainWindow.Visible=$true; $a.VBE.CommandBars.FindControl(1,578).Execute(); "moduli compilati: $($a.IsCompiled)"; $a.VBE.MainWindow.Visible=$false
 $esito=1
}catch{ "ERRORE riga $($_.InvocationInfo.ScriptLineNumber): $_" }finally{ $a.Quit($esito) }
# Access si chiude davvero solo quando nessuna variabile lo tiene: finché non è chiuso il file resta bloccato
foreach($v in 'd','dm','l','x','c','m','o'){ Set-Variable $v $null }; [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($a); $a=$null; [GC]::Collect(); [GC]::WaitForPendingFinalizers(); [GC]::Collect()
$z=0; while((Test-Path ($nuovo -replace 'mdb$','ldb')) -and $z -lt 20){ Start-Sleep 1; $z++ }
if($esito -ne 1){ exit 1 }
# seconda fase in un altro processo: le maschere nascono con codice e query già salvati
& powershell -NoProfile -ExecutionPolicy Bypass -File $PSCommandPath -Maschere; exit $LASTEXITCODE
}
Start-Sleep 1; $a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1; $esito=2; $fase=''
try{
 $a.OpenCurrentDatabase([string]$nuovo); $d=$a.CurrentDb(); "riaperto: $($d.Name)"
 # pagine: servizio, titolo, query, colonne larghe (twip)
 $pag=@(@('NAVIGAZIONE','Quadro dell''anno','P08_UFF_TB01_QrySlc_01_QUADRO'),@('NAVIGAZIONE','Concorso','P08_UFF_TB01_QrySlc_02_CONCORSO'),@('NAVIGAZIONE','Cerca numeri','P08_UFF_TB01_QrySlc_03_CERCA'),@('NAVIGAZIONE','Frequenza dei numeri','P08_UFF_TB01_QrySlc_05_FREQUENZA'),
  @('CONTROLLI','Contro il lotto personale','P08_UFF_TB01_QrySlc_14_CONTRO_LOTTO'),@('CONTROLLI','Solo nel lotto personale','P08_UFF_TB01_QrySlc_15_SOLO_LOTTO'),@('CONTROLLI','Riepilogo per anno','P08_UFF_TB01_QrySlc_11_ANNI'),@('CONTROLLI','Ruote mancanti','P08_UFF_TB01_QrySlc_12_INCOMPLETI'),@('CONTROLLI','Righe non valide','P08_UFF_TB01_QrySlc_13_NON_VALIDE'),
  @('ARCHIVIO','Scarichi','P08_UFF_TB02_QrySlc_01_SCARICHI'))
 $GRI=12632256;$GIA=10092543;$AZZ=16777164;$BLU=8388608; $d.QueryDefs.Refresh(); $sub=@()
 foreach($p in $pag){ Write-Verbose $p[2]; $fase=$p[2]; $x=$a.CreateForm(); $x.RecordSource=$p[2]; $x.DefaultView=2; $x.AllowEdits=$false; $x.AllowAdditions=$false; $x.AllowDeletions=$false; $y=0
  foreach($c in @($d.QueryDefs.Item($p[2]).Fields)){ $k=$a.CreateControl($x.Name,109,0,'',$c.Name,1500,$y,1500,300); $k.Name="TXT_$($c.Name)"; $l=$a.CreateControl($x.Name,100,0,$k.Name,'',50,$y,1400,300); $l.Caption=$c.Name -replace '_',' '; $k.TextAlign=2
   $k.ColumnWidth=$(switch -Regex ($c.Name){ '^..$' {if($c.Name -match '^E\d$'){600}else{1650}} 'UFFICIALE|PERSONALE' {2200} 'NOTA|CHE_COSA' {3800} 'DATA_LETTURA' {2100} default {1500} }); if($c.Type -eq 8 -and $c.Name -ne 'DATA_LETTURA'){ $k.Format='dd/mm/yyyy' }; $y+=320 }
  $x.DatasheetFontHeight=11; $v=$x.Name; $n=$p[2] -replace 'QrySlc','Frm'; $a.DoCmd.Save(2,$v); $a.DoCmd.Close(2,$v,1); $a.DoCmd.Rename($n,2,$v); $sub+=$n }
 # finestra unica
 $x=$a.CreateForm(); $f=$x.Name; $x.Caption='Archivio ufficiale del Lotto'; $x.DefaultView=0; $x.RecordSelectors=$false; $x.NavigationButtons=$false; $x.DividingLines=$false; $x.ScrollBars=0; $x.AutoCenter=$true; $x.TimerInterval=1000; $x.Width=20000; $x.Section(0).Height=11000; $x.Section(0).BackColor=$GRI
 function K($t,$l,$tp,$w,$h,$n){ $c=$a.CreateControl($f,$t,0,'','',$l,$tp,$w,$h); $c.Name=$n; ,$c }
 function L($s,$l,$tp,$w,$dim,$n){ $c=K 100 $l $tp $w ($dim*30) $n; $c.Caption=$s; $c.FontName='Arial'; $c.FontSize=$dim; $c.FontWeight=700; $c.ForeColor=$BLU; ,$c }
 $c=K 101 0 0 20000 1000 'BOX_TESTA'; $c.BackStyle=1; $c.BackColor=$AZZ; $c.BorderStyle=0
 [void](L 'ARCHIVIO UFFICIALE DEL LOTTO' 150 90 7500 16 'LBL_TITOLO'); $c=L '00:00:00' 16200 90 2000 16 'LBL_ORA'; $c=L 'Pronto' 150 580 9000 10 'LBL_STATO'
 $c=K 101 9300 600 6600 260 'BOX_FONDO'; $c.BackStyle=1; $c.BackColor=16777215; $c=K 101 9300 600 60 260 'BOX_BARRA'; $c.BackStyle=1; $c.BackColor=32768; $c.BorderStyle=0
 $c=K 104 18350 180 1500 600 'CMD_CHIUDI'; $c.Caption='Chiudi'; $c.FontWeight=700; $c.OnClick='[Event Procedure]'
 $pos=150; foreach($q2 in @('Anno','CBO_ANNO',900,"SELECT DISTINCT ANNO FROM P08_UFF_TB01_ESTRAZIONI ORDER BY ANNO DESC"),@('Concorso','CBO_CONCORSO',2500,''),@('Ruota','CBO_RUOTA',1700,"SELECT '(tutte)' AS R, '(tutte)' AS N, 0 AS O FROM P08_UFF_TB51_DEF_RUOTE WHERE ORDINE=1 UNION SELECT RUOTA, NOME, ORDINE FROM P08_UFF_TB51_DEF_RUOTE ORDER BY 3")){
  $wl=$q2[0].Length*125+100; [void](L $q2[0] $pos 1130 $wl 11 "LBL_$($q2[1])"); $c=K 111 ($pos+$wl) 1100 $q2[2] 380 $q2[1]; $c.RowSourceType='Table/Query'; $c.RowSource=$q2[3]; $c.LimitToList=$true; $c.BackColor=$GIA; $c.FontSize=11; $c.AfterUpdate='[Event Procedure]'
  if($q2[1] -eq 'CBO_CONCORSO'){ $c.ColumnCount=3; $c.ColumnWidths='0;700;1600'; $c.BoundColumn=1 }; if($q2[1] -eq 'CBO_RUOTA'){ $c.ColumnCount=3; $c.ColumnWidths='0;1700;0' }; $pos+=$wl+$q2[2]+300 }
 [void](L 'Numeri' $pos 1130 850 11 'LBL_NUMERI'); $c=K 109 ($pos+850) 1100 2300 380 'TXT_NUMERI'; $c.BackColor=$GIA; $c.FontSize=11; $c.AfterUpdate='[Event Procedure]'; $c.ControlTipText='Da uno a cinque numeri separati da spazio: si leggono in Cerca numeri'
 $l=150; foreach($s in 'NAVIGAZIONE','CONTROLLI','ARCHIVIO'){ $c=K 104 $l 1650 2600 480 "CMD_$s"; $c.Caption=$s; $c.FontWeight=700; $c.FontSize=11; $c.OnClick='[Event Procedure]'; $l+=2750 }
 $c=K 101 100 1600 2700 580 'BOX_SCELTO'; $c.BackStyle=1; $c.BackColor=65535; $c.BorderStyle=0; $a.DoCmd.SetWarnings($false)
 $c=K 104 13100 1650 3300 480 'CMD_SCARICA'; $c.Caption='Scarica da internet'; $c.OnClick='[Event Procedure]'; $c=K 104 16550 1650 3300 480 'CMD_RILEGGI'; $c.Caption='Rileggi storico.txt'; $c.OnClick='[Event Procedure]'
 $tab=K 123 100 2250 19750 8600 'TAB_PAGINE'; while($tab.Pages.Count -lt $pag.Count){ [void]$tab.Pages.Add() }
 for($i=0;$i -lt $pag.Count;$i++){ $pg=$tab.Pages.Item($i); $pg.Name="PAG_$('{0:00}' -f ($i+1))"; $pg.Caption=$pag[$i][1]; $pg.Tag=$pag[$i][0]; $c=$a.CreateControl($f,112,0,$pg.Name,'',250,2750,19450,7950); $c.Name="Sfr_$('{0:00}' -f ($i+1))"; $c.SourceObject=$sub[$i] }
 foreach($ev in 'OnLoad','OnTimer'){ $x.$ev='[Event Procedure]' }; $x.HasModule=$true; $x.Module.AddFromString([IO.File]::ReadAllText("$Src\P08_UFF_TB00_Frm_01_GESTIONE.txt",[Text.Encoding]::UTF8))
 $a.DoCmd.RunCommand(53) 2>$null; $a.DoCmd.Save(2,$f); $a.DoCmd.Close(2,$f,1); $a.DoCmd.Rename('P08_UFF_TB00_Frm_01_GESTIONE',2,$f)
 $doc=$a.CurrentDb().Containers.Item('Forms').Documents; $doc.Refresh(); Descrivi $doc.Item('P08_UFF_TB00_Frm_01_GESTIONE') 'Finestra unica: navigazione, controlli e scarico dell''archivio ufficiale'; for($i=0;$i -lt $sub.Count;$i++){ Descrivi $doc.Item($sub[$i]) "Pagina $($pag[$i][1])" }
 foreach($p in @(@('StartupForm',10,'P08_UFF_TB00_Frm_01_GESTIONE'),@('AppTitle',10,'Archivio ufficiale del Lotto'),@('Auto Compact',4,0))){ try{ $d.Properties.Append($d.CreateProperty($p[0],$p[1],$p[2])) }catch{ try{ $d.Properties.Item($p[0]).Value=$p[2] }catch{} } }
 $a.VBE.MainWindow.Visible=$true; $a.VBE.CommandBars.FindControl(1,578).Execute(); "IsCompiled=$($a.IsCompiled)"
 if(!$a.IsCompiled){ $c=$a.VBE.ActiveCodePane; $l=0;$r1=0;$l2=0;$r2=0; if($c){ $c.GetSelection([ref]$l,[ref]$r1,[ref]$l2,[ref]$r2); "$($c.CodeModule.Parent.Name) riga $l : $($c.CodeModule.Lines($l,1))" } }; $a.VBE.MainWindow.Visible=$false; $esito=1
}catch{ "ERRORE riga $($_.InvocationInfo.ScriptLineNumber) ($fase): $_" }finally{ $a.Quit($esito) }
if($esito -eq 1){ Start-Sleep 1; if(Test-Path $Ge){ Move-Item $Ge "$Mdb\08_UFF_GE_BAK_$(Get-Date -f yyyyMMdd_HHmmss).mdb" }; Move-Item $nuovo $Ge; 'gestore creato' }
