<!--#include file="config.asp"-->
<!--#include file="router.asp"-->
<!--#include file="error.asp"-->
<!--#include file="middleware.asp"-->
<!--#include file="services.asp"-->
<!--#include file="db.asp"-->
<!--#include file="security.asp"-->
<!--#include file="orm.asp"-->
<!--#include file="jwt.asp"-->
<!--#include file="cache.asp"-->
<!--#include file="logger.asp"-->
<%
Sub App_Run()
    On Error Resume Next
    LogInfo "Request: " & Request.ServerVariables("URL")
    Call Middleware_Before()
    Call RouteRequest()
    Call Middleware_After()
    If Err.Number <> 0 Then
        LogError Err.Description
        Handle500 Err.Description
    End If
End Sub
%>
