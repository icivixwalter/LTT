# LEGGI_OGGETTI.ps1 - elenca gli oggetti di tutti i .mdb del progetto, in sola lettura (anche con il gestore aperto).
# Lo chiama GENERA_LTT_HTML.py. Uscita: un file con una riga per oggetto: database, tipo, nome, dettaglio, origine, MB (tabulazioni).
param([Parameter(Mandatory=$true)][string]$Uscita)
$L=(Split-Path $PSScriptRoot)+'\'; $r=New-Object Collections.Generic.List[string]; $e=New-Object -ComObject DAO.DBEngine.120
# Access, chiudendosi, comprime il database in Database.mdb e poi gli rida' il nome: se qui lo si tiene aperto in quel momento il nome
# non torna (successo il 2026-12-27). Percio' Database*.mdb si salta e i file fino a 100 MB si leggono da una copia temporanea.
$tmp=Join-Path $env:TEMP ('LTT_MAPPA_'+$PID); [void](New-Item -ItemType Directory -Force $tmp)
foreach($x in Get-ChildItem $L -Recurse -File -Filter *.mdb | Where-Object { $_.Name -notmatch '^(Database|db)\d*\.mdb$' } | Sort-Object FullName){
 $n=$x.FullName.Substring($L.Length); $r.Add("$n`tDB`t`t$($x.LastWriteTime.ToString('dd/MM/yyyy HH:mm'))`t`t$([Math]::Round($x.Length/1MB,1))")
 $f=$x.FullName
 if($x.Length -lt 100MB){ $f=Join-Path $tmp 'copia.mdb'; for($k=0;$k -lt 15;$k++){ try{ [IO.File]::Copy($x.FullName,$f,$true); break }catch{ Start-Sleep 1 } } }
 try{ if($k -ge 15 -and $x.Length -lt 100MB){ throw 'file occupato da Access' }
  $d=$e.OpenDatabase($f,$false,$true)
  foreach($t in $d.TableDefs){ if($t.Name -match '^MSys|^~'){continue}
   if($t.Connect){ $p=$t.Connect -replace '^.*DATABASE=',''; $c=if(Test-Path -LiteralPath $p){'COLLEGATA'}else{'ROTTA'}; $r.Add("$n`t$c`t$($t.Name)`t$($t.SourceTableName)`t$p`t") }
   else{ $r.Add("$n`tTABELLA`t$($t.Name)`t$($t.RecordCount)`t`t") } }
  foreach($q in $d.QueryDefs){ if($q.Name -notmatch '^~'){ $r.Add("$n`tQUERY`t$($q.Name)`t$($q.Type)`t`t") } }
  foreach($c in @('Forms','MASCHERA'),@('Reports','REPORT'),@('Modules','MODULO'),@('Scripts','MACRO')){ foreach($o in $d.Containers($c[0]).Documents){ $r.Add("$n`t$($c[1])`t$($o.Name)`t`t`t") } }
  $d.Close() }catch{ $r.Add("$n`tERRORE`t$($_.Exception.Message)`t`t`t") } }
Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
[IO.File]::WriteAllLines($Uscita,$r,(New-Object Text.UTF8Encoding $false)); exit 0
