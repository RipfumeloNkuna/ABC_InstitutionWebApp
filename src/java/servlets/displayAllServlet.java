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
import java.util.List;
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
public class displayAllServlet extends HttpServlet {

  @EJB 
 private ManagementSystemFacadeLocal jb;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
      
      HttpSession session =request.getSession(true);
      List<ManagementSystem> list=jb.findAll();
      
      session.setAttribute("list", list); 
      
      RequestDispatcher disp= request.getRequestDispatcher("displayAllOutcome.jsp");
      disp.forward(request, response);  
    }



}
