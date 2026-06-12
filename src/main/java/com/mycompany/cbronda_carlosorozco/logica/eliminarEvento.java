package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.EventoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class eliminarEvento extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        try {
            int idEvento = Integer.parseInt(request.getParameter("idEvento"));
            EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
            EventoJpaController ctrEvento = new EventoJpaController(emf);
            ctrEvento.destroy(idEvento);
            miSesion.setAttribute("mensajeEvento", "eliminado");
        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeEvento", "error");
        }

        response.sendRedirect("eventos.jsp");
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
