package com.courses.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

@WebServlet("/courses")
public class CoursesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Création d'un tableau de courses (String[])
        String[] coursesArray = {
            "Lait",
            "Œufs", 
            "Pain",
            "Beurre",
            "Fromage",
            "Fruits",
            "Légumes",
            "Café"
        };
        
        // Alternative : Liste (plus flexible)
        List<String> coursesList = Arrays.asList(
            "Lait",
            "Œufs", 
            "Pain", 
            "Beurre",
            "Fromage",
            "Fruits", 
            "Légumes",
            "Café"
        );
        
        // Ajouter les deux versions à la requête pour démonstration
        request.setAttribute("coursesArray", coursesArray);
        request.setAttribute("coursesList", coursesList);
        
        // Transférer à la JSP
        this.getServletContext()
            .getRequestDispatcher("/WEB-INF/courses.jsp")
            .forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}