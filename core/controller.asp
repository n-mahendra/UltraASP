<%
Sub Dispatch(c, a)
    Select Case c
        Case "home": Server.Execute("/app/controllers/home.asp")
        Case "auth": Server.Execute("/app/controllers/auth.asp")
        Case "api": Server.Execute("/app/controllers/api.asp")
        Case "admin": Server.Execute("/app/controllers/admin.asp")
        Case Else: Handle404()
    End Select
    Call Controller_Action(a)
End Sub
%>
