<%
Sub LogInfo(msg)
    LogWrite "INFO", msg
End Sub

Sub LogError(msg)
    LogWrite "ERROR", msg
End Sub

Sub LogWrite(level,msg)
    Dim fso,f,path
    path = Server.MapPath("/logs/app.log")
    Set fso = CreateObject("Scripting.FileSystemObject")
    Set f = fso.OpenTextFile(path,8,True)
    f.WriteLine Now() & " [" & level & "] " & msg
    f.Close
End Sub
%>
