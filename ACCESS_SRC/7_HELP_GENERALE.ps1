# Help generale collegato al gestore (utente, 2026-12-27): tabella HELP_TbVOCI, maschera AAA_HELP_Frm01_GENERALE, pulsante ? sotto il binocolo.
# In alto la domanda (utente, 2026-12-27): filtra a ogni lettera, con parole a meta' e sinonimi (UGUALI, nel codice qui sotto).
# Scegliendo una pagina il gestore ci va da solo; una casella o un pulsante si colora. L'help non preme mai i pulsanti.
# Testi e collegamenti in help_generale.json (UTF-8): attivita', gruppo, voce, cambia i dati, testo, pagina, linguetta interna, dove (M = gestore, S = sottomaschera), controlli e, se c'e', il file di esempio nella cartella PDF.
# Il nome comincia con AAA: il vecchio codice prende come maschera principale l'ultima aperta in ordine alfabetico, che deve restare AAGESTFrm01.
# Per cambiare un testo: si cambia li' e si rilancia, a gestore chiuso. Va lanciato dopo il 5.
param([string]$f='C:\CASA\LTT\LTT_SOLO_PC\PROVA_ALLINEAMENTO\GESTIONI\GESTIONI_PROVA_ALLINEAMENTO.mdb')
$ErrorActionPreference='Stop'; $esito=2; $N='AAA_HELP_Frm01_GENERALE'; $M='AAGESTFrm01_N01_GESTIONI'
$voci=ConvertFrom-Json ([IO.File]::ReadAllText("$PSScriptRoot\help_generale.json",[Text.Encoding]::UTF8))
$e=New-Object -ComObject DAO.DBEngine.120; $d=$e.OpenDatabase($f,$true)
if(@($d.TableDefs|%{$_.Name}) -contains 'HELP_TbVOCI'){ $d.TableDefs.Delete('HELP_TbVOCI') }
$d.Execute('CREATE TABLE HELP_TbVOCI (ID LONG CONSTRAINT PK PRIMARY KEY, ATTIVITA TEXT(60), GRUPPO TEXT(60), VOCE TEXT(80), CAMBIA TEXT(60), TESTO MEMO, PAG LONG, INTERNA LONG, DOVE TEXT(1), CTL TEXT(80), PDF TEXT(80))',128)
$r=$d.OpenRecordset('HELP_TbVOCI'); $i=0; foreach($v in $voci){ $i++; $r.AddNew(); $r.Fields.Item('ID').Value=$i; $k=0; foreach($c in 'ATTIVITA','GRUPPO','VOCE','CAMBIA','TESTO','PAG','INTERNA','DOVE','CTL'){ if($c -notin 'PAG','INTERNA' -and "$($v[$k])" -ne ''){ $r.Fields.Item($c).Value=[string]($v[$k] -replace "`n","`r`n") }; $k++ }; if("$($v[9])" -ne ''){ $r.Fields.Item('PDF').Value=[string]$v[9] }; $r.Fields.Item('PAG').Value=[int]$v[5]; $r.Fields.Item('INTERNA').Value=[int]$v[6]; $r.Update() }; $r.Close(); $d.Close(); [void][Runtime.InteropServices.Marshal]::ReleaseComObject($e); "voci: $i"
# pagina AIUTO di CONTROLLO UFFICIALE: gli stessi testi di aiuto.json
$js=ConvertFrom-Json ([IO.File]::ReadAllText("$PSScriptRoot\aiuto.json",[Text.Encoding]::UTF8)); $e2=New-Object -ComObject DAO.DBEngine.120; $d2=$e2.OpenDatabase($f)
if(@($d2.TableDefs|%{$_.Name}) -contains 'UFF_TbAIUTO'){ $d2.Execute('DELETE FROM UFF_TbAIUTO',128); $r2=$d2.OpenRecordset('UFF_TbAIUTO'); $i=0; foreach($x in $js){ $i++; $r2.AddNew(); $r2.Fields.Item('ID').Value=$i; $r2.Fields.Item('ARGOMENTO').Value=[string]$x[0]; $r2.Fields.Item('TESTO').Value=[string]($x[1] -replace "`n","`r`n"); $r2.Update() }; $r2.Close(); "pagina AIUTO: $i argomenti" }; $d2.Close()
$cod=@'
Private Const GEST As String = "AAGESTFrm01_N01_GESTIONI"
Private mLuogo As String             ' attivita', pagina e linguetta interna viste l'ultima volta
Private mCol As Collection           ' controlli colorati, con i colori di prima
Private mVoci As Variant             ' voci dell'help per la ricerca: ID, titolo, attivita' e gruppo, testo
Private mCerca As Boolean            ' vero mentre l'elenco mostra le risposte a una domanda
Private Const INUTILI As String = " come dove che cosa chi il lo la gli le un una uno di da in con su per tra fra ed si mi ti ci non del dello della dei degli delle al allo alla ai agli alle nel nella nei sul sulla dal dalla posso devo voglio vorrei fare faccio fa serve servono quando quale quali perche metto mettere sono quanto questo questa "
' Parole che valgono uguale, un gruppo per ogni barra
Private Const UGUALI As String = "excel xls xlsx foglio|fermare stop bloccare interrompere annullare|scaricare download internet sito|data periodo giorno|cancellare eliminare togliere|aprire avviare|salvare copia backup|csv txt testo|errore messaggio avviso|bottone pulsante tasto|aggiornare caricare nuove|cercare trovare filtro"

