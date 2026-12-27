# 8_INSTALLA_TUTTO.ps1 - porta CONTROLLO UFFICIALE, menu corretti, tabelle larghe e help in un gestore del vecchio lotto, in un colpo solo.
# Uso:  8_INSTALLA_TUTTO.ps1 -P <cartella del progetto> [-G <gestore>] [-SenzaCopia]
#   -P           cartella con AMB, DATI, QUAT, TERN, UTILTT...: una copia per la prova, C:\CASA\LTT\LTT per l'installazione vera
#   -SenzaCopia  solo per le prove: non fa la copia di sicurezza
# Passi: copia di sicurezza con controllo (SALVATAGGI\PRIMA_CONTROLLO_UFFICIALE_<data>), script 1 2 4 5 6 9 10 11 7, Correggi Archivi,
#        Nuove da Ufficiale, Carica Nuove, verifica finale. Al primo errore si ferma. Log: LOG\INSTALLA_<data>_LOG.txt. Uscita 0 OK, 2 errore.
# Per tornare indietro: rimettere al loro posto i file della copia di sicurezza (stesse sottocartelle).
param([Parameter(Mandatory=$true)][string]$P,[string]$G='GESTIONI\GESTIONI_SORG_(IN_MIGLIORAMENTO)_LEGGERA.mdb',[switch]$SenzaCopia)
$ErrorActionPreference='Stop'; $S=$PSScriptRoot; $P=$P.TrimEnd('\'); $f="$P\$G"; $ora=Get-Date -Format 'yyyyMMdd_HHmmss'
# salvataggi e log: in LTT_SOLO_PC, accanto al progetto, se c'e' (utente, 2026-12-27)
$X=if(Test-Path "${P}_SOLO_PC"){"${P}_SOLO_PC"}else{$P}; [void](New-Item -ItemType Directory -Force "$X\LOG"); $log="$X\LOG\INSTALLA_${ora}_LOG.txt"
function Riga($t){ $x="[$(Get-Date -Format 'HH:mm:ss')] $t"; $x; [IO.File]::AppendAllText($log,"$x`r`n") }
function Passo($nome,[scriptblock]$cosa){ Riga "--- $nome"; $global:LASTEXITCODE=0; $o=(& $cosa 2>&1 | Out-String).Trim(); Riga $o; if($LASTEXITCODE -ne 0 -or $o -match '(?m)^ERR |NON TROVATO|IsCompiled=False|compilato: Fals|Errore'){ throw "$nome non riuscito" } }
try{
 if(Get-Process MSACCESS -EA SilentlyContinue){ throw 'Access e'' aperto: chiudilo e rilancia' }
 if(!(Test-Path -LiteralPath $f)){ throw "gestore non trovato: $f" }
 Riga "INSTALLAZIONE in $f"
 # i file che cambiano: il gestore e tutti i database a cui e' collegato
 $e=New-Object -ComObject DAO.DBEngine.120; $d=$e.OpenDatabase($f,$false,$true)
 $dati=@($d.TableDefs|%{ if($_.Connect -match '^;DATABASE=C:\\CASA\\LTT\\(?:LTT|LTT_SOLO_PC\\PROVA_ALLINEAMENTO)\\(.+)$'){ $matches[1] } }|Sort-Object -Unique); $d.Close()
 foreach($x in $dati){ if(!(Test-Path -LiteralPath "$P\$x")){ throw "manca $P\$x" } }
 if(!$SenzaCopia){
  $c="$X\SALVATAGGI\PRIMA_CONTROLLO_UFFICIALE_$ora"
  foreach($x in @($G)+$dati){ $q="$c\$x"; [void](New-Item -ItemType Directory -Force (Split-Path $q)); Copy-Item -LiteralPath "$P\$x" $q
   if((Get-FileHash -LiteralPath $q).Hash -ne (Get-FileHash -LiteralPath "$P\$x").Hash){ throw "copia diversa dall'originale: $x" } }
  Riga "copia di sicurezza controllata: $c ($($dati.Count+1) file)" }
 $ps={ param($n,$a) powershell -NoProfile -ExecutionPolicy Bypass -File "$S\$n" @a }
 Passo '1 tabelle e menu' { & $ps '1_TABELLE_E_MENU.ps1' @('-P',$P,'-G',$G) }
 Passo '2 maschere e codice' { & $ps '2_MASCHERE_E_CODICE.ps1' @('-f',$f) }
 foreach($n in '4_ALLARGA_SCHEDA.vbs','5_CORREGGI_MENU.vbs','6_ALLARGA_TABELLE.vbs'){ Passo $n { cscript //nologo "$S\$n" $f } }
 Passo '9 date del controllo' { & $ps '9_PARAMETRI_DATE.ps1' @('-f',$f,'-Sistema') }
 Passo '10 mappa LTT.html' { & $ps '10_MAPPA_LTT.ps1' @('-f',$f) }
 Passo '11 finestra attivita' { & $ps '11_ATTIVITA_TMP.ps1' @('-f',$f) }
 Passo '7 help' { & $ps '7_HELP_GENERALE.ps1' @('-f',$f) }
 foreach($n in 'Uff_Correggi','Uff_NuoveDaUfficiale','Uff_Carica'){ Passo $n { & $ps 'ESEGUI_FUNZIONE.ps1' @($n,'-f',$f) } }
 $d=$e.OpenDatabase($f); $r=$d.OpenRecordset('SELECT Max(ESTRAZIONE) AS M FROM TbUFF_ARCHIVIO'); $m=[datetime]$r.Fields.Item('M').Value; $r.Close()
 $d.Execute("UPDATE UFF_TbPARAM SET AL=#$($m.ToString('MM\/dd\/yyyy'))#",128); $d.Close(); Riga "periodo da controllare: fino al $($m.ToString('dd/MM/yyyy'))"
 Passo 'Uff_Verifica' { & $ps 'ESEGUI_FUNZIONE.ps1' @('Uff_Verifica','-f',$f) }
 if([IO.File]::ReadAllText($log) -notmatch 'ARCHIVIO UGUALE ALL.UFFICIALE'){ throw 'archivio diverso dall''ufficiale' }
 Passo 'Uff_Concorsi' { & $ps 'ESEGUI_FUNZIONE.ps1' @('Uff_Concorsi','-f',$f) }
 Riga 'ESITO: OK'; exit 0
}catch{ Riga "ESITO: ERRORE - $_"; exit 2 }
