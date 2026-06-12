package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.InscripcionJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.JugadorJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Inscripcion;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.time.LocalDate;
import java.time.Period;
import java.time.ZoneId;
import java.util.Date;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionAceptarInscripcion extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        if (usu == null || !usu.getAdmin()) {
            response.sendRedirect("inicio.jsp");
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        InscripcionJpaController ctrInscripcion = new InscripcionJpaController(emf);
        JugadorJpaController ctrJugador = new JugadorJpaController(emf);

        try {
            int idInscripcion = Integer.parseInt(request.getParameter("idInscripcion"));
            Inscripcion inscripcion = ctrInscripcion.findInscripcion(idInscripcion);

            Jugador jugador = new Jugador();
            jugador.setIdUsuario(inscripcion.getIdUsuario());
            jugador.setFoto(inscripcion.getFoto());
            jugador.setFechaNacimiento(inscripcion.getFechaNacimiento());
            jugador.setCategoria(calcularCategoria(inscripcion.getFechaNacimiento()));

            ctrJugador.create(jugador);
            ctrInscripcion.destroy(idInscripcion);

            miSesion.setAttribute("mensajeAdmin", "inscripcionAceptada");
        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeAdmin", "error");
        }

        response.sendRedirect("panelAdmin.jsp");
    }

    private String calcularCategoria(Date fechaNacimiento) {
        LocalDate nacimiento = fechaNacimiento.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        int edad = Period.between(nacimiento, LocalDate.now()).getYears();
        if (edad <= 12) return "Infantil";
        if (edad <= 14) return "Cadete";
        if (edad <= 17) return "Junior";
        return "Senior";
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