Private Sub Form_Load()
    Dim s As String
    Set mCol = New Collection
    If Aperto() Then Me.Move Forms(GEST).WindowLeft + Forms(GEST).WindowWidth - Me.WindowWidth - 1500, 2650
    s = AttGestore()
    If DCount("*", "HELP_TbVOCI", "ATTIVITA='" & Replace(s, "'", "''") & "'") = 0 Then s = "IN GENERALE"
    VaiAttivita s
    If s <> "IN GENERALE" Then Segui
    mLuogo = Luogo()
End Sub

Private Function Aperto() As Boolean
    Aperto = CurrentProject.AllForms(GEST).IsLoaded
End Function

Private Function AttGestore() As String
    If Aperto() Then AttGestore = Nz(Forms(GEST)!Cmb_02_TXT.Column(0), "")
End Function

' Dove si trova adesso il gestore
Private Function Luogo() As String
    Dim p As Long, i As Long
    On Error GoTo ERR_
    If Not Aperto() Then Exit Function
    p = Forms(GEST)!TabCtl_01.Value: i = -1
    If p = 0 And AttGestore() = "ARCHIVI LOTTO" Then i = Forms(GEST)!SottForm_Pg_01.Form!TabCtl_01.Value
ERR_:
    Luogo = AttGestore() & "|" & p & "|" & i
End Function

' Ogni mezzo secondo: se l'utente ha cambiato pagina nel gestore, l'help lo segue
Public Sub Form_Timer()
    If Not Aperto() Then DoCmd.Close acForm, Me.Name: Exit Sub
    If Uff_Occupato() Or mCerca Then Exit Sub
    If Luogo() <> mLuogo Then mLuogo = Luogo(): Segui
End Sub

Private Sub Segui()
    Dim a() As String, n As Variant
    a = Split(Luogo(), "|")
    n = DLookup("ID", "HELP_TbVOCI", "ATTIVITA='" & Replace(a(0), "'", "''") & "' AND PAG=" & a(1) & " AND INTERNA=" & a(2) & " AND CTL Is Null")
    If IsNull(n) Then Exit Sub
    If Nz(Me!LST_ATT, "") <> a(0) Then VaiAttivita a(0)
    Dettaglio CLng(n), False
End Sub

Public Sub VaiAttivita(ByVal s As String)
    Me!LST_ATT = s
    mCerca = False: Me!LBL_TROVATE.Caption = "Fai una domanda, anche con parole a met" & Chr$(224)
    Me!LST_VOCI.RowSource = "SELECT ID, GRUPPO, VOCE FROM HELP_TbVOCI WHERE ATTIVITA='" & Replace(s, "'", "''") & "' ORDER BY ID"
    Dettaglio CLng(Me!LST_VOCI.ItemData(0)), False
