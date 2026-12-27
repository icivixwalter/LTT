param([string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
# i sorgenti sono in UTF-8, Access li vuole ANSI: si preparano in una cartella temporanea
$T=Join-Path $env:TEMP 'UFF_SRC'; [void](New-Item -ItemType Directory -Force $T); $ansi=[Text.Encoding]::GetEncoding(1252)
[IO.File]::WriteAllText("$T\mod.txt",([IO.File]::ReadAllText("$PSScriptRoot\UFF_Mdl01_CONTROLLO_UFFICIALE.txt",[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),$ansi)
[IO.File]::WriteAllText("$T\scarico.txt",([IO.File]::ReadAllText('C:\CASA\LTT\LTT\UFF\ACCESS_SRC\P08_UFF_TB00_Mdl_01_SCARICO.bas',[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),$ansi)
[IO.File]::WriteAllText("$T\att.txt",([IO.File]::ReadAllText("$PSScriptRoot\ATT_Mdl01_ATTIVITA_TMP.txt",[Text.Encoding]::UTF8) -replace "`r?`n","`r`n"),$ansi)
$S=$PSScriptRoot; $N='UFF_Mdl01_CONTROLLO_UFFICIALE'; $esito=2
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1
try{ $a.OpenCurrentDatabase($f); $a.DoCmd.SetWarnings($false); $a.DoCmd.DeleteObject(5,$N); $a.LoadFromText(5,$N,"$T\mod.txt"); if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains 'P08_UFF_TB00_Mdl_01_SCARICO'){ $a.DoCmd.DeleteObject(5,'P08_UFF_TB00_Mdl_01_SCARICO') }; $a.LoadFromText(5,'P08_UFF_TB00_Mdl_01_SCARICO',"$T\scarico.txt"); if(@($a.CurrentProject.AllModules|%{$_.Name}) -contains 'ATT_Mdl01_ATTIVITA_TMP'){ $a.DoCmd.DeleteObject(5,'ATT_Mdl01_ATTIVITA_TMP') }; $a.LoadFromText(5,'ATT_Mdl01_ATTIVITA_TMP',"$T\att.txt"); $esito=1
 $a.VBE.MainWindow.Visible=$true; $a.VBE.ActiveVBProject.VBComponents.Item($N).CodeModule.CodePane.Show(); $a.VBE.CommandBars.FindControl(1,578).Execute(); "IsCompiled=$($a.IsCompiled)"
 if(!$a.IsCompiled){ $c=$a.VBE.ActiveCodePane; $l=0;$x=0;$y=0;$z=0; $c.GetSelection([ref]$l,[ref]$x,[ref]$y,[ref]$z); "$($c.CodeModule.Parent.Name) riga $l col $x-$z : $($c.CodeModule.Lines($l,1))" }
}catch{"ERR $_"}finally{ $a.VBE.MainWindow.Visible=$false; $a.Quit($esito) }
