Option Explicit

' ============================================================
' Apresentacao.bas
' Controle do modo de apresentação do Bingo.
' ============================================================

Sub AlternarModoApresentacao
    Dim oDoc As Object
    Dim oController As Object
    Dim oFrame As Object
    Dim oDispatcher As Object
    Dim args(0) As New com.sun.star.beans.PropertyValue

    On Error GoTo TrataErro

    oDoc = ThisComponent
    oController = oDoc.CurrentController
    oFrame = oController.Frame
    oDispatcher = createUnoService("com.sun.star.frame.DispatchHelper")

    ' Alterna o modo de tela cheia.
    oDispatcher.executeDispatch(oFrame, ".uno:FullScreen", "", 0, Array())

    ' Alterna a exibição dos cabeçalhos de linhas e colunas.
    oDispatcher.executeDispatch(oFrame, ".uno:ViewRowColumnHeaders", "", 0, Array())

    ' Define um zoom inicial adequado para apresentação.
    args(0).Name = "Zoom.Value"
    args(0).Value = 150
    oDispatcher.executeDispatch(oFrame, ".uno:Zoom", "", 0, args())
    Exit Sub

TrataErro:
    MsgBox "Não foi possível alternar o modo de apresentação." & Chr(13) & _
           "Tente novamente com o documento ativo.", 48, "Bingo Interativo"
End Sub
