param([string]$q,[string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
$e=New-Object -ComObject DAO.DBEngine.120; $d=$e.OpenDatabase($f,$false,$true); foreach($s in $q -split ';;'){ $r=$d.OpenRecordset($s,4); (@($r.Fields|%{$_.Name})) -join ' | '; while(-not $r.EOF){ (@($r.Fields|%{"$($_.Value)"})) -join ' | '; $r.MoveNext() }; '--' }
