param([string[]]$fn,[string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1
try{ $a.OpenCurrentDatabase($f); $a.DoCmd.SetWarnings($false)
 foreach($x in $fn){ $p=$x -split '=',2; $t=Get-Date; if($p.Count -eq 2){ $r=$a.Run($p[0],[ref]$p[1]) }else{ $r=$a.Run($p[0]) }; "[$($t.ToString('HH:mm:ss'))] $($p[0]) in $([int]((Get-Date)-$t).TotalSeconds) s: $r" }
}catch{"ERR $_"}finally{ $a.Quit(2) }