End Sub

' Scrive il dettaglio di una voce e, se vai e' vero, la mostra nel gestore
Private Sub Dettaglio(ByVal nID As Long, ByVal vai As Boolean)
    Dim r As DAO.Recordset, s As String
    Set r = CurrentDb.OpenRecordset("SELECT * FROM HELP_TbVOCI WHERE ID=" & nID, dbOpenSnapshot)
    If Not r.EOF Then
        Me!LST_VOCI = nID
        If mCerca Then Me!LST_ATT = r!ATTIVITA
        Me!TXT_VOCE = r!VOCE: Me!TXT_CAMBIA = r!CAMBIA: Me!TXT_TESTO = r!TESTO
        Me!TXT_CAMBIA.ForeColor = IIf(Left$(r!CAMBIA, 1) = "S", vbRed, 32768)
        Me!CMD_PDF.Visible = Not IsNull(r!PDF): Me!CMD_PDF.Tag = Nz(r!PDF, "")
        Scolora
        s = " "
        If vai Then s = Mostra(r)
        Me!LBL_DOVE.Caption = s
    End If
    r.Close
End Sub

' Porta il gestore sulla pagina della voce e colora caselle e pulsanti. Non preme niente
Private Function Mostra(r As DAO.Recordset) As String
    Dim f As Form, g As Form, c As Variant
    On Error GoTo ERR_
    Mostra = " "
    If r!PAG < 0 And IsNull(r!CTL) Then Exit Function
    If Uff_Occupato() Then Mostra = "Lavoro in corso: il gestore resta dov'" & Chr$(232) & ".": Exit Function
    If (r!ATTIVITA = "ARCHIVI LOTTO" Or r!ATTIVITA = "CONTROLLO UFFICIALE") And r!ATTIVITA <> AttGestore() Then
        Mostra = "Per vederla premi Apri nel gestore.": Exit Function
    End If
    Set f = Forms(GEST)
    If r!PAG >= 0 Then
        If f!TabCtl_01.Value <> r!PAG Then f!TabCtl_01.Value = CLng(r!PAG)
        If r!INTERNA >= 0 Then
            If f!SottForm_Pg_01.Form!TabCtl_01.Value <> r!INTERNA Then f!SottForm_Pg_01.Form!TabCtl_01.Value = CLng(r!INTERNA)
        End If
        Mostra = "Il gestore " & Chr$(232) & " su questa pagina."
    End If
    If Not IsNull(r!CTL) Then
        Set g = f: If r!DOVE = "S" Then Set g = f!SottForm_Pg_01.Form
        For Each c In Split(r!CTL, ","): Colora g.Controls(c): Next
        Mostra = "Nel gestore " & Chr$(232) & " in rosso o arancione."
    End If
    mLuogo = Luogo()
    Exit Function
ERR_:
    Mostra = "Non riesco a mostrarla: " & Err.Description
    mLuogo = Luogo()
End Function

Private Sub Colora(c As Control)
    If c.ControlType = acCheckBox Then Set c = c.Controls(0)
    If c.ControlType = acCommandButton Then
        mCol.Add Array(c, c.ForeColor, c.FontUnderline)
        c.ForeColor = vbRed: c.FontUnderline = True
    Else
        mCol.Add Array(c, c.BackColor, c.BackStyle)
        c.BackStyle = 1: c.BackColor = RGB(255, 165, 0)
    End If
End Sub

' Rimette i colori di prima (se intanto il gestore e' stato chiuso non c'e' niente da rimettere)
Private Sub Scolora()
    Dim v As Variant
    On Error Resume Next
    For Each v In mCol
        If v(0).ControlType = acCommandButton Then
            v(0).ForeColor = v(1): v(0).FontUnderline = v(2)
        Else
            v(0).BackColor = v(1): v(0).BackStyle = v(2)
        End If
    Next
    Set mCol = New Collection
End Sub

Private Sub Form_Unload(Cancel As Integer)
    Scolora
End Sub

