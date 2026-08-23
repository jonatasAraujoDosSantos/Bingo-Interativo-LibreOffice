Option Explicit

' ============================================================
' Painel.bas
' Rotinas de manutenção e limpeza do painel.
' ============================================================

Sub LimparPainelBingo
    Dim oPlanilha As Object
    Dim aColunas As Variant
    Dim i As Long
    Dim nLinha As Long
    Dim oCelula As Object

    On Error GoTo TrataErro

    oPlanilha = ThisComponent.Sheets.getByName("Painel")
    aColunas = Array(1, 4, 7, 10, 13) ' B, E, H, K, N

    For i = LBound(aColunas) To UBound(aColunas)
        For nLinha = 6 To 20
            oCelula = oPlanilha.getCellByPosition(aColunas(i), nLinha)
            oCelula.CellBackColor = -1
        Next nLinha
    Next i

    ' Limpa o último número sorteado.
    oPlanilha.getCellRangeByName("K23").String = ""

    ' Limpa o histórico.
    oPlanilha.getCellRangeByName("B32").String = ""
    Exit Sub

TrataErro:
    MsgBox "Não foi possível limpar o painel." & Chr(13) & _
           "Verifique se a planilha 'Painel' está disponível.", 48, "Bingo Interativo"
End Sub
