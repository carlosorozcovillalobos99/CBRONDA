package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import java.io.IOException;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionEliminarProducto extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");

        try {
            int idProducto = Integer.parseInt(request.getParameter("idProducto"));

            EntityManager em = emf.createEntityManager();
            try {
                Producto producto = em.find(Producto.class, idProducto);

                if (producto == null) {
                    miSesion.setAttribute("mensajeAdmin", "error");
                    response.sendRedirect("tienda.jsp");
                    return;
                }

                // Block deletion if there are orders referencing this product
                if (!producto.getPedidoProductoList().isEmpty()) {
                    miSesion.setAttribute("mensajeAdmin", "productoConPedidos");
                    response.sendRedirect("tienda.jsp");
                    return;
                }

                em.getTransaction().begin();
                em.remove(producto);
                em.getTransaction().commit();

                miSesion.setAttribute("mensajeAdmin", "productoEliminado");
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
