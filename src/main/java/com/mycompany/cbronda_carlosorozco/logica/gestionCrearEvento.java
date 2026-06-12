package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.EventoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Evento;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionCrearEvento extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");

        EventoJpaController ctrEvento = new EventoJpaController(emf);

        String tipo = request.getParameter("tipo");
        String categoria = request.getParameter("categoria");
        String lugar = request.getParameter("lugar");
        try {
            SimpleDateFormat sdfFecha = new SimpleDateFormat("yyyy-MM-dd");
            Date fecha = sdfFecha.parse(request.getParameter("fecha"));

            if (fecha.before(new SimpleDateFormat("yyyy-MM-dd").parse(new SimpleDateFormat("yyyy-MM-dd").format(new Date())))) {
                miSesion.setAttribute("errorEvento", "No se puede crear un evento con una fecha pasada.");
                response.sendRedirect("crearEvento.jsp");
                return;
            }

            SimpleDateFormat sdfHora = new SimpleDateFormat("HH:mm");
            Date hora = sdfHora.parse(request.getParameter("hora"));

            Evento nuevoEvento = new Evento(null, tipo, fecha, hora, lugar, categoria);
            
            ctrEvento.create(nuevoEvento);

        } catch (Exception e) {
            e.printStackTrace();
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
