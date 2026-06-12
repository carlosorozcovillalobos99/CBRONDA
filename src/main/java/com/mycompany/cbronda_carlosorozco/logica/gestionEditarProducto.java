package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import java.io.IOException;
import java.math.BigDecimal;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionEditarProducto extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");

        try {
            int idProducto = Integer.parseInt(request.getParameter("idProducto"));
            BigDecimal precio = new BigDecimal(request.getParameter("precio").replace(",", "."));
            int stock = Integer.parseInt(request.getParameter("stock"));

            EntityManager em = emf.createEntityManager();
            try {
                em.getTransaction().begin();
                int updated = em.createQuery(
                        "UPDATE Producto p SET p.precio = :precio, p.stock = :stock WHERE p.idProducto = :id")
                        .setParameter("precio", precio)
                        .setParameter("stock", stock)
                        .setParameter("id", idProducto)
                        .executeUpdate();
                em.getTransaction().commit();

                if (updated == 0) {
                    miSesion.setAttribute("mensajeAdmin", "error");
                } else {
                    miSesion.setAttribute("mensajeAdmin", "productoEditado");
                }
            } finally {
                em.close();
            }

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeAdmin", "error");
        }

        response.sendRedirect("tienda.jsp");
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
