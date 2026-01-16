<%
Sub Controller_Action(a)
    Response.ContentType = "application/json"
    Select Case a
        Case "users": Response.Write "[{\"id\":1}]"
        Case Else: Handle404()
    End Select
End Sub
%>
