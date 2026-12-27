param([string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
# i sorgenti sono in UTF-8, Access li vuole ANSI: si preparano in una cartella temporanea
$T=Join-Path $env:TEMP 'UFF_SRC'; [void](New-Item -ItemType Directory -Force $T); $ansi=[Text.Encoding]::GetEncoding(1252)
[IO.File]::WriteAllText("$T\mod.txt",([IO.File]::ReadAllText("$PSScriptRoot\UFF_Mdl01_CONTROLLO_UFFICIALE.txt",[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),$ansi)
[IO.File]::WriteAllText("$T\scarico.txt",([IO.File]::ReadAllText('C:\CASA\LTT\LTT\UFF\ACCESS_SRC\P08_UFF_TB00_Mdl_01_SCARICO.bas',[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),$ansi)
[IO.File]::WriteAllText("$T\att.txt",([IO.File]::ReadAllText("$PSScriptRoot\ATT_Mdl01_ATTIVITA_TMP.txt",[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),$ansi)
$S=$PSScriptRoot; $ErrorActionPreference='Stop'; $esito=2
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1
try{
 $a.OpenCurrentDatabase($f); $a.DoCmd.SetWarnings($false)
 foreach($n in @($a.CurrentProject.AllForms|%{$_.Name}|?{$_ -like 'UFF_Frm01*'})){ $a.DoCmd.DeleteObject(2,$n) }
 if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains 'UFF_Mdl01_CONTROLLO_UFFICIALE'){ $a.DoCmd.DeleteObject(5,'UFF_Mdl01_CONTROLLO_UFFICIALE') }
 $a.LoadFromText(5,'UFF_Mdl01_CONTROLLO_UFFICIALE',"$T\mod.txt")
 if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains 'P08_UFF_TB00_Mdl_01_SCARICO'){ $a.DoCmd.DeleteObject(5,'P08_UFF_TB00_Mdl_01_SCARICO') }; $a.LoadFromText(5,'P08_UFF_TB00_Mdl_01_SCARICO',"$T\scarico.txt"); if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains 'ATT_Mdl01_ATTIVITA_TMP'){ $a.DoCmd.DeleteObject(5,'ATT_Mdl01_ATTIVITA_TMP') }; $a.LoadFromText(5,'ATT_Mdl01_ATTIVITA_TMP',"$T\att.txt")
 $GRI=12632256;$GIA=10092543;$AZZ=16777164;$BLU=8388608
 function Crea($rs,$vista){ $x=$a.CreateForm(); $x.RecordSource=$rs; $x.DefaultView=$vista; $x.RecordSelectors=$false; $x.NavigationButtons=($vista -eq 1); $x.DividingLines=$false; $x.ScrollBars=$(if($vista -eq 1){2}else{0}); $x.Section(0).BackColor=$GRI; ,$x }
 function Ctl($x,$tipo,$sez,$src,$l,$t,$w,$h,$nome){ $c=$a.CreateControl($x.Name,$tipo,$sez,'',$src,$l,$t,$w,$h); if($nome){$c.Name=$nome}; ,$c }
 function Eti($x,$sez,$txt,$l,$t,$w,$h,$dim,$gr,$nome,$col=$BLU){ $c=Ctl $x 100 $sez '' $l $t $w $h $nome; $c.Caption=$txt; $c.FontName='Arial'; $c.FontSize=$dim; $c.FontWeight=$(if($gr){700}else{400}); $c.ForeColor=$col; ,$c }
 function Cas($x,$sez,$src,$l,$t,$w,$h,$nome,$lock=$true){ $c=Ctl $x 109 $sez $src $l $t $w $h $nome; $c.FontName='Arial'; $c.FontSize=10; $c.BorderStyle=1; $c.SpecialEffect=0; if($lock){$c.Locked=$true; $c.BackColor=16777215}else{$c.BackColor=$GIA}; ,$c }
 function Salva($x,$nome,$cod){ if($cod){ $x.HasModule=$true; $x.Module.AddFromString($cod) }; $v=$x.Name; $a.DoCmd.Save(2,$v); $a.DoCmd.Close(2,$v,1); $a.DoCmd.Rename($nome,2,$v); $nome }
 function Elenco($rs,$nome,$col,$largh,$cod,$edit){
  $x=Crea $rs 1; $a.DoCmd.RunCommand(36) # intestazione e piè di pagina
  $x.AllowAdditions=$false; $x.AllowDeletions=$false; $x.AllowEdits=[bool]$edit; $x.Section(2).Height=0; $x.Section(1).Height=330; $x.Section(1).BackColor=$AZZ; $l=60
  foreach($c in $col){ $e=Eti $x 1 $c[1] $l 30 $c[2] 270 9 $true ''; $e.TextAlign=2; if($c[0] -eq 'CARICARE'){ $k=Ctl $x 106 0 $c[0] ($l+[int]($c[2]/2)-100) 40 240 240 $c[0] } else { $k=Cas $x 0 $c[0] $l 15 $c[2] 285 $c[0]; $k.TextAlign=$c[3]; if($c[0] -eq 'ESTRAZIONE'){ $k.Format='dd/mm/yyyy' } }; $l+=$c[2]+15 }
  $x.Section(0).Height=315; $x.Width=$largh; foreach($p in $cod.Eventi){ $q=$x.Controls.Item($p[0]); $q.($p[1])='[Event Procedure]' }; Salva $x $nome $cod.Testo }
 # riepilogo per anno
 Elenco 'SELECT * FROM UFF_TbRIEPILOGO ORDER BY ANNO' 'UFF_Frm01_S05_RIEPILOGO' @(@('ANNO','ANNO',800,2),@('ESTRAZIONI','ESTRAZ.',950,2),@('RUOTE_UFF','RUOTE UFF.',1250,2),@('RUOTE_ARCH','RUOTE ARCH.',1350,2),@('MANCANO','MANCANO',1100,2),@('DIVERSE','DIVERSE',1000,2),@('IN_PIU',"IN PIU'",850,2),@('ORDINE','ORDINE',950,2),@('SENZA_NUMERO','SENZA N.',1050,2),@('AMBI_KO','AMBI',800,2),@('TERNI_KO','TERNI',800,2),@('QUAT_KO','QUATERNE',1150,2),@('ESITO','ESITO',2500,2)) 15000 @{Eventi=@(,@('ANNO','OnDblClick'));Testo="Private Sub ANNO_DblClick(Cancel As Integer)`r`n    Dim g As Object`r`n    On Error Resume Next`r`n    Set g = Forms(`"AAGESTFrm01_N01_GESTIONI`")`r`n    g!SottForm_Pg_02.Form.Filter = `"ANNO=`" & Me!ANNO`r`n    g!SottForm_Pg_02.Form.FilterOn = True`r`n    g!TabCtl_01 = 1`r`nEnd Sub`r`n"} $false
 # differenze
 $x=Crea 'SELECT * FROM UFF_TbDIFFERENZE ORDER BY ESTRAZIONE, ID' 1; $a.DoCmd.RunCommand(36); $x.AllowAdditions=$false; $x.AllowDeletions=$false; $x.Section(2).Height=0; $x.Section(1).Height=960; $x.Section(1).BackColor=$AZZ
 [void](Eti $x 1 'Mostra' 60 120 900 300 11 $true ''); $c=Ctl $x 111 1 '' 1000 90 4200 340 'CMB_TIPO'; $c.RowSourceType='Table/Query'; $c.RowSource="SELECT '(tutte)' AS T FROM UFF_TbPARAM UNION SELECT TIPO FROM UFF_TbDIFFERENZE"; $c.BackColor=$GIA; $c.FontSize=10; $c.AfterUpdate='[Event Procedure]'
 [void](Eti $x 1 'Anno' 5500 120 700 300 11 $true ''); $c=Cas $x 1 '' 6250 90 1000 340 'TXT_ANNO' $false; $c.AfterUpdate='[Event Procedure]'
 [void](Eti $x 1 "Una riga per ogni ruota da sistemare. Per correggerle tutte: Correggi Archivi." 7600 120 9500 300 10 $false ''); $l=60
 foreach($c in @(@('ANNO','ANNO',900),@('NRO_ANNO','N. ESTR.',1100),@('ESTRAZIONE','DATA',1500),@('RUOTA','RUOTA',900),@('TIPO','CHE COSA NON VA',4300),@('ARCHIVIO','NEL TUO ARCHIVIO',3000),@('UFFICIALE','UFFICIALE',3000))){ $e=Eti $x 1 $c[1] $l 600 $c[2] 300 10 $true ''; $e.TextAlign=2; $k=Cas $x 0 $c[0] $l 15 $c[2] 300 $c[0]; $k.TextAlign=2; if($c[0] -eq 'ESTRAZIONE'){ $k.Format='dd/mm/yyyy' }; $l+=$c[2]+15 }
 $x.Section(0).Height=330; $x.Width=17500
 Salva $x 'UFF_Frm01_S02_DIFFERENZE' "Private Sub CMB_TIPO_AfterUpdate()`r`n    Filtra`r`nEnd Sub`r`n`r`nPrivate Sub TXT_ANNO_AfterUpdate()`r`n    Filtra`r`nEnd Sub`r`n`r`nPrivate Sub Filtra()`r`n    Dim s As String`r`n    If Len(Nz(Me!CMB_TIPO, `"`")) > 0 And Nz(Me!CMB_TIPO, `"`") <> `"(tutte)`" Then s = `" AND TIPO='`" & Replace(Me!CMB_TIPO, `"'`", `"''`") & `"'`"`r`n    If Val(Nz(Me!TXT_ANNO, 0)) > 0 Then s = s & `" AND ANNO=`" & Val(Me!TXT_ANNO)`r`n    Me.Filter = Mid(s, 6)`r`n    Me.FilterOn = (Len(s) > 0)`r`nEnd Sub`r`n"
 # nuove estrazioni
 Elenco 'SELECT * FROM UFF_TbNUOVE ORDER BY ESTRAZIONE, ID' 'UFF_Frm01_S03_NUOVE' @(@('CARICARE','CARICARE',1200,2),@('ESTRAZIONE','DATA',1500,2),@('NRO_ANNO','N. ESTR.',1100,2),@('RUOTA','RUOTA',900,2),@('E1','1',600,2),@('E2','2',600,2),@('E3','3',600,2),@('E4','4',600,2),@('E5','5',600,2),@('ESITO','ESITO',4300,2),@('FONTE','DA DOVE',3400,1)) 17500 @{Eventi=@();Testo=''} $true
 # aiuto
 $x=Crea 'SELECT * FROM UFF_TbAIUTO ORDER BY ID' 0; $x.AllowAdditions=$false; $x.AllowDeletions=$false; [void](Eti $x 0 'AIUTO: scegli un argomento' 150 100 5200 380 13 $true '')
 $c=Ctl $x 110 0 '' 150 560 5000 5900 'LST_ARGOMENTI'; $c.RowSourceType='Table/Query'; $c.RowSource='SELECT ID, ARGOMENTO FROM UFF_TbAIUTO ORDER BY ID'; $c.ColumnCount=2; $c.ColumnWidths='0;5000'; $c.BoundColumn=1; $c.FontName='Arial'; $c.FontSize=12; $c.AfterUpdate='[Event Procedure]'
 $c=Cas $x 0 'ARGOMENTO' 5400 100 12800 400 'ARGOMENTO'; $c.FontSize=13; $c.FontWeight=700; $c.ForeColor=$BLU; $c.BackColor=$AZZ; $c=Cas $x 0 'TESTO' 5400 560 12800 5900 'TESTO'; $c.FontSize=12; $c.ScrollBars=2; $x.Section(0).Height=6600; $x.Width=18400
 Salva $x 'UFF_Frm01_S04_AIUTO' "Private Sub LST_ARGOMENTI_AfterUpdate()`r`n    Me.Recordset.FindFirst `"ID=`" & Me!LST_ARGOMENTI`r`nEnd Sub`r`n"
 # concorsi: anno, numero, 11 ruote
 $x=Crea '' 0; [void](Eti $x 0 'ANNO' 100 80 1300 300 11 $true ''); [void](Eti $x 0 'CONCORSI: numero, data, ruote, esito' 1600 80 6500 300 11 $true ''); [void](Eti $x 0 'NEL TUO ARCHIVIO E NELL''UFFICIALE' 9000 80 6500 300 11 $true '')
 $c=Ctl $x 110 0 '' 100 420 1350 6250 'LST_ANNI'; $c.RowSourceType='Table/Query'; $c.RowSource='SELECT DISTINCT ANNO FROM UFF_TbCONCORSI ORDER BY ANNO DESC'; $c.FontSize=11; $c.AfterUpdate='[Event Procedure]'
 $c=Ctl $x 110 0 '' 1600 420 7200 5650 'LST_CONCORSI'; $c.RowSourceType='Table/Query'; $c.ColumnCount=5; $c.ColumnWidths='0;700;1400;700;4100'; $c.BoundColumn=1; $c.FontSize=11; $c.AfterUpdate='[Event Procedure]'
 $c=Ctl $x 106 0 '' 1650 6250 240 240 'CHK_KO'; $c.DefaultValue='False'; $c.AfterUpdate='[Event Procedure]'; [void](Eti $x 0 'Mostra solo da sistemare' 1980 6220 4000 300 11 $true '')
 $c=Ctl $x 110 0 '' 9000 420 9200 4350 'LST_RUOTE'; $c.RowSourceType='Value List'; $c.ColumnCount=4; $c.ColumnHeads=$true; $c.ColumnWidths='900;2900;2900;2300'; $c.FontSize=12
 [void](Eti $x 0 'PREPARA UN CONCORSO (per non inserirlo due volte)' 9000 5000 9000 300 11 $true '')
 [void](Eti $x 0 'Anno' 9000 5420 600 300 11 $true ''); $c=Cas $x 0 '' 9650 5400 900 340 'TXT_ANNO' $false; [void](Eti $x 0 'Numero' 10750 5420 850 300 11 $true ''); $c=Cas $x 0 '' 11650 5400 800 340 'TXT_NUM' $false
 [void](Eti $x 0 'Data (solo se nuovo)' 12650 5420 2150 300 11 $true ''); $c=Cas $x 0 '' 14850 5400 1400 340 'TXT_DATA' $false; $c.Format='dd/mm/yyyy'
 $c=Ctl $x 104 0 '' 9000 5950 3200 550 'CMD_PREPARA'; $c.Caption='Prepara concorso'; $c.FontWeight=700; $c.OnClick='[Event Procedure]'; $x.Section(0).Height=6800; $x.Width=18400
 Salva $x 'UFF_Frm01_S06_CONCORSI' ([IO.File]::ReadAllText("$S\concorsi.txt",[Text.Encoding]::UTF8))
 # pannello con orologio
 $x=Crea 'UFF_TbPARAM' 0; $x.AllowAdditions=$false; $x.AllowDeletions=$false; $x.TimerInterval=1000; $x.OnTimer='[Event Procedure]'; $x.OnLoad='[Event Procedure]'
 $c=Ctl $x 101 0 '' 100 80 18200 1150 'BOX_TESTA'; $c.BackStyle=1; $c.BackColor=$AZZ; $c.SpecialEffect=0
 $c=Eti $x 0 '00:00:00' 200 150 2700 700 28 $true 'LBL_ORA'
 [void](Eti $x 0 'Pronto. La prima volta: Scarica Ufficiale, poi Verifica Archivi.' 3100 130 15000 330 12 $true 'LBL_STATO' 0); [void](Eti $x 0 'Nessun lavoro in corso' 3100 480 15000 280 10 $false 'LBL_TEMPO' 0)
 $c=Ctl $x 101 0 '' 3100 830 15000 280 'BOX_FONDO'; $c.BackStyle=1; $c.BackColor=16777215; $c.SpecialEffect=0; $c=Ctl $x 101 0 '' 3100 830 60 280 'BOX_BARRA'; $c.BackStyle=1; $c.BackColor=32768; $c.SpecialEffect=0; $c.BorderStyle=0
 $y=1330
 foreach($q in @(@('Controlla dal','DAL',100,1500),@('al','AL',3150,350),@('Non estratti dal:  ambi','AMB_NE_DAL',5300,2500),@('terni','TERN_NE_DAL',9550,650),@('quaterne','QUAT_NE_DAL',11950,1050),@('Scaricato il','ULT_SCARICO',14900,1300))){ [void](Eti $x 0 $q[0] $q[2] ($y+30) $q[3] 300 11 $true ''); $ed=$q[1] -ne 'ULT_SCARICO'; $c=Cas $x 0 $q[1] ($q[2]+$q[3]+50) $y $(if($ed){1400}else{1900}) 340 $q[1] (-not $ed); $c.Format=$(if($ed){'dd/mm/yyyy'}else{'dd/mm/yyyy hh:nn'}); $c.TextAlign=2 }
 $c=Cas $x 0 'ULT_MESSAGGIO' 100 1780 18200 1500 'ULT_MESSAGGIO'; $c.ScrollBars=2
 $c=Ctl $x 112 0 '' 100 3380 15400 3300 'SOT_RIEPILOGO'; $c.SourceObject='UFF_Frm01_S05_RIEPILOGO'
 [void](Eti $x 0 "Doppio clic sull'anno per vedere le sue differenze.`r`n`r`nIl significato delle colonne è nella linguetta AIUTO." 15650 3450 2650 2000 10 $false '')
 $c=Cas $x 0 '' 15700 6300 300 250 'TXT_PORTA_DATI' $false; $c.Visible=$false; $x.Section(0).Height=6800; $x.Width=18400
 Salva $x 'UFF_Frm01_S01_CONTROLLO' "Private Sub Form_Timer()`r`n    Me!LBL_ORA.Caption = Format(Now(), `"hh:nn:ss`")`r`nEnd Sub`r`n`r`nPrivate Sub Form_Load()`r`n    ' il pulsante 4 del gestore legge il gruppo dei comandi da questa tabella`r`n    CurrentDb.Execute `"UPDATE GEST_Tb01_N01_PARAM_OGGETTI_TMP SET CODOGGETTO='LOTTO_CONTROLLO_UFFICIALE_33001-33500_PG_01'`"`r`nEnd Sub`r`n"
 # agganci nei moduli esistenti
 $prj=$a.VBE.ActiveVBProject
 $m=$prj.VBComponents.Item('UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE').CodeModule; $tx=$m.Lines(1,$m.CountOfLines)
 if($tx -match 'Uff_Comando' -and $tx -notmatch 'UFF_CONCORSI'){ for($i=1;$i -le $m.CountOfLines;$i++){ if($m.Lines($i,1) -match 'Case "UFF_SCARICA"'){ $m.ReplaceLine($i,$m.Lines($i,1)+', "UFF_CONCORSI"') } }; 'aggiunto il comando concorsi' }
 if($tx -notmatch 'Uff_Comando'){ $riga=0; for($i=1;$i -le $m.CountOfLines;$i++){ if($m.Lines($i,1) -match '^\s*Case Is = "Stop Procedura"'){ $riga=$i; break } }; if(!$riga){ throw 'Case Stop non trovato' }; $m.InsertLines($riga,"                    'CONTROLLO UFFICIALE: verifica, correzione e carico delle estrazioni`r`n                    Case `"UFF_SCARICA`", `"UFF_VERIFICA`", `"UFF_CORREGGI`", `"UFF_NUOVE`", `"UFF_EXCEL`", `"UFF_CARICA`", `"UFF_RICALCOLA`", `"UFF_CONCORSI`", `"UFF_AIUTO`"`r`n                        Uff_Comando par_sxEseguiRoutine`r`n"); 'aggancio comandi: fatto' }
 foreach($vc in $prj.VBComponents){ if($vc.Name -like 'QUAT_LE_BASI_Mdl01*'){ $m=$vc.CodeModule; $i=$m.ProcBodyLine('CALCOLO_DELLE_BASI_DI_ESTRAZIONE_QUATERNE_CORRENTI_pFunct',0); if($m.Lines($i,4) -notmatch 'Uff_BasiCorrenti'){ $m.InsertLines($i+1,"    'Dal 2016 il conteggio qui sotto scriveva sopra la colonna 1939-1999: ora le basi si contano dalle estrazioni`r`n    MsgBox Uff_BasiCorrenti(), vbInformation`r`n    Exit Function`r`n"); 'aggancio basi: fatto' } } }
 $esito=1; try{ $a.DoCmd.RunCommand(126) }catch{ "compilazione: $($_.Exception.Message)" }; "IsCompiled=$($a.IsCompiled)"
 if(!$a.IsCompiled){ $p=$a.VBE.ActiveCodePane; if($p){ $l=0;$c1=0;$l2=0;$c2=0; $p.GetSelection([ref]$l,[ref]$c1,[ref]$l2,[ref]$c2); "$($p.CodeModule.Parent.Name) riga $l : $($p.CodeModule.Lines($l,1))" } }
}catch{ "ERRORE $_ $($_.InvocationInfo.ScriptLineNumber)" }finally{ $a.Quit($esito) }
