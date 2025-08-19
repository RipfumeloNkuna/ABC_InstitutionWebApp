<%-- 
    Document   : SearchOutcome
    Created on : 16 Jun 2025, 9:53:40 PM
    Author     : ripfu
--%>

<%@page import="java.util.Date"%>
<%@page import="ABC_entities.ManagementSystem"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        <%
          ManagementSystem li=(ManagementSystem)session.getAttribute("manage");
             String name=li.getName();
             String surname=li.getSurname();
             String qualification=li.getQualification();
             Long Student_number=li.getId();
             Date date=li.getBirthDate();
         
        %>
        
        <h1>search outcome</h1>
        
         <table border="1">
            <tr>
            <th>name</th>
            <th>surname</th>
            <th>student number</th>
            <th>birth date</th>
            <th>qualification</th>
            </tr>
            
             <tr>
            <td><%=name%> </td>
            <td><%=surname%> </td>
            <td><%=Student_number%> </td>
            <td><%=date%> </td>
            <td><%=qualification%> </td>
            </tr>
        
         </table>
          
             <p>
            please click <a href="index.html">here</a> to go back to main page
        </p>
    </body>
</html>
