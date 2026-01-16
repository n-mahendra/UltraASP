<%
Sub Handle404()
    Response.Status = "404 Not Found"
    Response.Write "<h1>404</h1>"
    Response.End
End Sub

Sub Handle500(msg)
    Response.Status = "500 Internal Server Error"
    Response.Write "<h1>500</h1>" & msg
    Response.End
End Sub
%>
