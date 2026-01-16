<html><body>
<h1><%=Application("APP_NAME")%></h1>
<% Server.Execute("/app/views/" & Session("viewPath") & ".asp") %>
</body></html>
