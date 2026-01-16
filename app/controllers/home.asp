<%
Sub Controller_Action(a)
    Select Case a
        Case "index": Render "home/index", "Ultra Enterprise Ready"
        Case Else: Handle404()
    End Select
End Sub
%>
