package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.EventoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.JugadorJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Evento;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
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

public class gestionDetalleEvento extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        if (usu == null || !usu.getAdmin()) {
            response.sendRedirect("eventos.jsp");
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        EventoJpaController ctrEvento = new EventoJpaController(emf);
        JugadorJpaController ctrJugador = new JugadorJpaController(emf);

        try {
            int idEvento = Integer.parseInt(request.getParameter("idEvento"));
            Evento evento = ctrEvento.findEvento(idEvento);

            List<Jugador> presentes = ctrJugador.findByEventoYEstado(idEvento, "Presente");
            List<Jugador> ausentes = ctrJugador.findByEventoYEstado(idEvento, "Ausente");
            List<Jugador> pendientes = ctrJugador.findPendientesByEvento(idEvento, evento.getCategoria());

            int total = presentes.size() + ausentes.size() + pendientes.size();
            int pctPresentes = total > 0 ? (presentes.size() * 100) / total : 0;
            int pctAusentes = total > 0 ? (ausentes.size() * 100) / total : 0;
            int pctPendientes = total > 0 ? 100 - pctPresentes - pctAusentes : 0;

            miSesion.setAttribute("eventoDetalle", evento);
            miSesion.setAttribute("presentesDetalle", presentes);
            miSesion.setAttribute("ausentesDetalle", ausentes);
            miSesion.setAttribute("pendientesDetalle", pendientes);
            miSesion.setAttribute("totalAsistencia", total);
            miSesion.setAttribute("pctPresentes", pctPresentes);
            miSesion.setAttribute("pctAusentes", pctAusentes);
            miSesion.setAttribute("pctPendientes", pctPendientes);

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("detalleEvento.jsp");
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
