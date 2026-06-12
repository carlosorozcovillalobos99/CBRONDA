package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.AsistenciaJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.EventoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Asistencia;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionEvento extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession miSesion = request.getSession();
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        EventoJpaController ctrEvento = new EventoJpaController(emf);

        String tipo = request.getParameter("tipo");
        if (tipo == null) tipo = "Todos";

        Jugador jugador = (Jugador) miSesion.getAttribute("jugador");
        Usuario usuario = (Usuario) miSesion.getAttribute("usuario");
        String categoria;
        if (jugador != null && (usuario == null || !usuario.getAdmin())) {
            categoria = jugador.getCategoria();
        } else {
            categoria = request.getParameter("categoria");
            if (categoria == null) categoria = "Todas";
        }

        miSesion.setAttribute("filtroTipo", tipo);
        miSesion.setAttribute("filtroCategoria", categoria);

        boolean todosTipo = tipo.equals("Todos");
        boolean todasCat  = categoria.equals("Todas");

        if (todosTipo && todasCat) {
            miSesion.setAttribute("listaEventosProximos", ctrEvento.findProximos());
            miSesion.setAttribute("listaEventosPasados", ctrEvento.findPasados());
        } else if (!todosTipo && todasCat) {
            miSesion.setAttribute("listaEventosProximos", ctrEvento.findProximosByTipo(tipo));
            miSesion.setAttribute("listaEventosPasados", ctrEvento.findPasadosByTipo(tipo));
        } else if (todosTipo && !todasCat) {
            miSesion.setAttribute("listaEventosProximos", ctrEvento.findProximosByCategoria(categoria));
            miSesion.setAttribute("listaEventosPasados", ctrEvento.findPasadosByCategoria(categoria));
        } else {
            miSesion.setAttribute("listaEventosProximos", ctrEvento.findProximosByTipoYCategoria(tipo, categoria));
            miSesion.setAttribute("listaEventosPasados", ctrEvento.findPasadosByTipoYCategoria(tipo, categoria));
        }

        if (jugador != null) {
            AsistenciaJpaController ctrAsistencia = new AsistenciaJpaController(emf);
            List<Asistencia> asistencias = ctrAsistencia.findByIdJugador(jugador.getIdJugador());
            Map<Integer, String> votosJugador = new HashMap<>();
            for (Asistencia a : asistencias) {
                votosJugador.put(a.getAsistenciaPK().getIdEvento(), a.getEstado());
            }
            miSesion.setAttribute("votosJugador", votosJugador);
        }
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
