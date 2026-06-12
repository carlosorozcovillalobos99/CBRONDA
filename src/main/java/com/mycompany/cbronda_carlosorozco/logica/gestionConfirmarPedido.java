package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.CarritoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.PedidoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.PedidoProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.ProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Carrito;
import com.mycompany.cbronda_carlosorozco.DTO.Pedido;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProductoPK;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionConfirmarPedido extends HttpServlet {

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
        PedidoJpaController ctrPedido = new PedidoJpaController(emf);
        PedidoProductoJpaController ctrPedidoProducto = new PedidoProductoJpaController(emf);
        ProductoJpaController ctrProducto = new ProductoJpaController(emf);

        List<Carrito> listaCarrito = ctrCarrito.findByUsuario(usu.getIdUsuario());

        if (listaCarrito == null || listaCarrito.isEmpty()) {
            response.sendRedirect("carrito.jsp");
            return;
        }

        // Verificar stock antes de crear el pedido
        for (Carrito item : listaCarrito) {
            Producto productoActual = ctrProducto.findProducto(item.getIdProducto().getIdProducto());
            if (productoActual == null || productoActual.getStock() < item.getCantidad()) {
                miSesion.setAttribute("mensajePedido", "stockInsuficiente");
                response.sendRedirect("carrito.jsp");
                return;
            }
        }

        try {
            // Calcular total
            BigDecimal total = new BigDecimal("0.00");
            for (Carrito item : listaCarrito) {
                total = total.add(item.getIdProducto().getPrecio()
                        .multiply(new BigDecimal(item.getCantidad())));
            }

            // Crear pedido
            Pedido pedido = new Pedido(usu, new Date(), total);
            ctrPedido.create(pedido);

            // Crear lineas de pedido y restar stock
            for (Carrito item : listaCarrito) {
                Producto producto = ctrProducto.findProducto(
                        item.getIdProducto().getIdProducto());

                PedidoProductoPK pk = new PedidoProductoPK(producto.getIdProducto(), pedido.getIdPedido());
                PedidoProducto pp = new PedidoProducto(pk);
                pp.setPedido(pedido);
                pp.setProducto(producto);
                pp.setCantidad(item.getCantidad());
                pp.setPrecioUnitario(producto.getPrecio());
                ctrPedidoProducto.create(pp);

                // Restar stock
                producto.setStock(producto.getStock() - item.getCantidad());
                ctrProducto.edit(producto);
            }

            // Vaciar carrito
            ctrCarrito.deleteByUsuario(usu.getIdUsuario());

            // Limpiar sesion
            miSesion.setAttribute("listaCarrito", null);
            miSesion.setAttribute("totalCarrito", 0);

            miSesion.setAttribute("mensajePedido", "ok");

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajePedido", "error");
        }

        response.sendRedirect("pedidos.jsp");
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
