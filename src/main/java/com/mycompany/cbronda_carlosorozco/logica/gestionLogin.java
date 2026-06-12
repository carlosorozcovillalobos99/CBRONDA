package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.JugadorJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.UsuarioJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionLogin extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");

        UsuarioJpaController ctrUsuario = new UsuarioJpaController(emf);

        String email = request.getParameter("email");
        String contra = request.getParameter("contra");
        Usuario usu = ctrUsuario.findByEmailYPass(email, contra);

        if (usu != null) {
            miSesion.setAttribute("usuario", usu);
            JugadorJpaController ctrJugador = new JugadorJpaController(emf);
            Jugador jugador = ctrJugador.findByIdUsuario(usu.getIdUsuario());
            if (jugador != null) {
                miSesion.setAttribute("jugador", jugador);
            }
            if (usu.getAdmin()) {
                response.sendRedirect("panelAdmin.jsp");
            } else {
                String paginaOrigen = (String) miSesion.getAttribute("paginaOrigen");
                if (paginaOrigen != null) {
                    miSesion.removeAttribute("paginaOrigen");
                    response.sendRedirect(paginaOrigen);
                } else {
                    response.sendRedirect("inicio.jsp");
                }
            }
        } else {
            miSesion.setAttribute("usuario", null);
            response.sendRedirect("login.jsp?error=1");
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
