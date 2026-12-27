' Allarga e abbassa le tabelle di ARCHIVI LOTTO fino a 1/3 di cm dal bordo destro e basso della scheda (utente, 2026-12-27).
' Misure assolute (567 = 1 cm, 189 = 1/3 di cm), legate alla scheda di 4_ALLARGA_SCHEDA.vbs (20214 x 7963): si puo' rilanciare, dopo il 4.
' Uso: cscript 6_ALLARGA_TABELLE.vbs percorso_del_gestore.mdb   (gestore chiuso)
Option Explicit
Const FRM = "GESTLOTTO_Frm01_M01_ARCHIVI_md_schede"
Dim a, x, i, z, dx, basso
Set a = CreateObject("Access.Application")
a.AutomationSecurity = 1
a.OpenCurrentDatabase WScript.Arguments(0)
a.DoCmd.OpenForm FRM, 1, , , , 1
Set x = a.Forms(FRM)
dx = 20214 - 189
basso = 7963 - 189 - x.Section(1).Height
x.Width = 20150
x.Section(0).Height = basso + 125
x.Controls("TabCtl_01").Width = dx + 115 - 60
x.Controls("TabCtl_01").Height = basso + 115
For i = 1 To 10
  z = "SottForm_Pg_" & Right("0" & i, 2)
  x.Controls(z).Width = dx - x.Controls(z).Left
  x.Controls(z).Height = basso - x.Controls(z).Top
Next
x.Controls("LBL_TITOLO_1").Width = dx - x.Controls("LBL_TITOLO_1").Left
x.Controls("Linea65").Width = dx - x.Controls("Linea65").Left
WScript.Echo "maschera " & x.Width & " x " & (x.Section(0).Height + x.Section(1).Height) & "  tabella 4: destra " & (x.Controls("SottForm_Pg_04").Left + x.Controls("SottForm_Pg_04").Width) & " basso " & (x.Section(1).Height + x.Controls("SottForm_Pg_04").Top + x.Controls("SottForm_Pg_04").Height)
a.DoCmd.Close 2, FRM, 1
a.Quit 2
