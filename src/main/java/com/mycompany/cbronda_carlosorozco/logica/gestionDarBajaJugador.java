package com.mycompany.cbronda_carlosorozco.logica;

import java.io.IOException;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionDarBajaJugador extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();

        try {
            int idJugador = Integer.parseInt(request.getParameter("idJugador"));
            EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
            EntityManager em = emf.createEntityManager();
            try {
                em.getTransaction().begin();
                em.createNamedQuery("Asistencia.deleteByJugador")
                        .setParameter("idJugador", idJugador)
                        .executeUpdate();
                em.createNamedQuery("Jugador.deleteById")
                        .setParameter("idJugador", idJugador)
                        .executeUpdate();
                em.getTransaction().commit();
                miSesion.setAttribute("mensajeAdmin", "jugadorBaja");
            } finally {
                em.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeAdmin", "error");
        }

        response.sendRedirect("panelAdmin.jsp");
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
        return "Short description";
    }
}
