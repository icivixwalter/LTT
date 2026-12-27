Option Compare Database
Option Explicit
' =====================================================================
'  P08_UFF_TB00_Mdl_02_GESTIONE
'  Codice del gestore 08_UFF_GE: filtri letti dalle query, orologio con barra, scarico.
' =====================================================================
Public Const FRM As String = "P08_UFF_TB00_Frm_01_GESTIONE"
Private mAnno As Integer, mData As Date, mRuota As String, mNumeri As String, mInizio As Date, mLavora As Boolean

' ---- filtri: li imposta la finestra, li leggono le query salvate
Public Function fAnno() As Integer
    If mAnno = 0 Then mAnno = Nz(DMax("ANNO", "P08_UFF_TB01_ESTRAZIONI"), Year(Date))
    fAnno = mAnno
End Function
Public Function fData() As Date
    If mData = 0 Then mData = Nz(DMax("DATA_ESTR", "P08_UFF_TB01_ESTRAZIONI"), Date)
    fData = mData
End Function
Public Function fRuota() As String
    fRuota = IIf(mRuota = "", "*", mRuota)
End Function
' Vero se tutti i numeri cercati sono fra i cinque della riga
Public Function fPresi(ByVal a As Variant, ByVal b As Variant, ByVal c As Variant, ByVal d As Variant, ByVal e As Variant) As Boolean
    Dim v As Variant
    If mNumeri = "" Then Exit Function
    For Each v In Split(mNumeri, " ")
        If Val(v) <> a And Val(v) <> b And Val(v) <> c And Val(v) <> d And Val(v) <> e Then Exit Function
    Next
    fPresi = True
End Function

Public Sub Filtra(ByVal anno As Variant, ByVal giorno As Variant, ByVal ruota As Variant, ByVal numeri As Variant)
    Dim i As Integer, s As String, c As String
    mAnno = Val(Nz(anno, 0)): mRuota = Nz(ruota, ""): If mRuota = "(tutte)" Then mRuota = ""
    If IsDate(Nz(giorno, "")) Then mData = CDate(giorno) Else mData = 0
    c = Nz(numeri, "")
    For i = 1 To Len(c): s = s & IIf(Mid$(c, i, 1) Like "#", Mid$(c, i, 1), " "): Next
    Do While InStr(s, "  ") > 0: s = Replace(s, "  ", " "): Loop
    mNumeri = Trim$(s)
End Sub

' ---- orologio e avanzamento
Public Sub Avanza(ByVal perc As Double, ByVal cosa As String)
    Dim f As Object
    If mInizio = 0 Then mInizio = Now()
    If CurrentProject.AllForms(FRM).IsLoaded Then
        Set f = Forms(FRM)
        f!LBL_ORA.Caption = Format(Now(), "hh:nn:ss")
        f!LBL_STATO.Caption = Format(perc, "0") & " %  " & cosa & "   (passati " & Format(Now() - mInizio, "nn:ss") & ")"
        f!BOX_BARRA.Width = 60 + (f!BOX_FONDO.Width - 60) * perc / 100
        f.Repaint
    End If
    DoEvents
End Sub

' La cartella UFF è quella sopra MDB: spostando tutto insieme continua a funzionare
Public Function Cartella() As String
    Cartella = Left$(CurrentProject.Path, InStrRev(CurrentProject.Path, "\") - 1)
End Function

Public Function UffScarica(ByVal daInternet As Boolean) As String
    On Error GoTo ERR_
    If mLavora Then UffScarica = "Sto già lavorando: guarda l'orologio.": Exit Function
    mLavora = True: mInizio = Now(): DoCmd.Hourglass True
    If daInternet Then UffScaricaFile Cartella()
    UffScarica = UffAggiorna(Cartella())
FINE_:
    DoCmd.Hourglass False: Avanza 100, "finito": mLavora = False
    Exit Function
ERR_:
    UffScarica = "NON RIUSCITO: " & Err.Description & ". Resta valido l'archivio di prima."
    Resume FINE_
End Function