' Minuscolo, senza accenti ne' punteggiatura, con uno spazio prima di ogni parola
Private Function Piano(ByVal s As String) As String
    Dim i As Long, c As Long, u As String
    s = LCase$(s)
    For i = 1 To Len(s)
        c = AscW(Mid$(s, i, 1))
        Select Case c
        Case 48 To 57, 97 To 122: u = u & ChrW$(c)
        Case 224, 225: u = u & "a"
        Case 232, 233: u = u & "e"
        Case 236, 237: u = u & "i"
        Case 242, 243: u = u & "o"
        Case 249, 250: u = u & "u"
        Case Else: u = u & " "
        End Select
    Next
    Piano = " " & u & " "
End Function

' Toglie la vocale finale: fermo, fermare e ferma si trovano a vicenda
Private Function Radice(ByVal p As String) As String
    If Len(p) >= 7 And (Right$(p, 3) = "are" Or Right$(p, 3) = "ere" Or Right$(p, 3) = "ire") Then
        p = Left$(p, Len(p) - 3)
    ElseIf Len(p) >= 5 And InStr("aeiou", Right$(p, 1)) > 0 Then
        p = Left$(p, Len(p) - 1)
    End If
    Radice = p
End Function

' La parola scritta e quelle che valgono uguale; basta l'inizio (exc = excel = xls)
Private Function Simili(ByVal p As String) As String
    Dim g As Variant, w As Variant
    p = Radice(p): Simili = p
    If Len(p) < 3 Then Exit Function
    For Each g In Split(UGUALI, "|")
        If InStr(" " & g, " " & p) > 0 Then
            For Each w In Split(g, " "): Simili = Simili & " " & Radice(w): Next
        End If
    Next
End Function

' Quanto una parola risponde: il titolo vale piu' del testo, la parola scritta piu' di un sinonimo
Private Function Punti(ByVal nRiga As Long, ByVal sSimili As String) As Long
    Dim w As Variant, k As Long, n As Long
    For Each w In Split(sSimili, " ")
        n = 0
        If InStr(mVoci(1, nRiga), " " & w) > 0 Then
            n = 12
        ElseIf Len(w) >= 3 And InStr(mVoci(1, nRiga), w) > 0 Then
            n = 8
        ElseIf InStr(mVoci(2, nRiga), " " & w) > 0 Then
            n = 5
        ElseIf InStr(mVoci(3, nRiga), " " & w) > 0 Then
            n = 3
        End If
        If k > 0 And n > 0 Then n = n - 1
        If n > Punti Then Punti = n
        k = k + 1
    Next
End Function

' Filtra le voci di tutti i servizi con la domanda. Restituisce quante sono
Public Function Domanda(ByVal s As String) As Long
    Dim r As DAO.Recordset, p() As String, w As Variant, sW As String, i As Long, k As Long, n As Long, nW As Long, nMax As Long, z As Long, q As String, v() As Long
    If IsEmpty(mVoci) Then
        Set r = CurrentDb.OpenRecordset("SELECT ID, VOCE, ATTIVITA & ' ' & GRUPPO, TESTO FROM HELP_TbVOCI ORDER BY ID", dbOpenSnapshot)
        r.MoveLast: i = r.RecordCount: r.MoveFirst: mVoci = r.GetRows(i): r.Close
        For i = 0 To UBound(mVoci, 2): For k = 1 To 3: mVoci(k, i) = Piano(Nz(mVoci(k, i), "")): Next k, i
    End If
    For Each w In Split(Piano(s), " ")
        If Len(w) > 1 And InStr(INUTILI, " " & w & " ") = 0 Then sW = sW & "|" & Simili(w)
    Next
    If sW = "" Then
        If mCerca Then VaiAttivita Nz(Me!LST_ATT, "IN GENERALE")
        Exit Function
    End If
    p = Split(Mid$(sW, 2), "|"): ReDim v(UBound(mVoci, 2))
    For i = 0 To UBound(v)
        nW = 0: n = 0
        For Each w In p
            z = Punti(i, w): If z > 0 Then nW = nW + 1: n = n + z
        Next
        v(i) = nW * 1000& + n
        If nW > nMax Then nMax = nW
    Next
    mCerca = True
    If nMax = 0 Then
        Me!LST_VOCI.RowSource = "": Me!TXT_VOCE = Null: Me!TXT_CAMBIA = Null: Me!TXT_TESTO = Null: Me!LBL_DOVE.Caption = " ": Scolora
        Me!LBL_TROVATE.Caption = "Nessuna voce: prova con una parola sola o pi" & Chr$(249) & " corta"
        Exit Function
    End If
    ' le voci che rispondono a piu' parole, dalla migliore
    Do
        k = -1: n = nMax * 1000& - 1
        For i = 0 To UBound(v)
            If v(i) > n Then n = v(i): k = i
        Next
        If k < 0 Then Exit Do
        q = q & "," & mVoci(0, k): v(k) = 0: Domanda = Domanda + 1
    Loop
    q = q & ","
    Me!LST_VOCI.RowSource = "SELECT ID, ATTIVITA, VOCE FROM HELP_TbVOCI WHERE InStr('" & q & "', ',' & ID & ',') > 0 ORDER BY InStr('" & q & "', ',' & ID & ',')"
    Me!LBL_TROVATE.Caption = Domanda & IIf(Domanda = 1, " voce trovata", " voci trovate, la migliore in cima")
    Dettaglio CLng(Split(q, ",")(1)), False
