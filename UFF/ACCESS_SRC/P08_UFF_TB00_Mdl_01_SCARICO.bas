Option Compare Database
Option Explicit
' =====================================================================
'  P08_UFF_TB00_Mdl_01_SCARICO
'  Archivio ufficiale del Lotto: scarico da internet, copia .csv e proprietario 08_UFF_DATI.mdb.
'  Un solo sorgente (UFF\ACCESS_SRC) per due gestori: 08_UFF_GE e quello del vecchio lotto.
'  Chi lo usa ha una sua Sub pubblica Avanza(percentuale, testo) per l'orologio.
' =====================================================================
' Se il sito cambia indirizzo si corregge qui
Private Const URL_STORICO As String = "https://www.brightstarlottery.it/STORICO_ESTRAZIONI_LOTTO/storico.zip"
Private Const SIGLE As String = "BAFIMINAPARMTOVEGECARN"
Private Const GG0 As Long = 14000
Private Const GGMAX As Long = 50000
Private Const ATTESA As Long = 120          ' secondi: se il sito non risponde si smette
#If VBA7 Then
Private Declare PtrSafe Sub Sleep Lib "kernel32" (ByVal ms As Long)
#Else
Private Declare Sub Sleep Lib "kernel32" (ByVal ms As Long)
#End If

