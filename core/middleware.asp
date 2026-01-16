<%
Sub Middleware_Before()
    If InStr(Request.ServerVariables("URL"), "/admin") > 0 Then
        If Session("user") = "" Then Response.Redirect "/auth/login"
    End If
End Sub
Sub Middleware_After()
End Sub
%>
