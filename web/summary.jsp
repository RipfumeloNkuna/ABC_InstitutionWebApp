<%-- 
    Document   : summary
    Created on : 17 Jun 2025, 8:00:08 PM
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
         Integer numStudents=(Integer)session.getAttribute("countStudents");
        
        //if(numStudents==null){
           // numStudents=0;
        //}
        %>
        
        <h1>Hi <b><%=name%></b> . i'm <b><%=computerName%></b></h1>
        <h2>here is your summary</h2>
        
        <p>number of students counted : <%=numStudents%> </p>
        
        <p>
             please click <a href="index.html">here</a> to go back to main page<br>
             
        </p>
    </body>
</html>
