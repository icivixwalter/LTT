' Corregge il menu del gestore (utente, 2026-12-27). Si puo' rilanciare: le parti gia' corrette si saltano.
' 1. Scelta in GESTIONI: toglie pagine e pulsanti di prima e lascia vuota la seconda casella.
' 2. Pulsante senza comando per la voce scelta: avvisa e si libera (prima restava "gia impegnato").
' 3. All'apertura della maschera libera il pulsante rimasto occupato.
' 4. Linguetta 5: mostrava la sottomaschera della 4; la 6 scriveva nella variabile della 5.
' Uso: cscript 5_CORREGGI_MENU.vbs percorso_del_gestore.mdb   (gestore chiuso)
Option Explicit
Const FRM = "AAGESTFrm01_N01_GESTIONI"
Const SEGNO = "'[MENU 2026-12-27]"
Dim a, m, i, j, s, z, n, o, libera
libera = "CurrentDb.Execute ""UPDATE GEST_Tb01_N01_PARAM_OGGETTI_TMP SET TIPOGGETTO='oggetto Cancellato'"""
Set a = CreateObject("Access.Application")
a.AutomationSecurity = 1
a.OpenCurrentDatabase WScript.Arguments(0)

Function Riga(testo, da)
  Dim k
  For k = da To m.CountOfLines
    If InStr(Trim(m.Lines(k, 1)), testo) = 1 Then Riga = k: Exit Function
  Next
  WScript.Echo "NON TROVATO: " & testo: a.Quit 2: WScript.Quit 1
End Function

a.DoCmd.OpenForm FRM, 1, , , , 1
Set m = a.Forms(FRM).Module
If InStr(m.Lines(1, m.CountOfLines), SEGNO) > 0 Then
  WScript.Echo "maschera: gia corretta"
  a.DoCmd.Close 2, FRM, 2
Else
  i = Riga("Private Sub Form_Open(", 1): i = Riga("Call RESETTA_LE_SOTTOFORM", i)
  m.InsertLines i, "    " & SEGNO & " all'apertura nessun lavoro e' in corso: libera il pulsante rimasto occupato" & vbCrLf & "    " & libera
  i = Riga("Private Sub Cmb_01_TXT_AfterUpdate(", 1): j = Riga("If Me.Cmb_01_TXT.Column(0) > """" Then", i)
  m.InsertLines j + 1, "        " & SEGNO & " toglie pagine e pulsanti dell'attivita' di prima" & vbCrLf & "        Call RESETTA_LE_SOTTOFORM" & vbCrLf & "        Call RESETTA_PROPRIETA_DEI_COMANDI" & vbCrLf & "        Dim ixNas As Integer" & vbCrLf & "        For ixNas = 2 To 11: Me.Controls(""Cmd_"" & Format(ixNas, ""00"")).Visible = False: Next"
  j = Riga("Me.Refresh", i)
  m.InsertLines j + 1, "        " & SEGNO & " la seconda casella resta vuota finche' non si sceglie" & vbCrLf & "        Me.Cmb_02_TXT = Null"
  For n = 2 To 11
    z = Right("0" & n, 2)
    i = Riga("Private Sub Cmd_" & z & "_Click(", 1): i = Riga("ElseIf sxOpenREPORT_01_Cmd_" & z, i): i = Riga("End If", i)
    m.InsertLines i, "    ElseIf sxATTIVITAEVENTO_01_Cmd_" & z & " = """" Then" & vbCrLf & "        " & SEGNO & " nessun comando per la voce scelta" & vbCrLf & "        " & libera & vbCrLf & _
      "        MsgBox ""Nessun comando per questo pulsante."" & vbCrLf & ""Scegli di nuovo la voce nella seconda casella."", vbExclamation, Me.Cmd_" & z & ".Caption"
  Next
  a.DoCmd.Close 2, FRM, 1
  WScript.Echo "maschera: corretta"
End If

For Each o In a.CurrentProject.AllModules
  If Left(o.Name, 14) = "UTIL_Nro60_N03" Or Left(o.Name, 12) = "UTIL_Nrx1001" Then
    a.DoCmd.OpenModule o.Name
    Set m = a.Modules(o.Name): n = 0: s = 0
    For i = 1 To m.CountOfLines
      z = m.Lines(i, 1)
      If InStr(z, """SottForm_Pg_06""") > 0 And Left(Trim(z), 1) <> "'" Then s = 6
      If InStr(z, """SottForm_Pg_0") > 0 And InStr(z, """SottForm_Pg_06""") = 0 Then s = 0
      If InStr(z, "!SottForm_Pg_05.SourceObject = ") > 0 And InStr(z, "SottoFORM_Pg_04_") > 0 Then m.ReplaceLine i, Replace(z, "SottoFORM_Pg_04_", "SottoFORM_Pg_05_"): n = n + 1
      If s = 6 And InStr(Trim(z), "m_SottoFORM_Pg_05_DATI_01_sxOggettoOrigine_SourceObject = ") = 1 Then m.ReplaceLine i, Replace(z, "m_SottoFORM_Pg_05_", "m_SottoFORM_Pg_06_"): n = n + 1
      If InStr(z, "End Sub") > 0 Then s = 0
    Next
    a.DoCmd.Close 5, o.Name, 1
    WScript.Echo o.Name & ": righe corrette " & n
  End If
Next
a.DoCmd.OpenModule "UFF_Mdl01_CONTROLLO_UFFICIALE"
a.RunCommand 126
WScript.Echo "compilato: " & a.IsCompiled
a.Quit 1
