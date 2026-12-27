' Allarga la scheda del gestore e allunga le tabelle di CONTROLLO UFFICIALE (utente, 2026-12-27).
' Misure assolute: si puo' rilanciare. Va lanciato dopo 2_MASCHERE_E_CODICE.ps1, che ricrea le maschere UFF.
' Uso: cscript 4_ALLARGA_SCHEDA.vbs percorso_del_gestore.mdb   (gestore chiuso)
Option Explicit
Dim a, x, c, i, z, n
Set a = CreateObject("Access.Application")
a.AutomationSecurity = 1
a.OpenCurrentDatabase WScript.Arguments(0)

Sub Apri(nome)
  a.DoCmd.OpenForm nome, 1, , , , 1
  Set x = a.Forms(nome)
End Sub
Sub Salva(nome)
  a.DoCmd.Close 2, nome, 1
  WScript.Echo "salvata " & nome
End Sub
Sub Mis(nome, l, t, w, h)
  Set c = x.Controls(nome)
  If l >= 0 Then c.Left = l
  If t >= 0 Then c.Top = t
  If w >= 0 Then c.Width = w
  If h >= 0 Then c.Height = h
End Sub

' maschera principale: vale per tutte le attivita'
Apri "AAGESTFrm01_N01_GESTIONI"
x.Width = 21396
x.Section(0).Height = 9107
Mis "TabCtl_01", -1, -1, 20565, 8635
For i = 1 To 11
  z = Right("0" & i, 2)
  Mis "SottForm_Pg_" & z, -1, -1, 20214, 7963
Next
Mis "Casella142", 20790, -1, -1, 8497
For i = 143 To 154
  Mis "Comando" & i, 20820, -1, -1, -1
Next
Salva "AAGESTFrm01_N01_GESTIONI"

Apri "UFF_Frm01_S05_RIEPILOGO"
x.Width = 16500
Mis "ESITO", -1, -1, 4000, -1
For Each c In x.Controls
  If c.ControlType = 100 Then
    If c.Caption = "ESITO" Then c.Width = 4000
  End If
Next
Salva "UFF_Frm01_S05_RIEPILOGO"

Apri "UFF_Frm01_S01_CONTROLLO"
x.Width = 19900
x.Section(0).Height = 7800
Mis "BOX_TESTA", -1, -1, 19700, -1
Mis "LBL_STATO", -1, -1, 16500, -1
Mis "LBL_TEMPO", -1, -1, 16500, -1
Mis "BOX_FONDO", -1, -1, 16500, -1
Mis "ULT_MESSAGGIO", -1, -1, 19700, -1
Mis "SOT_RIEPILOGO", -1, -1, 16900, 4300
For Each c In x.Controls
  If c.ControlType = 100 Then
    If Left(c.Caption, 11) = "Doppio clic" Then c.Left = 17150
  End If
Next
Salva "UFF_Frm01_S01_CONTROLLO"

Apri "UFF_Frm01_S04_AIUTO"
x.Width = 19900
x.Section(0).Height = 7600
Mis "LST_ARGOMENTI", -1, -1, -1, 6900
Mis "ARGOMENTO", -1, -1, 14300, -1
Mis "TESTO", -1, -1, 14300, 6900
Salva "UFF_Frm01_S04_AIUTO"

Apri "UFF_Frm01_S06_CONCORSI"
x.Width = 19900
x.Section(0).Height = 7800
Mis "LST_ANNI", -1, -1, -1, 7250
Mis "LST_CONCORSI", -1, -1, -1, 6650
Mis "CHK_KO", -1, 7250, -1, -1
Mis "LST_RUOTE", -1, -1, 10700, -1
For Each c In x.Controls
  If c.ControlType = 100 Then
    If c.Caption = "Mostra solo da sistemare" Then c.Top = 7220
  End If
Next
Salva "UFF_Frm01_S06_CONCORSI"
a.Quit 2
