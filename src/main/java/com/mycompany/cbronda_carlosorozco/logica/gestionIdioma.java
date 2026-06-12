package com.mycompany.cbronda_carlosorozco.logica;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionIdioma extends HttpServlet {

    private static final List<String> IDIOMAS_PERMITIDOS = Arrays.asList("es", "en", "fr", "pl");

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String lang = request.getParameter("lang");
        if (lang != null && IDIOMAS_PERMITIDOS.contains(lang)) {
            HttpSession sesion = request.getSession();
            sesion.setAttribute("idioma", lang);
        }
        String origen = request.getParameter("origen");
        response.sendRedirect(origen != null ? origen : "login.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Cambia el idioma de la sesión";
    }
}
