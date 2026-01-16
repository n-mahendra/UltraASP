<%
Function GenerateJWT(user)
    GenerateJWT = user & "." & Application("JWT_SECRET")
End Function

Function ValidateJWT(token)
    ValidateJWT = InStr(token, Application("JWT_SECRET")) > 0
End Function
%>
