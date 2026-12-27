# Parametri delle date di ARCHIVI LOTTO (utente, 2026-12-27): modulo PAR_Mdl01_PARAMETRI_DATE, maschera GESTFrm02_M01_PARAMETRI
# (quella che il pulsante Parametri Estraz. cercava e non c'era) e agganci nella maschera degli archivi e nella routine dei controlli.
# Rilanciabile, a gestore chiuso. Dopo si rilancia 7_HELP_GENERALE.ps1 per i testi dell'help. -Sistema porta i vecchi parametri a date valide.
param([string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb',[switch]$Sistema)
$ErrorActionPreference='Stop'; $esito=2; $N='GESTFrm02_M01_PARAMETRI'; $K='PAR_Mdl01_PARAMETRI_DATE'; $M='GESTLOTTO_Frm01_M01_ARCHIVI_md_schede'; $R='GestLTT_Nro12_n01_LOTTO_Chiama_LeRoutine'
$T=Join-Path $env:TEMP 'PAR_SRC'; [void](New-Item -ItemType Directory -Force $T)
[IO.File]::WriteAllText("$T\mod.txt",([IO.File]::ReadAllText("$PSScriptRoot\$K.txt") -replace "`r?`n","`r`n"),[Text.Encoding]::GetEncoding(1252))
$cod=[IO.File]::ReadAllText("$PSScriptRoot\PAR_Frm_CODICE.txt") -replace "`r?`n","`r`n"
# sostituisce il corpo di una procedura, lasciando la sua prima riga
function Corpo($o,$p,$righe){ $b=$o.ProcBodyLine($p,0); $e=$b; while($o.Lines($e,1) -notmatch '^\s*End Sub'){ $e++ }; $testa=$o.Lines($b,1); $o.DeleteLines($b,$e-$b+1); $o.InsertLines($b,"$testa`r`n    '[PARAMETRI 2026-12-27]`r`n    $righe`r`nEnd Sub") }
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1
try{
 $a.OpenCurrentDatabase($f); $a.DoCmd.SetWarnings($false)
 if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains $K){ $a.DoCmd.DeleteObject(5,$K) }; $a.LoadFromText(5,$K,"$T\mod.txt")
 if(@($a.CurrentProject.AllForms|%{$_.Name}) -contains $N){ $a.DoCmd.DeleteObject(2,$N) }
 # --- la maschera
 $x=$a.CreateForm(); $x.Caption='PARAMETRI DEL CONTROLLO'; $x.DefaultView=0; $x.RecordSelectors=$false; $x.NavigationButtons=$false; $x.DividingLines=$false; $x.ScrollBars=0; $x.PopUp=$true; $x.Modal=$true; $x.AutoCenter=$true; $x.Width=10200; $x.Section(0).Height=7100; $x.Section(0).BackColor=12632256
 function Ctl($t,$nome,$l,$c,$w,$h,$dim=11){ $q=$a.CreateControl($x.Name,$t,0,'','',$l,$c,$w,$h); $q.Name=$nome; if($t -ne 101){ $q.FontName='Arial'; $q.FontSize=$dim }; ,$q }
 function Eti($nome,$txt,$l,$c,$w,$h=320,$dim=11,$gr=700,$col=8388608){ $q=Ctl 100 $nome $l $c $w $h $dim; $q.Caption=$txt; $q.FontWeight=$gr; $q.ForeColor=$col; ,$q }
 function Dat($nome,$l,$c){ $q=Ctl 111 $nome $l $c 1700 360 11; $q.RowSourceType='Table/Query'; $q.RowSource='SELECT ESTRAZIONE FROM TbDATI_ORDINATI GROUP BY ESTRAZIONE ORDER BY ESTRAZIONE DESC'; $q.ListRows=16; $q.Format='dd/mm/yyyy'; $q.BackColor=10092543; $q.AfterUpdate="=Cambiata('$nome')".Replace("'",'"') }
 [void](Eti 'LBL_TIT' 'DATE DEL CONTROLLO: ambi, terni e quaterne' 150 100 9900 400 14)
 [void](Eti 'LBL_ARCHIVIO' ' ' 150 520 9900 300 10 400 0)
 $q=Ctl 101 'BOX_T' 100 900 10000 1000; $q.BackStyle=1; $q.BackColor=16777164; $q.SpecialEffect=0
 [void](Eti 'LBL_T' 'TUTTI I TIPI' 250 1260 2900 360 13)
 [void](Eti 'LBL_H1' 'DATA INIZIO' 3500 940 1700 290 10); [void](Eti 'LBL_H2' 'DATA FINE' 5400 940 1700 290 10)
 Dat 'DAL_T' 3500 1250; Dat 'AL_T' 5400 1250
 $q=Ctl 104 'CMD_TUTTO' 7350 960 2650 420 10; $q.Caption='Dal 1939 a oggi'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'
 $q=Ctl 104 'CMD_OGGI' 7350 1420 2650 420 10; $q.Caption='Fine = ultima estrazione'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'
 [void](Eti 'LBL_H3' 'UN TIPO SOLO' 250 2080 3000 300 10); [void](Eti 'LBL_H4' 'DATA INIZIO' 3500 2080 1700 300 10); [void](Eti 'LBL_H5' 'DATA FINE' 5400 2080 1700 300 10); [void](Eti 'LBL_H6' 'ESTRAZIONI' 7350 2080 1600 300 10)
 $i=0; foreach($t in 'AMBO ARCHIVI','AMBI NON ESTRATTI','TERNO ARCHIVI','TERNO NON ESTRATTI','QUATERNE ARCHIVI'){ $y=2420+$i*440; [void](Eti "LBL_$i" $t 250 ($y+30) 3200 320 11 700 0); Dat "DAL_$i" 3500 $y; Dat "AL_$i" 5400 $y; $q=Ctl 109 "N_$i" 7350 $y 1300 360 11; $q.Locked=$true; $q.TabStop=$false; $q.TextAlign=2; $q.SpecialEffect=0; $i++ }
 [void](Eti 'LBL_NOTA' "AttEst SPENTO: Costr.Codici controlla da DATA INIZIO a DATA FINE.`r`nAttEst ACCESO: controlla solo la data della casella ESTRAZIONE e mostra solo gli estratti di quella data.`r`nSe scrivi un giorno senza estrazione, la data va da sola all'estrazione pi$([char]249) vicina." 250 4780 9700 1250 10 400 0)
 $q=Ctl 104 'CMD_SALVA' 5000 6250 2400 600 12; $q.Caption='Salva'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'
 $q=Ctl 104 'CMD_CHIUDI' 7600 6250 2400 600 12; $q.Caption='Chiudi'; $q.FontWeight=700; $q.OnClick='[Event Procedure]'; $q.Cancel=$true
 $x.OnLoad='[Event Procedure]'; $x.OnUnload='[Event Procedure]'; $x.HasModule=$true; $x.Module.AddFromString($cod); $v=$x.Name; $a.DoCmd.Save(2,$v); $a.DoCmd.Close(2,$v,1); $a.DoCmd.Rename($N,2,$v)
 # --- la maschera degli archivi
 $a.DoCmd.OpenForm($M,1); $y=$a.Forms.Item($M); $o=$y.Module
 Corpo $o 'Cmb_01_TXT_AfterUpdate' 'PAR_Testata Me'
 Corpo $o 'Cmb_02_TXT_AfterUpdate' 'PAR_Testata Me'
 Corpo $o 'Cmb_02_TXT_Exit' "'la data si salva quando cambia"
 Corpo $o 'Cmb_02_TXT_Updated' "'la data si salva quando cambia"
 Corpo $o 'Cmb_03_TXT_GotFocus' 'Me.Cmb_03_TXT.Requery'
 Corpo $o 'Cmb_03_TXT_AfterUpdate' 'PAR_Estrazione Me'
 Corpo $o 'CNT_06_Click' 'PAR_AttEst Me'
 foreach($p in 'RESETTA_PROPRIETA_PAGINA_INDICE_01_PG_02','RESETTA_PROPRIETA_PAGINA_INDICE_02_PG_03'){ Corpo $o $p 'PAR_Elenchi Me' }
 $b=$o.ProcBodyLine('IMPOSTA_PROPRIETA_CASELLE_COMBINATE_pSub',0); if($o.Lines($b,1).TrimEnd().EndsWith('_')){ throw 'riga di testa spezzata' }; Corpo $o 'IMPOSTA_PROPRIETA_CASELLE_COMBINATE_pSub' 'PAR_Elenchi Me'
 foreach($p in 'CNT_01_Click','CNT_02_Click','CNT_03_Click','CNT_04_Click','CNT_05_Click'){ $b=$o.ProcBodyLine($p,0); $e=$b; while($o.Lines($e,1) -notmatch '^\s*End Sub'){ $e++ }; if($o.Lines($b,$e-$b) -notmatch 'PAR_Combina'){ $o.InsertLines($e,'    PAR_Combina Me') } }
 foreach($c in 'Cmb_01_TXT','Cmb_02_TXT','Cmb_03_TXT'){ $q=$y.Controls.Item($c); $q.RowSource='SELECT ESTRAZIONE FROM TbDATI_ORDINATI GROUP BY ESTRAZIONE ORDER BY ESTRAZIONE DESC'; $q.ColumnCount=1; $q.ColumnWidths=''; $q.ListRows=16 }
 # doppio clic su ESTRAZIONE: mette e toglie il filtro della data (utente, 2026-12-27)
 if($o.Lines(1,$o.CountOfLines) -notmatch 'Sub Cmb_03_TXT_DblClick'){ $o.InsertLines($o.CountOfLines+1,"`r`nPrivate Sub Cmb_03_TXT_DblClick(Cancel As Integer)`r`n    Cancel = True`r`n    PAR_Doppio Me`r`nEnd Sub") }
 $q=$y.Controls.Item('Cmb_03_TXT'); $q.OnDblClick='[Event Procedure]'; $q.ControlTipText='Con AttEst acceso, doppio clic: mette o toglie il filtro su questa data'
 $a.DoCmd.Close(2,$M,1)
 # --- la routine dei controlli: prima, dopo, e AttEst letto sempre (prima restava quello della volta precedente)
 $a.DoCmd.OpenModule($R); $o=$a.Modules.Item($R)
 for($i=$o.CountOfLines;$i -ge 1;$i--){ if($o.Lines($i,1) -match 'PAR_Inizio|PAR_Fine|sParRoutine'){ $o.DeleteLines($i,1) } }
 $b=$o.ProcBodyLine('LOTTO_Chiama_LeRoutine_pSub',0); $o.InsertLines($b+1,"    Dim sParRoutine As String: sParRoutine = par_sxEseguiRoutine   'copia: Stop Proc. cambia l'originale`r`n    If PAR_Inizio(sParRoutine) Then Exit Sub")
 for($i=$b;$i -le $o.CountOfLines;$i++){ if($o.Lines($i,1) -match '^Exit_LOTTO_Chiama_LeRoutine_pSub:'){ $o.InsertLines($i+1,'    PAR_Fine sParRoutine'); break } }
 $b=$o.ProcBodyLine('RECUPERO_DATA_ESTRAZIONE',0); if($o.Lines($b+1,1) -notmatch 'bxFLAG_ESTRAZIONE = False'){ $o.InsertLines($b+1,'    bxFLAG_ESTRAZIONE = False') }
 # --- Stop Proc. letto in tutti i cicli dei calcoli e prima di aggiornare l'archivio; via gli "Stop" del debug, che lasciavano il programma sospeso
 foreach($q in @($a.CurrentProject.AllModules|%{$_.Name}|?{$_ -like 'GestLTT_Nro11_*'})){
  $a.DoCmd.OpenModule($q); $w=$a.Modules.Item($q); $L=$w.Lines(1,$w.CountOfLines) -split "`r`n"; $agg=@(); $nome=''; $esce=''
  for($i=0;$i -lt $L.Count;$i++){ $r1=$L[$i]
   if($r1 -match '^\s*(Public |Private )?(Static )?(Sub|Function) (\w+)'){ $nome=$Matches[4]; $esce=''; $letto=$false
    for($j=$i+1;$j -lt $L.Count -and $L[$j] -notmatch '^\s*End (Sub|Function)';$j++){ if($L[$j] -match '^(Exit_\w+|\w+_Exit):'){ $esce=$Matches[1] }; if($L[$j] -match '^\s*If (gsxStop_procedura|PAR_Fermo)'){ $letto=$true } } }
   if($r1 -match '^\s*Stop\s*$'){ $agg+=,@($i,'S','') }
   if($esce -and $nome -like 'AGGIORNA_*' -and -not $letto -and $r1 -match '^\s*While Not '){ $agg+=,@($i,'D',"            If PAR_Fermo() Then GoTo $esce") }
   if($esce -and $nome -like 'COSTRUISCI_*' -and $r1 -match '^\s*(Call )?(AGGIORNAMENTO_ARCHIVI_|CALCOLO_DELLE_BASI_)' -and $L[$i-1] -notmatch 'PAR_Fermo'){ $agg+=,@($i,'P',"        If PAR_Fermo() Then MsgBox ""Stop alla procedura!"", vbExclamation: GoTo $esce") } }
  for($k=$agg.Count-1;$k -ge 0;$k--){ $n1=$agg[$k][0]+1; switch($agg[$k][1]){ 'S'{ $w.ReplaceLine($n1,"    'Stop   [PARAMETRI 2026-12-27]") } 'D'{ $w.InsertLines($n1+1,$agg[$k][2]) } 'P'{ $w.InsertLines($n1,$agg[$k][2]) } } }
  "$q : cicli $(@($agg|?{$_[1] -eq 'D'}).Count), prima dell'archivio $(@($agg|?{$_[1] -eq 'P'}).Count), Stop di debug $(@($agg|?{$_[1] -eq 'S'}).Count)"; $a.DoCmd.Close(5,$q,1) }
 $a.RunCommand(126); "compilato: $($a.IsCompiled)"; $a.DoCmd.Close(5,$R,1)
 if($Sistema){ $a.Run('PAR_Sistema') }
 $esito=1
}catch{ "ERRORE $_ riga $($_.InvocationInfo.ScriptLineNumber)" }finally{ $a.Quit($esito) }
