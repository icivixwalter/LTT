# Voce MAPPA LTT.html nella casella GESTIONI del gestore (utente, 2026-12-27): ricostruisce HTML\LTT.html e la apre nel browser.
# Lavora sul menu (UTILTT.GEST_MENU, pannello 1, voce 7) e sulla maschera AAGESTFrm01. Si puo' rilanciare. Gestore chiuso; va lanciato dopo il 5.
param([string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
$ErrorActionPreference='Stop'; $esito=2; $M='AAGESTFrm01_N01_GESTIONI'; $SEGNO="'[MAPPA 2026-12-27]"
$e=New-Object -ComObject DAO.DBEngine.120; $d=$e.OpenDatabase($f)
$r=$d.OpenRecordset("SELECT ItemText FROM GEST_MENU WHERE SwitchboardID=1 AND ItemNumber=7"); $v=[string]$r.Fields.Item(0).Value; $r.Close()
if($v -ne 'MAPPA LTT.html'){ if($v -notlike 'menu in costruzione*'){ $d.Close(); "ERRORE: la voce 7 e' gia' usata: $v"; exit 2 }
 $d.Execute("UPDATE GEST_MENU SET ItemText='MAPPA LTT.html', Command=1, Argument='1' WHERE SwitchboardID=1 AND ItemNumber=7",128) }
$d.Close(); [void][Runtime.InteropServices.Marshal]::ReleaseComObject($e)
$cod=@'
    SEGNO la voce MAPPA LTT.html apre la pagina e lascia la casella e il lavoro come erano
    Static vxPrima As Variant
    If Nz(Me.Cmb_01_TXT.Column(0), "") = "MAPPA LTT.html" Then
        If IsEmpty(vxPrima) Then Me.Cmb_01_TXT = Null Else Me.Cmb_01_TXT = vxPrima
        If Dir("C:\CASA\LTT\LTT\HTML\APRI_LTT_HTML.bat") = "" Then
            MsgBox "Manca C:\CASA\LTT\LTT\HTML\APRI_LTT_HTML.bat", vbExclamation, "MAPPA LTT.html"
        Else
            Shell "cmd /c ""C:\CASA\LTT\LTT\HTML\APRI_LTT_HTML.bat""", vbNormalFocus
        End If
        Exit Sub
    End If
    vxPrima = Me.Cmb_01_TXT.Value
'@ -replace 'SEGNO',$SEGNO -replace "`r?`n","`r`n"
$a=New-Object -ComObject Access.Application
try{ $a.AutomationSecurity=1; $a.OpenCurrentDatabase($f); $a.DoCmd.OpenForm($M,1,[Type]::Missing,[Type]::Missing,-1,1)
 $o=$a.Forms.Item($M).Module; $t=$o.Lines(1,$o.CountOfLines)
 if($t.Contains($SEGNO)){ 'maschera: voce gia'' presente'; $a.DoCmd.Close(2,$M,2) }
 else{ $n=0; for($i=1;$i -le $o.CountOfLines;$i++){ if($o.Lines($i,1) -match 'Sub Cmb_01_TXT_AfterUpdate\('){ $n=$i; break } }; if(!$n){ throw 'Cmb_01_TXT_AfterUpdate non trovata' }
  while($o.Lines($n,1) -notmatch '^\s*On Error GoTo'){ $n++ }; $o.InsertLines($n+1,$cod); $a.DoCmd.Close(2,$M,1); 'maschera: voce aggiunta' }
 $a.RunCommand(126); if($a.IsCompiled){ 'compilato: True'; $esito=0 }else{ 'compilato: False' }
}catch{ "ERRORE: $($_.Exception.Message)" }finally{ $a.Quit(1); [void][Runtime.InteropServices.Marshal]::ReleaseComObject($a) }
exit $esito
