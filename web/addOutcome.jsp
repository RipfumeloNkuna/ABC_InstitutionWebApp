<%-- 
    Document   : addOutcome
    Created on : 16 Jun 2025, 10:04:30 PM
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
         String name=(String)session.getAttribute("name");
        %>
        <h1> Student <%=name%> has been added </h1>
        
         <p>
             please click <a href="index.html">here</a> to go back to main page<br>
             <a href="summary.jsp">summary</a>for summary<br>
             
             please click <a href="menu.html">here</a> to go back to menu page<br>
        </p>
    </body>
</html>
