/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package servlets;

import ABC_entities.ManagementSystem;
import ABC_entities.bl.ManagementSystemFacadeLocal;
import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ripfu
 */
public class RemoveServlet extends HttpServlet {

  @EJB 
 private ManagementSystemFacadeLocal jb;


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session =request.getSession(true);
        Long student_Number=Long.parseLong(request.getParameter("id"));
         ManagementSystem mp= updateCreation(student_Number);
        jb.remove(mp);
       
         session.setAttribute("student_Number", student_Number); 
      
       RequestDispatcher disp= request.getRequestDispatcher("removeOutcome.jsp");
       disp.forward(request, response);
    }
    
    public ManagementSystem updateCreation(Long student_Number){
        
        ManagementSystem  mt=new ManagementSystem();
        mt.setId(student_Number);
        
        return mt;
    }



}
