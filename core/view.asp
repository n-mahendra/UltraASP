<%
Sub Render(v,d)
    Session("viewPath") = v
    Session("viewData") = d
    Server.Execute("/app/views/shared/layout.asp")
End Sub
%>
