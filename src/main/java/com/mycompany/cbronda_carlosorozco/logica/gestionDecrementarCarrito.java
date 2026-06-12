package com.mycompany.cbronda_carlosorozco.logica;

import java.io.IOException;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class gestionDecrementarCarrito extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        EntityManager em = emf.createEntityManager();
        try {
            int idCarrito = Integer.parseInt(request.getParameter("idCarrito"));
            em.getTransaction().begin();
            int updated = em.createQuery("UPDATE Carrito c SET c.cantidad = c.cantidad - 1 WHERE c.idCarrito = :id AND c.cantidad > 1")
                    .setParameter("id", idCarrito)
                    .executeUpdate();
            if (updated == 0) {
                em.createQuery("DELETE FROM Carrito c WHERE c.idCarrito = :id")
                        .setParameter("id", idCarrito)
                        .executeUpdate();
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            em.close();
        }

        response.sendRedirect("carrito.jsp");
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
