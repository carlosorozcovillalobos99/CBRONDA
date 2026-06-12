package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.AsistenciaJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.EventoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.JugadorJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Asistencia;
import com.mycompany.cbronda_carlosorozco.DTO.AsistenciaPK;
import com.mycompany.cbronda_carlosorozco.DTO.Evento;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import java.io.IOException;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionVotarEvento extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Jugador jugador = (Jugador) miSesion.getAttribute("jugador");

        if (jugador == null) {
            response.sendRedirect("eventos.jsp");
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        AsistenciaJpaController ctrAsistencia = new AsistenciaJpaController(emf);
        EventoJpaController ctrEvento = new EventoJpaController(emf);
        JugadorJpaController ctrJugador = new JugadorJpaController(emf);

        try {
            int idEvento = Integer.parseInt(request.getParameter("idEvento"));
            String voto = request.getParameter("voto");

            AsistenciaPK pk = new AsistenciaPK(jugador.getIdJugador(), idEvento);
            Asistencia existente = ctrAsistencia.findAsistencia(pk);

            if (existente != null) {
                existente.setEstado(voto);
                ctrAsistencia.edit(existente);
            } else {
                Asistencia nueva = new Asistencia();
                Evento evento = ctrEvento.findEvento(idEvento);
                Jugador jugadorBD = ctrJugador.findJugador(jugador.getIdJugador());
                nueva.setEvento(evento);
                nueva.setJugador(jugadorBD);
                nueva.setEstado(voto);
                ctrAsistencia.create(nueva);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("eventos.jsp");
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
