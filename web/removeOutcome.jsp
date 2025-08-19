<%-- 
    Document   : removeOutcome
    Created on : 16 Jun 2025, 10:00:07 PM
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
          Long student_number= (Long) session.getAttribute("student_Number");
        %>
        <h1> Student <%=student_number%> has been removed </h1>
    
         <p>
            please click <a href="index.html">here</a> to go back to main page
        </p>
    </body>
</html>
