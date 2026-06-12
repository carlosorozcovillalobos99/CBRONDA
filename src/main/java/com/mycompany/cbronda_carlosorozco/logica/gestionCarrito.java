package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.CarritoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.ProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Carrito;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionCarrito extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        if (usu == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        CarritoJpaController ctrCarrito = new CarritoJpaController(emf);
        ProductoJpaController ctrProducto = new ProductoJpaController(emf);

        String idProductoS = request.getParameter("idProducto");
        String cantidadS = request.getParameter("cantidad");

        int idProducto = Integer.parseInt(idProductoS);
        int cantidad = Integer.parseInt(cantidadS);

        Producto producto = ctrProducto.findProducto(idProducto);

        if (producto == null) {
            miSesion.setAttribute("mensajeCarrito", "error");
            response.sendRedirect("tienda.jsp");
            return;
        }

        Carrito carritoExistente = ctrCarrito.findByUsuarioYProducto(usu.getIdUsuario(), idProducto);

        try {
            if (carritoExistente != null) {
                carritoExistente.setCantidad(carritoExistente.getCantidad() + cantidad);
                ctrCarrito.edit(carritoExistente);
            } else {
                Carrito nuevoCarrito = new Carrito(usu, producto, cantidad);
                ctrCarrito.create(nuevoCarrito);
            }
            miSesion.setAttribute("mensajeCarrito", "ok");
        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeCarrito", "error");
        }
        response.sendRedirect("tienda.jsp");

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
