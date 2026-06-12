package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.PartidoJpaController;
import java.io.IOException;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionPartido extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");

        PartidoJpaController ctrPartido = new PartidoJpaController(emf);

        String categoria = request.getParameter("categoria");

        if (categoria == null) {
            categoria = "Todos";
        }

        miSesion.setAttribute("filtroCategoria", categoria);

        if (categoria.equals("Todos")) {
            miSesion.setAttribute("partidosSenior", ctrPartido.findPasadosByCategoria("Senior"));
            miSesion.setAttribute("partidosJunior", ctrPartido.findPasadosByCategoria("Junior"));
            miSesion.setAttribute("partidosCadete", ctrPartido.findPasadosByCategoria("Cadete"));
            miSesion.setAttribute("partidosInfantil", ctrPartido.findPasadosByCategoria("Infantil"));
            miSesion.setAttribute("proximosSenior", ctrPartido.findProximosByCategoria("Senior"));
            miSesion.setAttribute("proximosJunior", ctrPartido.findProximosByCategoria("Junior"));
            miSesion.setAttribute("proximosCadete", ctrPartido.findProximosByCategoria("Cadete"));
            miSesion.setAttribute("proximosInfantil", ctrPartido.findProximosByCategoria("Infantil"));
        } else {
            miSesion.setAttribute("partidosSenior", categoria.equals("Senior") ? ctrPartido.findPasadosByCategoria("Senior") : null);
            miSesion.setAttribute("partidosJunior", categoria.equals("Junior") ? ctrPartido.findPasadosByCategoria("Junior") : null);
            miSesion.setAttribute("partidosCadete", categoria.equals("Cadete") ? ctrPartido.findPasadosByCategoria("Cadete") : null);
            miSesion.setAttribute("partidosInfantil", categoria.equals("Infantil") ? ctrPartido.findPasadosByCategoria("Infantil") : null);
            miSesion.setAttribute("proximosSenior", categoria.equals("Senior") ? ctrPartido.findProximosByCategoria("Senior") : null);
            miSesion.setAttribute("proximosJunior", categoria.equals("Junior") ? ctrPartido.findProximosByCategoria("Junior") : null);
            miSesion.setAttribute("proximosCadete", categoria.equals("Cadete") ? ctrPartido.findProximosByCategoria("Cadete") : null);
            miSesion.setAttribute("proximosInfantil", categoria.equals("Infantil") ? ctrPartido.findProximosByCategoria("Infantil") : null);
        }

    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
