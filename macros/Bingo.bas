Option Explicit

' ============================================================
' Bingo.bas
' Responsável pela marcação, histórico e último número sorteado.
' ============================================================

Const LINHA_INICIAL As Long = 6   ' índice UNO = linha visual 7
Const LINHA_FINAL As Long = 20    ' índice UNO = linha visual 21
Const COR_MARCADO As Long = 9498256 ' RGB(144,238,144)
Const DELIMITADOR As String = "  -  "

Function MarcarNumeroBingo(oEvento As Object) As Boolean
    Dim oPlanilha As Object
    Dim oEndereco As Object
    Dim oUltimo As Object
    Dim oHistorico As Object
    Dim sNumero As String
    Dim sHistorico As String
    Dim nNumero As Long
    Dim bMarcado As Boolean

    On Error GoTo TrataErro
    MarcarNumeroBingo = False

    If Not oEvento.supportsService("com.sun.star.sheet.SheetCell") Then Exit Function

    oPlanilha = oEvento.getSpreadsheet()
    oEndereco = oEvento.getCellAddress()

    ' O painel real ocupa B7:B21, E7:E21, H7:H21, K7:K21 e N7:N21.
    If Not EhCelulaDoPainel(oEndereco.Column, oEndereco.Row) Then Exit Function

    If Not IsNumeric(oEvento.Value) Then Exit Function
    nNumero = CLng(oEvento.Value)
    If nNumero < 1 Or nNumero > 75 Then Exit Function

    sNumero = Format(nNumero, "00")
    oUltimo = oPlanilha.getCellRangeByName("K23")
    oHistorico = oPlanilha.getCellRangeByName("B32")
    sHistorico = Trim(oHistorico.String)

    bMarcado = (oEvento.CellBackColor <> -1)

    If Not bMarcado Then
        ' Marca o número.
        oEvento.CellBackColor = COR_MARCADO

        ' Atualiza o último número sorteado.
        oUltimo.String = sNumero

        ' Adiciona ao histórico somente se ainda não existir.
        If Not NumeroNoHistorico(sHistorico, sNumero) Then
            If sHistorico = "" Then
                oHistorico.String = sNumero
            Else
                oHistorico.String = sHistorico & DELIMITADOR & sNumero
            End If
        End If
    Else
        ' Desmarca o número.
        oEvento.CellBackColor = -1

        ' Remove do histórico.
        sHistorico = RemoverDoHistorico(sHistorico, sNumero)
        oHistorico.String = sHistorico

        ' O último número passa a ser o último item restante.
        oUltimo.String = UltimoDoHistorico(sHistorico)
    End If

    MarcarNumeroBingo = True
    Exit Function

TrataErro:
    MarcarNumeroBingo = False
End Function

Private Function EhCelulaDoPainel(nColuna As Long, nLinha As Long) As Boolean
    Dim bColunaValida As Boolean

    EhCelulaDoPainel = False

    If nLinha < LINHA_INICIAL Or nLinha > LINHA_FINAL Then Exit Function

    ' B, E, H, K e N no índice UNO.
    bColunaValida = (nColuna = 1 Or nColuna = 4 Or nColuna = 7 Or nColuna = 10 Or nColuna = 13)
    If Not bColunaValida Then Exit Function

    EhCelulaDoPainel = True
End Function

Private Function NumeroNoHistorico(sHistorico As String, sNumero As String) As Boolean
    Dim aItens() As String
    Dim i As Long

    NumeroNoHistorico = False
    If Trim(sHistorico) = "" Then Exit Function

    aItens = Split(sHistorico, DELIMITADOR)
    For i = LBound(aItens) To UBound(aItens)
        If Trim(aItens(i)) = sNumero Then
            NumeroNoHistorico = True
            Exit Function
        End If
    Next i
End Function

Private Function RemoverDoHistorico(sHistorico As String, sNumero As String) As String
    Dim aItens() As String
    Dim sResultado As String
    Dim i As Long

    RemoverDoHistorico = ""
    If Trim(sHistorico) = "" Then Exit Function

    aItens = Split(sHistorico, DELIMITADOR)

    For i = LBound(aItens) To UBound(aItens)
        If Trim(aItens(i)) <> sNumero And Trim(aItens(i)) <> "" Then
            If sResultado = "" Then
                sResultado = Trim(aItens(i))
            Else
                sResultado = sResultado & DELIMITADOR & Trim(aItens(i))
            End If
        End If
    Next i

    RemoverDoHistorico = sResultado
End Function

Private Function UltimoDoHistorico(sHistorico As String) As String
    Dim aItens() As String
    Dim nUltimo As Long

    UltimoDoHistorico = ""
    If Trim(sHistorico) = "" Then Exit Function

    aItens = Split(sHistorico, DELIMITADOR)
    nUltimo = UBound(aItens)
    UltimoDoHistorico = Trim(aItens(nUltimo))
End Function
