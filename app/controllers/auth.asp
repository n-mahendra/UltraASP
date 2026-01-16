<%
Sub Controller_Action(a)
    Select Case a
        Case "login": Login()
        Case Else: Handle404()
    End Select
End Sub

Sub Login()
    If Request.Form("u")<>"" Then
        Session("user") = Request.Form("u")
        Response.Redirect "/admin/dashboard"
    End If
    Render "auth/login", ""
End Sub
%>
