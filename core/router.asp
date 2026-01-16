<!--#include file="controller.asp"-->
<%
Sub RouteRequest()
    Dim p, parts
    p = LCase(Request.ServerVariables("PATH_INFO"))
    If p = "" Or p = "/" Then p = "/home/index"
    parts = Split(Mid(p,2), "/")
    Dispatch parts(0), parts(1)
End Sub
%>
