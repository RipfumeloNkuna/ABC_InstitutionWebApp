<%-- 
    Document   : displayAllOutcome
    Created on : 16 Jun 2025, 9:41:24 PM
    Author     : ripfu
--%>

<%@page import="java.util.Date"%>
<%@page import="ABC_entities.ManagementSystem"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
        
 List<ManagementSystem> list =(List<ManagementSystem>)session.getAttribute("list");
        %>
        <h1>here is all the students</h1>
        
        <table border="1">
            <tr>
            <th>name</th>
            <th>surname</th>
            <th>student number</th>
            <th>birth date</th>
            <th>qualification</th>
            </tr>
            
        <%
            
            for(int i=0;i<list.size();i++)
            {
             ManagementSystem li=list.get(i);
             String name=li.getName();
             String surname=li.getSurname();
             String qualification=li.getQualification();
             Long Student_number=li.getId();
             Date date=li.getBirthDate();
        %>
        
        <tr>
            <td><%=name%> </td>
            <td><%=surname%> </td>
            <td><%=Student_number%> </td>
            <td><%=date%> </td>
            <td><%=qualification%> </td>
        </tr>
        
         <%
         }
         %>
        </table>
        
         <p>
            please click <a href="index.html">here</a> to go back to main page
        </p>
    </body>
</html>
