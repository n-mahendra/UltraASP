<%
Function Find(table, id)
    Set Find = Query("SELECT * FROM " & table & " WHERE id=" & id)
End Function

Function All(table)
    Set All = Query("SELECT * FROM " & table)
End Function
%>
