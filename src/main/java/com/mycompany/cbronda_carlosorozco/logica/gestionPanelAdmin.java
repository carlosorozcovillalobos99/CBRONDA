package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.InscripcionJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.JornadaJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.JugadorJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.PartidoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.ProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Inscripcion;
import com.mycompany.cbronda_carlosorozco.DTO.Jornada;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import com.mycompany.cbronda_carlosorozco.DTO.Partido;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.util.List;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionPanelAdmin extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        if (usu == null || !usu.getAdmin()) {
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        JugadorJpaController ctrJugador = new JugadorJpaController(emf);
        InscripcionJpaController ctrInscripcion = new InscripcionJpaController(emf);
        JornadaJpaController ctrJornada = new JornadaJpaController(emf);
        PartidoJpaController ctrPartido = new PartidoJpaController(emf);
        ProductoJpaController ctrProducto = new ProductoJpaController(emf);

        String categoriaJugador = request.getParameter("categoriaJugador");
        if (categoriaJugador == null) {
            categoriaJugador = "Todos";
        }
        miSesion.setAttribute("filtroCategoriaJugador", categoriaJugador);

        List<Jugador> listaJugadores;
        if (categoriaJugador.equals("Todos")) {
            listaJugadores = ctrJugador.findJugadorEntities();
        } else {
            listaJugadores = ctrJugador.findByCategoria(categoriaJugador);
        }
        miSesion.setAttribute("listaJugadores", listaJugadores);

        List<Inscripcion> listaInscripciones = ctrInscripcion.findInscripcionEntities();
        miSesion.setAttribute("listaInscripciones", listaInscripciones);

        Jornada jornadaActiva = ctrJornada.findJornadaActiva();
        miSesion.setAttribute("jornadaActiva", jornadaActiva);

        if (jornadaActiva != null) {
            List<Partido> partidosJornada = ctrPartido.findByJornada(jornadaActiva.getIdJornada());
            miSesion.setAttribute("partidosJornada", partidosJornada);
        }

        List<Producto> listaProductos = ctrProducto.findProductoEntities();
        miSesion.setAttribute("listaProductos", listaProductos);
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
