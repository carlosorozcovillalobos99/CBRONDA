package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.InscripcionJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.JugadorJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.UsuarioJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Inscripcion;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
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
public class gestionInscripcion extends HttpServlet {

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
        InscripcionJpaController ctrInscripcion = new InscripcionJpaController(emf);
        JugadorJpaController ctrJugador = new JugadorJpaController(emf);
        UsuarioJpaController ctrUsuario = new UsuarioJpaController(emf);

        if (ctrJugador.findByIdUsuario(usu.getIdUsuario()) != null) {
            response.sendRedirect("inicio.jsp");
            return;
        }

        Usuario usuBD = ctrUsuario.findUsuario(usu.getIdUsuario());

        try {
            Part filePart = request.getPart("foto");
            String nombreFoto = String.valueOf(usu.getIdUsuario());

            String fechaNacimientoStr = request.getParameter("fechaNacimiento");
            Date fechaNacimiento = new SimpleDateFormat("yyyy-MM-dd").parse(fechaNacimientoStr);

            Inscripcion inscripcion = new Inscripcion();
            inscripcion.setIdUsuario(usuBD);
            inscripcion.setFoto(nombreFoto);
            inscripcion.setFechaNacimiento(fechaNacimiento);

            ctrInscripcion.create(inscripcion);

            String rutaCarpeta = getServletContext().getRealPath("") + File.separator + "Imagenes" + File.separator + "jugadores";
            new File(rutaCarpeta).mkdirs();
            filePart.write(rutaCarpeta + File.separator + nombreFoto + ".png");

            miSesion.setAttribute("mensajeInscripcion", "ok");

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeInscripcion", "yaInscrito");
        }

        response.sendRedirect("inscripcion.jsp");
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
