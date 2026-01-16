<%
Sub CacheSet(k,v): Application(k)=v: End Sub
Function CacheGet(k): CacheGet = Application(k): End Function
%>