' Scarica l'archivio in <cartella>\storico.txt. Se non riesce dà errore e il file di prima resta al suo posto.
Public Sub UffScaricaFile(ByVal cartella As String)
    Dim h As Object, st As Object, sh As Object, tmp As String, txt As String, fine As Date, n As Long, prima As Long, t As Date
    tmp = Environ("TEMP") & "\UFF_" & Format(Now(), "yyyymmddhhnnss"): MkDir tmp: MkDir tmp & "\f"
    Avanza 5, "mi collego al sito ufficiale"
    Set h = CreateObject("MSXML2.XMLHTTP.6.0")
    h.Open "GET", URL_STORICO, True
    h.setRequestHeader "If-Modified-Since", "Sat, 01 Jan 2000 00:00:00 GMT"
    h.send
    fine = Now()
    Do While h.readyState <> 4
        n = DateDiff("s", fine, Now())
        If n > ATTESA Then h.abort: Err.Raise vbObjectError + 1, , "il sito non risponde da " & ATTESA & " secondi"
        If n <> prima Then prima = n: Avanza 5, "aspetto la risposta del sito (" & n & " s)"
        Sleep 50: DoEvents
    Loop
    If h.Status <> 200 Then Err.Raise vbObjectError + 1, , "il sito risponde " & h.Status
    Set st = CreateObject("ADODB.Stream"): st.Type = 1: st.Open: st.Write h.responseBody: st.SaveToFile tmp & "\storico.zip", 2: st.Close
    Avanza 40, "apro il file ricevuto"
    Set sh = CreateObject("Shell.Application")
    If sh.NameSpace(CVar(tmp & "\storico.zip")) Is Nothing Then Err.Raise vbObjectError + 1, , "il file ricevuto non è uno zip"
    sh.NameSpace(CVar(tmp & "\f")).CopyHere sh.NameSpace(CVar(tmp & "\storico.zip")).Items, 20
    fine = DateAdd("s", 60, Now()): prima = -1
    Do
        t = DateAdd("s", 1, Now()): Do While Now() < t: DoEvents: Loop
        txt = Dir(tmp & "\f\*.txt"): n = 0
        If Len(txt) > 0 Then n = FileLen(tmp & "\f\" & txt)
        If n > 0 And n = prima Then Exit Do
        prima = n
    Loop While Now() < fine
    If n < 1000000 Then Err.Raise vbObjectError + 1, , "il file ricevuto non è l'archivio completo"
    FileCopy tmp & "\f\" & txt, cartella & "\storico.txt"
    On Error Resume Next
    Kill tmp & "\f\*.*": RmDir tmp & "\f": Kill tmp & "\*.*": RmDir tmp
End Sub

' Da storico.txt a UFFICIALE.csv e al proprietario. Aggiunge le righe nuove, corregge le cambiate, toglie quelle che l'ufficiale non ha più.
Public Function UffAggiorna(ByVal cartella As String) As String
    Dim nf As Integer, tutto As String, v() As String, c() As String, i As Long, g As Long, r As Long, k As Long, y As Integer, nu As Integer, ce As Boolean
    Dim u() As Double, primo As Long, ultimo As Long, righe As Long, conc As Long, x As Double, nuove As Long, camb As Long, tolte As Long, e(1 To 5) As Long, na() As Integer, fatto() As Boolean
    Dim db As DAO.Database, rs As DAO.Recordset, w As DAO.Workspace, inTrans As Boolean, en As Long, ed As String
    On Error GoTo ERR_
    If Len(Dir(cartella & "\storico.txt")) = 0 Then Err.Raise vbObjectError + 2, , "manca " & cartella & "\storico.txt"
    Avanza 50, "leggo storico.txt"
    ReDim u(0 To GGMAX, 0 To 10): ReDim na(0 To GGMAX): ReDim fatto(0 To GGMAX, 0 To 10): primo = GGMAX
    nf = FreeFile: Open cartella & "\storico.txt" For Binary Access Read As #nf
    tutto = Space$(LOF(nf)): Get #nf, , tutto: Close #nf
    v = Split(Replace(tutto, vbCr, ""), vbLf): tutto = ""
    For i = 0 To UBound(v)
        c = Split(v(i), vbTab)
        If UBound(c) >= 6 Then
            g = CLng(DateSerial(Left$(c(0), 4), Mid$(c(0), 6, 2), Mid$(c(0), 9, 2))) - GG0
            r = InStr(1, SIGLE, IIf(c(1) = "NZ", "RN", c(1)), vbTextCompare)
            If r Mod 2 = 1 And g >= 0 And g <= GGMAX Then
                x = 0: For k = 2 To 6: x = x * 100# + Val(c(k)): Next
                u(g, r \ 2) = x
                If g < primo Then primo = g
                If g > ultimo Then ultimo = g
            End If
        End If
    Next
    If ultimo = 0 Then Err.Raise vbObjectError + 2, , "storico.txt non ha righe leggibili"
    ' numero del concorso nell'anno: 1, 2, 3 ... Nel 2020 alla ripresa dopo il Covid (05/05) il numero ufficiale è 54
    Avanza 60, "scrivo UFFICIALE.csv"
    nf = FreeFile: Open cartella & "\UFFICIALE.tmp" For Output As #nf
    Print #nf, "ESTRAZIONE;RUOTA;N1;N2;N3;N4;N5;NRO_ANNO"
    For g = primo To ultimo
        ce = False: For r = 0 To 10: If u(g, r) > 0 Then ce = True
        Next
        If ce Then
            If Year(GG0 + g) <> y Then y = Year(GG0 + g): nu = 0
            nu = nu + 1: conc = conc + 1
            If GG0 + g >= CLng(DateSerial(2020, 5, 5)) And y = 2020 And nu < 54 Then nu = 54
            na(g) = nu
            For r = 0 To 10
                If u(g, r) > 0 Then righe = righe + 1: Stacca u(g, r), e: Print #nf, Format(GG0 + g, "dd\/mm\/yyyy") & ";" & Mid$(SIGLE, r * 2 + 1, 2) & ";" & e(1) & ";" & e(2) & ";" & e(3) & ";" & e(4) & ";" & e(5) & ";" & nu
            Next
        End If
    Next
    Close #nf: nf = 0
    If Len(Dir(cartella & "\UFFICIALE.csv")) > 0 Then Kill cartella & "\UFFICIALE.csv"
    Name cartella & "\UFFICIALE.tmp" As cartella & "\UFFICIALE.csv"
    If Len(Dir(cartella & "\MDB\08_UFF_DATI.mdb")) > 0 Then
        Avanza 75, "aggiorno il proprietario 08_UFF_DATI"
        DBEngine.SetOption dbMaxLocksPerFile, 3000000
        Set w = DBEngine.Workspaces(0): Set db = w.OpenDatabase(cartella & "\MDB\08_UFF_DATI.mdb")
        w.BeginTrans: inTrans = True
        Set rs = db.OpenRecordset("P08_UFF_TB01_ESTRAZIONI", dbOpenTable)
        Do Until rs.EOF
            g = CLng(rs!DATA_ESTR) - GG0: r = InStr(SIGLE, rs!RUOTA) \ 2
            If u(g, r) = 0 Then
                rs.Delete: tolte = tolte + 1
            Else
                fatto(g, r) = True
                x = (((rs!E1 * 100# + rs!E2) * 100# + rs!E3) * 100# + rs!E4) * 100# + rs!E5
                If x <> u(g, r) Or rs!NRO_ANNO <> na(g) Then
                    Stacca u(g, r), e: camb = camb + 1
                    rs.Edit: For k = 1 To 5: rs.Fields("E" & k) = e(k): Next
                    rs!NRO_ANNO = na(g): rs!DATA_MOD = Now(): rs.Update
                End If
            End If
            rs.MoveNext
        Loop
        For g = primo To ultimo
            For r = 0 To 10
                If u(g, r) > 0 And Not fatto(g, r) Then
                    Stacca u(g, r), e: nuove = nuove + 1
                    rs.AddNew: rs!DATA_ESTR = CDate(GG0 + g): rs!ANNO = Year(GG0 + g): rs!NRO_ANNO = na(g): rs!RUOTA = Mid$(SIGLE, r * 2 + 1, 2)
                    For k = 1 To 5: rs.Fields("E" & k) = e(k): Next
                    rs!ATTIVO = True: rs!DATA_INS = Now(): rs.Update
                End If
            Next
            If g Mod 4000 = 0 Then Avanza 80 + 15 * (g - primo) / (ultimo - primo + 1), "aggiorno il proprietario, anno " & Year(GG0 + g)
        Next
        rs.Close
        Set rs = db.OpenRecordset("P08_UFF_TB02_SCARICHI", dbOpenTable)
        rs.AddNew: rs!DATA_LETTURA = Now(): rs!CONCORSI = conc: rs!RIGHE = righe: rs!DAL = CDate(GG0 + primo): rs!AL = CDate(GG0 + ultimo): rs!NUOVE = nuove: rs!CAMBIATE = camb: rs!TOLTE = tolte: rs!ATTIVO = True: rs!DATA_INS = Now(): rs.Update
        rs.Close: w.CommitTrans: inTrans = False: db.Close
    End If
    UffAggiorna = "Archivio ufficiale: " & conc & " concorsi, " & righe & " righe, dal " & Format(GG0 + primo, "dd/mm/yyyy") & " al " & Format(GG0 + ultimo, "dd/mm/yyyy") & "." & vbCrLf & _
        "Rispetto a prima: " & nuove & " righe nuove, " & camb & " cambiate, " & tolte & " tolte."
    Exit Function
ERR_:
    en = Err.Number: ed = Err.Description
    If nf > 0 Then Close #nf
    If inTrans Then w.Rollback
    Err.Raise en, , ed
End Function

Private Sub Stacca(ByVal x As Double, e() As Long)
    Dim k As Long, q As Double
    For k = 5 To 1 Step -1: q = Int(x / 100#): e(k) = x - q * 100#: x = q: Next
End Sub
