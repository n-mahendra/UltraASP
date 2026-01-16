<%
Sub Controller_Action(a)
    Select Case a
        Case "dashboard": Render "admin/dashboard", "Welcome Admin"
        Case Else: Handle404()
    End Select
End Sub
%>
