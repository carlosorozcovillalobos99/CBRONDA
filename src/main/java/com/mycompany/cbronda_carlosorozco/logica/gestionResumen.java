package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.ResumenpartidoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido;
import java.io.IOException;
import java.io.PrintWriter;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class gestionResumen extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        ResumenpartidoJpaController ctrResumen = new ResumenpartidoJpaController(emf);

        String id = request.getParameter("id");

        if (id != null) {
            Integer idPartido = Integer.parseInt(id);
            Resumenpartido mostrarResumen = ctrResumen.findByIdPartido(idPartido);

            if (mostrarResumen != null) {
                String resumen = mostrarResumen.getResumen() != null ? mostrarResumen.getResumen().replace("\"", "\\\"") : "";
                String foto = mostrarResumen.getFotos() != null ? mostrarResumen.getFotos() : "";
                out.print("{\"resumen\":\"" + resumen + "\",\"foto\":\"" + foto + "\"}");
            } else {
                out.print("{\"resumen\":null,\"foto\":null}");
            }
        } else {
            out.print("{\"resumen\":null,\"foto\":null}");
        }

        out.flush();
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
