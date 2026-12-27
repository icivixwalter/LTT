# Finestra ATTIVITA per ogni pulsante di servizio (utente, 2026-12-27): modulo ATT_Mdl01_ATTIVITA_TMP, maschera AAA_ATT_Frm01_ATTIVITA_TMP,
# aggancio nei pulsanti Cmd_02 ... Cmd_11 del gestore e nei passi di Costr.Codici. I lavori di CONTROLLO UFFICIALE la chiamano da Avanza.
# Il nome della maschera comincia con AAA per lo stesso motivo dell'help (vedi 7). Rilanciabile, a gestore chiuso; dopo si rilancia il 7.
param([string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
$ErrorActionPreference='Stop'; $esito=2; $K='ATT_Mdl01_ATTIVITA_TMP'; $N='AAA_ATT_Frm01_ATTIVITA_TMP'; $M='AAGESTFrm01_N01_GESTIONI'
$T=Join-Path $env:TEMP 'ATT_SRC'; [void](New-Item -ItemType Directory -Force $T)
[IO.File]::WriteAllText("$T\mod.txt",([IO.File]::ReadAllText("$PSScriptRoot\$K.txt",[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),[Text.Encoding]::GetEncoding(1252))
$cod=@'
Private Sub Form_Load()
    On Error Resume Next
    With Forms("AAGESTFrm01_N01_GESTIONI")
        Me.Move .WindowLeft + .WindowWidth - Me.WindowWidth - 400, .WindowTop + 1500
    End With
End Sub

Private Sub Form_Timer()
    ATT_Orologio
End Sub

Public Sub LST_SERVIZI_AfterUpdate()
    If Not IsNull(Me!LST_SERVIZI) Then ATT_Scegli CLng(Me!LST_SERVIZI)
End Sub

Public Sub CMD_SOSPENDI_Click()
    ATT_Sospendi ATT_Scelto()
End Sub

Public Sub CMD_FERMA_Click()
    ATT_Ferma ATT_Scelto()
End Sub

' Si nasconde soltanto: i servizi continuano e la barra del titolo si aggiorna
Public Sub CMD_CHIUDI_Click()
    Me.Visible = False
End Sub
'@
$codL="Private Sub Form_Timer()`r`n    ATT_Battito Me!LBL_TITOLO_01.Caption`r`nEnd Sub`r`n"
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1
try{
 $a.OpenCurrentDatabase($f); $a.DoCmd.SetWarnings($false)
 if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains $K){ $a.DoCmd.DeleteObject(5,$K) }; $a.LoadFromText(5,$K,"$T\mod.txt")
 if(@($a.CurrentProject.AllForms|%{$_.Name}) -contains $N){ $a.DoCmd.DeleteObject(2,$N) }
 $L2='AAA_ATT_Frm02_LAVORO'; if(@($a.CurrentProject.AllForms|%{$_.Name}) -contains $L2){ $a.DoCmd.DeleteObject(2,$L2) }
 function Forma($cap,$w,$h){ $x=$a.CreateForm(); $x.Caption=$cap; $x.DefaultView=0; $x.RecordSelectors=$false; $x.NavigationButtons=$false; $x.DividingLines=$false; $x.ScrollBars=0; $x.PopUp=$true; $x.Modal=$false; $x.CloseButton=$false; $x.Width=$w; $x.Section(0).Height=$h; $x.Section(0).BackColor=12632256; ,$x }
 function Ctl($t,$nome,$l,$c,$w,$h,$dim=10){ $q=$a.CreateControl($x.Name,$t,0,'','',$l,$c,$w,$h); $q.Name=$nome; if($t -ne 101){ $q.FontName='Arial'; $q.FontSize=$dim }; ,$q }
 function Salva($nome,$c){ $x.HasModule=$true; $x.Module.AddFromString($c); $v=$x.Name; $a.DoCmd.Save(2,$v); $a.DoCmd.Close(2,$v,1); $a.DoCmd.Rename($nome,2,$v) }
 # maschera nascosta di chi lavora: i vecchi calcoli scrivono in LBL_TITOLO_01
 $x=Forma 'LAVORO' 5000 1000; $q=Ctl 100 'LBL_TITOLO_01' 100 100 4800 400; $q.Caption=' '; $x.OnTimer='[Event Procedure]'; $x.TimerInterval=500; Salva $L2 $codL
 $x=Forma 'SERVIZI IN SOTTOFONDO' 8900 7700
 $q=Ctl 100 'LBL_1' 100 60 8700 290 10; $q.Caption='SERVIZI: clic su una riga per vedere le sue attivita'''; $q.FontWeight=700; $q.ForeColor=8388608
 $q=Ctl 110 'LST_SERVIZI' 100 360 8700 1450 9; $q.RowSourceType='Value List'; $q.ColumnCount=6; $q.ColumnWidths='0;900;3000;2700;750;900'; $q.BoundColumn=1; $q.AfterUpdate='[Event Procedure]'
 $q=Ctl 104 'CMD_SOSPENDI' 100 1890 2000 440 11; $q.Caption='Sospendi'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'; $q.ControlTipText='Mette in pausa il servizio scelto; ripremendo riparte da dove era'
 $q=Ctl 104 'CMD_FERMA' 2200 1890 2000 440 11; $q.Caption='Ferma'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'; $q.ControlTipText='Ferma il servizio scelto o lo toglie dalla fila'
 $q=Ctl 104 'CMD_CHIUDI' 6300 1890 2500 440 11; $q.Caption='Nascondi'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'; $q.Cancel=$true; $q.ControlTipText='I servizi continuano. Per rivederla: doppio clic sul titolo azzurro del gestore'
 $q=Ctl 100 'LBL_TITOLO' 100 2430 8700 420 15; $q.Caption=' '; $q.FontWeight=700; $q.ForeColor=8388608
 $q=Ctl 101 'BOX_STATO' 100 2870 8700 400; $q.BackStyle=1; $q.BackColor=42495; $q.SpecialEffect=0; $q.BorderStyle=0
 $q=Ctl 100 'LBL_STATO' 200 2910 8500 330 12; $q.Caption=' '; $q.FontWeight=700; $q.ForeColor=16777215; $q.BackStyle=0
 $q=Ctl 100 'LBL_TEMPO' 100 3320 8700 290 10; $q.Caption=' '; $q.FontWeight=700
 $q=Ctl 100 'LBL_DETTAGLIO' 100 3620 8700 290 9; $q.Caption=' '; $q.ForeColor=16711680
 $q=Ctl 110 'LST_ATTIVITA' 100 3950 8700 2200 9; $q.RowSourceType='Value List'; $q.ColumnCount=3; $q.ColumnWidths='0;900;7400'; $q.BoundColumn=1
 $q=Ctl 109 'TXT_ESITO' 100 6230 8700 1370 10; $q.Locked=$true; $q.ScrollBars=2
 $x.OnLoad='[Event Procedure]'; $x.OnTimer='[Event Procedure]'; $x.TimerInterval=1000; Salva $N $cod
 # --- i pulsanti del gestore: prima si toglie l'aggancio vecchio, poi si rimette
 $a.DoCmd.OpenForm($M,1); $o=$a.Forms.Item($M).Module; $n1=0
 for($i=$o.CountOfLines;$i -ge 1;$i--){ if($o.Lines($i,1) -match '\bATT_(Inizio|Fine|Esito|Passo|Ripresa)\b|Dim nAtt As Long'){ $o.DeleteLines($i,1) } }
 foreach($z in 2..11){ $c='Cmd_{0:00}' -f $z; $b=$o.ProcBodyLine("${c}_Click",0); $e=$b; while($o.Lines($e,1) -notmatch '^\s*End Sub'){ $e++ }
  $L=$o.Lines($b,$e-$b+1) -split "`r`n"; $agg=@(); $primo=$false; $dopo=$false; $err=$false; $fatti=''
  for($i=0;$i -lt $L.Count;$i++){ $r=$L[$i]; if($r -match "^\s*'"){ continue }
   if($r -match "On Error GoTo Err_$c"){ $agg+=,@($i,1,'    Dim nAtt As Long   ''finestra ATTIVITA'); $fatti+='D' }
   elseif(!$primo -and $r -match "GoTo Exit_$c"){ $primo=$true; $dopo=$true }
   elseif($dopo -and $r -match '^\s*End If'){ $agg+=,@($i,1,"    nAtt = ATT_Inizio(Me.$c.Caption)"); $dopo=$false; $fatti+='I' }
   elseif($r -match 'DoCmd\.OpenForm'){ $agg+=,@($i,0,'                ATT_Passo "apro la finestra"'); $fatti+='F' }
   elseif($r -match 'MsgBox "Nessun comando per'){ $agg+=,@($i,0,'        ATT_Esito "Nessun comando per questo pulsante."'); $fatti+='N' }
   elseif($r -match "^Exit_${c}:"){ $agg+=,@($i,1,'    ATT_Fine nAtt'); $fatti+='X' }
   elseif($r -match "^Err_${c}:"){ $err=$true }
   elseif($err -and $r -match 'MsgBox Err\.Description'){ $agg+=,@($i,1,'    ATT_Esito "ERRORE: " & Err.Description'); $fatti+='E' } }
  if($fatti -notmatch '^DIF?NXE$'){ throw "$c agganciato a meta': $fatti" }
  for($j=$agg.Count-1;$j -ge 0;$j--){ $o.InsertLines($b+$agg[$j][0]+$agg[$j][1],$agg[$j][2]) }; $n1++ }
 $b=$o.ProcBodyLine('Form_Load',0); $o.InsertLines($b+1,"    ATT_Ripresa   'servizi lasciati in sottofondo")
 $q=$a.Forms.Item($M).Controls.Item('LBL_TITOLO_01'); $q.OnDblClick='=ATT_Apri()'
 $a.DoCmd.Close(2,$M,1); "pulsanti agganciati: $n1"
 # Costr.Codici in sottofondo
 $c1='UTIL_Nrx1010_N01_CLASSE_ESEGUI_ROUTINE'; $a.DoCmd.OpenModule($c1); $w=$a.Modules.Item($c1); $h1=0
 for($i=1;$i -le $w.CountOfLines;$i++){ if($w.Lines($i,1) -match '^\s*(Call LOTTO_Chiama_LeRoutine_pSub|PAR_Costr)\b'){ $w.ReplaceLine($i,"                            PAR_Costr par_sxEseguiRoutine   'in sottofondo: vedi ATT_Mdl01_ATTIVITA_TMP"); $h1++ } }
 if($h1 -ne 1){ throw "aggancio di Costr.Codici: $h1" }; $a.DoCmd.Close(5,$c1,1)
 # --- i passi di Costr.Codici
 $passi=@(@('DoCmd\.OpenQuery\s+"\w*CANCELLA','svuoto la tabella temporanea'),@('(Call )?DECODIFICA_\w+','leggo le estrazioni e cerco gli estratti'),@('(Call )?AGGIORNA_NRO_ESTRATTI\w*','conto gli estratti'),@('(Call )?CALCOLA_N\w+','conto le ruote estratte'),@('(Call )?AGGIORNA_DATA_DI_ESTRAZIONE\w*','aggiorno la data dell''ultima estrazione'),@('(Call )?CALCOLO_DELLE_BASI\w*','ricalcolo le basi'),@('(Call )?AGGIORNAMENTO_ARCHIVI\w*','passo all''aggiornamento dell''archivio'))
 foreach($q in @($a.CurrentProject.AllModules|%{$_.Name}|?{$_ -like 'GestLTT_Nro11_*'})){
  $a.DoCmd.OpenModule($q); $w=$a.Modules.Item($q); for($i=$w.CountOfLines;$i -ge 1;$i--){ if($w.Lines($i,1) -match '\bATT_Passo\b'){ $w.DeleteLines($i,1) } }
  $L=$w.Lines(1,$w.CountOfLines) -split "`r`n"; $nome=''; $agg=@()
  for($i=0;$i -lt $L.Count;$i++){ if($L[$i] -match '^\s*(Public |Private )?(Static )?(Sub|Function) (\w+)'){ $nome=$Matches[4]; continue }; if($nome -notlike 'COSTRUISCI_*'){ continue }
   foreach($s in $passi){ if($L[$i] -match "^\s*$($s[0])" -and $L[$i] -notmatch '^\s*\w+:|='){ $agg+=,@($i,"        ATT_Passo ""$($s[1])"""); break } } }
  for($j=$agg.Count-1;$j -ge 0;$j--){ $w.InsertLines($agg[$j][0]+1,$agg[$j][1]) }; "$q : passi $($agg.Count)"; $a.DoCmd.Close(5,$q,1) }
 $a.DoCmd.OpenModule($K); $a.RunCommand(126); "compilato: $($a.IsCompiled)"; $a.DoCmd.Close(5,$K,1)
 $esito=1
}catch{ "ERRORE $_ riga $($_.InvocationInfo.ScriptLineNumber)" }finally{ $a.Quit($esito) }
