package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.InscripcionJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionRechazarInscripcion extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        if (usu == null || !usu.getAdmin()) {
            response.sendRedirect("inicio.jsp");
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        InscripcionJpaController ctrInscripcion = new InscripcionJpaController(emf);

        try {
            int idInscripcion = Integer.parseInt(request.getParameter("idInscripcion"));
            ctrInscripcion.destroy(idInscripcion);
            miSesion.setAttribute("mensajeAdmin", "inscripcionRechazada");
        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeAdmin", "error");
        }

        response.sendRedirect("panelAdmin.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
