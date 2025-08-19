/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */


package servlets;

import ABC_entities.ManagementSystem;
import ABC_entities.bl.ManagementSystemFacadeLocal;
import java.util.logging.Logger;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


 
public class AddServlet extends HttpServlet {


 @EJB 
 private ManagementSystemFacadeLocal jb;



    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try{
        HttpSession session =request.getSession(true);
        String name=request.getParameter("name");
        Long student_Number=Long.parseLong(request.getParameter("id"));
        String qualififcation=request.getParameter("qualification");
        String surname=request.getParameter("surname");
        
        String date=request.getParameter("birthdate");
        SimpleDateFormat dt=new SimpleDateFormat("yyyy-mm-dd");
        Date dob=dt.parse(date);
        
        updateSession(session);
        
        
       
       ManagementSystem manage=createStudent(student_Number,name,surname,dob,qualififcation);
        jb.create(manage);
        
        session.setAttribute("name", name);
        
         
        
       RequestDispatcher disp= request.getRequestDispatcher("addOutcome.jsp");
       disp.forward(request, response);
       
    }catch(ParseException ex)
    {
      Logger.getLogger(AddServlet.class.getName()).log(Level.SEVERE,null,ex);
    }
  
    }

 
    public ManagementSystem createStudent(Long student_number,String name,String surname,Date dob,String qualification){
      
        ManagementSystem mt=new ManagementSystem();
        mt.setBirthDate(dob);
        mt.setId(student_number);
        mt.setName(name);
        mt.setSurname(surname);
        mt.setQualification(qualification);
        
        
        return mt;
    }
    

    public void updateSession(HttpSession session) {
    // Get the current count from session
    
    Integer countStudents = (Integer) session.getAttribute("countStudents");

    if (countStudents == null) {
        countStudents = 1; // First student being added
    } else {
        countStudents++; // Increment for each new student
    }

    // Store the updated count back in the session
    session.setAttribute("countStudents", countStudents);
    
}
    


    


}




