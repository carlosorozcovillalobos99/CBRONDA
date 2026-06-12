package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.ProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig
public class gestionCrearProducto extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");

        try {
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            BigDecimal precio = new BigDecimal(request.getParameter("precio").replace(",", "."));
            int stock = Integer.parseInt(request.getParameter("stock"));
            Part imagenPart = request.getPart("imagen");

            String nombreFichero = null;
            if (imagenPart != null && imagenPart.getSize() > 0) {
                String submitted = imagenPart.getSubmittedFileName();
                if (submitted != null && !submitted.isEmpty()) {
                    nombreFichero = submitted;
                }
            }

            Producto nuevo = new Producto();
            nuevo.setNombre(nombre);
            nuevo.setDescripcion(descripcion);
            nuevo.setPrecio(precio);
            nuevo.setStock(stock);
            nuevo.setImagen(nombreFichero);

            ProductoJpaController ctrProducto = new ProductoJpaController(emf);
            ctrProducto.create(nuevo);

            miSesion.setAttribute("mensajeAdmin", "productoEditado");

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("errorProducto", "Error al crear el producto. Revisa los datos.");
            response.sendRedirect("crearProducto.jsp");
            return;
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