End Function

' Filtra a ogni lettera
Public Sub TXT_DOMANDA_Change()
    Domanda Me!TXT_DOMANDA.Text
End Sub

' Invio: mostra nel gestore la voce in cima. Esc: toglie la domanda
Public Sub TXT_DOMANDA_KeyDown(KeyCode As Integer, Shift As Integer)
    If KeyCode = vbKeyReturn Then
        KeyCode = 0: If mCerca And Not IsNull(Me!LST_VOCI) Then Dettaglio CLng(Me!LST_VOCI), True
    ElseIf KeyCode = vbKeyEscape Then
        KeyCode = 0: Me!TXT_DOMANDA.Text = ""
    End If
End Sub

Public Sub CMD_PULISCI_Click()
    Me!TXT_DOMANDA = Null: mCerca = False
    VaiAttivita Nz(Me!LST_ATT, "IN GENERALE"): Me!TXT_DOMANDA.SetFocus
End Sub

' Esempio in PDF della voce: i file stanno nella cartella PDF del lotto (utente, 2026-12-27)
Public Sub CMD_PDF_Click()
    Dim p As String
    p = "C:\CASA\LTT\LTT\PDF" & Me!CMD_PDF.Tag
    If Len(Dir$(p)) = 0 Then MsgBox "Non trovo l'esempio " & p, vbExclamation, "HELP": Exit Sub
    Shell "explorer.exe """ & p & """", vbNormalFocus
End Sub

Public Sub LST_ATT_AfterUpdate()
    Me!TXT_DOMANDA = Null
    VaiAttivita Me!LST_ATT
End Sub

Public Sub LST_VOCI_AfterUpdate()
    If Not IsNull(Me!LST_VOCI) Then Dettaglio CLng(Me!LST_VOCI), True
End Sub

' Doppio clic su un'attivita' della pagina generale: va al suo dettaglio
Public Sub LST_VOCI_DblClick(Cancel As Integer)
    If Me!LST_ATT = "IN GENERALE" And InStr(Me!LST_VOCI.Column(1), "2 ") = 1 Then VaiAttivita Me!LST_VOCI.Column(2)
End Sub

' Sceglie LOTTO e l'attivita' nelle caselle del gestore, come farebbe l'utente
Public Sub CMD_APRI_Click()
    Dim f As Form, n As Long
    On Error GoTo ERR_
    If Me!LST_ATT <> "ARCHIVI LOTTO" And Me!LST_ATT <> "CONTROLLO UFFICIALE" Then MsgBox "Scegli ARCHIVI LOTTO o CONTROLLO UFFICIALE.", vbInformation, "HELP": Exit Sub
    If Uff_Occupato() Then MsgBox "C'" & Chr$(232) & " un lavoro in corso: aspetta la fine.", vbInformation, "HELP": Exit Sub
    If Me!LST_ATT <> AttGestore() Then
        n = Me!LST_VOCI: Scolora
        Set f = Forms(GEST)
        If Nz(f!Cmb_01_TXT.Column(0), "") <> "LOTTO" Then Scegli f!Cmb_01_TXT, "LOTTO": f.Cmb_01_TXT_AfterUpdate
        Scegli f!Cmb_02_TXT, Me!LST_ATT: f.Cmb_02_TXT_AfterUpdate
        Dettaglio n, True
        mLuogo = Luogo()
    End If
    Exit Sub
ERR_:
    MsgBox Err.Description, vbExclamation, "HELP"
End Sub

Private Sub Scegli(c As ComboBox, ByVal testo As String)
    Dim i As Long
    For i = 0 To c.ListCount - 1
        ' in queste caselle il valore e' il posto nella lista (BoundColumn 0), senza contare la riga dei titoli
        If Nz(c.Column(0, i), "") = testo Then c.Value = i + c.ColumnHeads: Exit Sub
    Next
    Err.Raise vbObjectError + 1, , "Voce non trovata: " & testo
End Sub
'@
$a=New-Object -ComObject Access.Application; $a.AutomationSecurity=1
try{
 $a.OpenCurrentDatabase($f); $a.DoCmd.SetWarnings($false)
 if(@($a.CurrentProject.AllForms|%{$_.Name}) -contains $N){ $a.DoCmd.DeleteObject(2,$N) }
 $x=$a.CreateForm(); $x.Caption='HELP DEL GESTORE'; $x.DefaultView=0; $x.RecordSelectors=$false; $x.NavigationButtons=$false; $x.DividingLines=$false; $x.ScrollBars=0; $x.PopUp=$true; $x.Width=7400; $x.Section(0).Height=8000; $x.Section(0).BackColor=12632256
 function Ctl($t,$c,$h,$nome,$l=80,$w=7240){ $q=$a.CreateControl($x.Name,$t,0,'','',$l,$c,$w,$h); $q.Name=$nome; $q.FontName='Arial'; ,$q }
 $q=Ctl 109 80 400 'TXT_DOMANDA' 80 6400; $q.FontSize=12; $q.BackColor=10092543; $q.OnChange='[Event Procedure]'; $q.OnKeyDown='[Event Procedure]'; $q.ControlTipText='Scrivi una domanda o un pezzo di parola: excel, ferm, data. Invio = mostra nel gestore, Esc = cancella'
 $q=Ctl 104 80 400 'CMD_PULISCI' 6560 760; $q.Caption='X'; $q.FontSize=11; $q.FontWeight=700; $q.ControlTipText='Toglie la domanda'; $q.OnClick='[Event Procedure]'
 $q=Ctl 100 510 290 'LBL_TROVATE'; $q.Caption=' '; $q.FontSize=10; $q.FontWeight=700; $q.ForeColor=8388608
 $q=Ctl 110 840 1000 'LST_ATT' 80 4300; $q.RowSourceType='Table/Query'; $q.RowSource='SELECT ATTIVITA FROM HELP_TbVOCI GROUP BY ATTIVITA ORDER BY Min(ID)'; $q.FontSize=10; $q.AfterUpdate='[Event Procedure]'
 $q=Ctl 104 840 1000 'CMD_APRI' 4500 2820; $q.Caption='Apri nel gestore'; $q.FontSize=10; $q.FontWeight=700; $q.OnClick='[Event Procedure]'
 $q=Ctl 110 1900 2700 'LST_VOCI'; $q.RowSourceType='Table/Query'; $q.ColumnCount=3; $q.ColumnWidths='0;2300;4600'; $q.BoundColumn=1; $q.FontSize=9; $q.AfterUpdate='[Event Procedure]'; $q.OnDblClick='[Event Procedure]'
 $q=Ctl 109 4660 400 'TXT_VOCE'; $q.FontSize=12; $q.FontWeight=700; $q.Locked=$true
 $q=Ctl 100 5140 300 'LBL_4' 80 1800; $q.Caption='Cambia i dati?'; $q.FontSize=10; $q.FontWeight=700; $q.ForeColor=8388608
 $q=Ctl 109 5120 320 'TXT_CAMBIA' 1900 3500; $q.FontSize=10; $q.FontWeight=700; $q.Locked=$true
 $q=Ctl 104 5110 340 'CMD_PDF' 5500 1820; $q.Caption='Esempio PDF'; $q.FontSize=10; $q.FontWeight=700; $q.Visible=$false; $q.OnClick='[Event Procedure]'; $q.ControlTipText='Apre l''esempio nella cartella PDF'
 $q=Ctl 100 5500 300 'LBL_DOVE'; $q.Caption=' '; $q.FontSize=10; $q.FontWeight=700; $q.ForeColor=16711680
 $q=Ctl 109 5840 2080 'TXT_TESTO'; $q.FontSize=10; $q.ScrollBars=2; $q.Locked=$true
 $x.OnLoad='[Event Procedure]'; $x.OnUnload='[Event Procedure]'; $x.OnTimer='[Event Procedure]'; $x.TimerInterval=500
 $x.HasModule=$true; $x.Module.AddFromString($cod); $v=$x.Name; $a.DoCmd.Save(2,$v); $a.DoCmd.Close(2,$v,1); $a.DoCmd.Rename($N,2,$v)
 # segno di lavoro in corso, letto dall'help
 $u='UFF_Mdl01_CONTROLLO_UFFICIALE'; $a.DoCmd.OpenModule($u); $o=$a.Modules.Item($u); if($o.Lines(1,$o.CountOfLines) -notmatch 'Function Uff_Occupato'){ $o.InsertLines($o.CountOfLines+1,"`r`n' Vero mentre un lavoro e' in corso: l'help non cambia pagina`r`nPublic Function Uff_Occupato() As Boolean`r`n    Uff_Occupato = mOccupato`r`nEnd Function") }; $a.DoCmd.Close(5,$u,1)
 # pulsante ? : Comando144, gia' presente e nascosto sotto il binocolo; le due scelte diventano pubbliche per l'help
 $a.DoCmd.OpenForm($M,1); $y=$a.Forms.Item($M); $q=$y.Controls.Item('Comando144'); $q.Picture=''; $q.Enabled=$true; $q.Visible=$true; $q.Caption='?'; $q.FontName='Arial'; $q.FontSize=16; $q.FontWeight=700; $q.ControlTipText='Help del gestore'; $q.OnClick='[Event Procedure]'
 $o=$y.Module; for($i=1;$i -le $o.CountOfLines;$i++){ $t=$o.Lines($i,1); if($t -match '^Private (Static )?Sub Cmb_0[12]_TXT_AfterUpdate\('){ $o.ReplaceLine($i,($t -replace '^Private','Public')) } }
 # pagina 2 vuota (BASI TERNO): il vecchio codice dava "oggetto chiuso o eliminato"
 for($i=1;$i -le $o.CountOfLines;$i++){ if($o.Lines($i,1).Trim() -eq 'Me.SottForm_Pg_02.Form.Refresh'){ $o.ReplaceLine($i,'        If Me.SottForm_Pg_02.SourceObject > "" Then Me.SottForm_Pg_02.Form.Refresh') } }
 if($o.Lines(1,$o.CountOfLines) -match 'Sub Comando144_Click'){ $i=$o.ProcStartLine('Comando144_Click',0); $o.DeleteLines($i,$o.ProcCountLines('Comando144_Click',0)) }
 $o.AddFromString("' Help collegato al gestore`r`nPrivate Sub Comando144_Click()`r`n    DoCmd.OpenForm `"$N`"`r`nEnd Sub`r`n")
 $a.DoCmd.Close(2,$M,1); $a.DoCmd.OpenModule($u); $a.RunCommand(126); "compilato: $($a.IsCompiled)"; $esito=1
}catch{ "ERRORE $_ riga $($_.InvocationInfo.ScriptLineNumber)" }finally{ $a.Quit($esito) }
