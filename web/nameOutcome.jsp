<%-- 
    Document   : nameOutcome
    Created on : 17 Jun 2025, 7:23:21 PM
    Author     : ripfu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            String computerName=pageContext.getServletContext().getInitParameter("computer_name");
         String name=(String)session.getAttribute("name");
        %>
        
        <h1>Hi <b><%=name%></b> . i'm <b><%=computerName%></b></h1>
     <p>to continue click <a href="menu.html">here</a></p>
    </body>
</html>
