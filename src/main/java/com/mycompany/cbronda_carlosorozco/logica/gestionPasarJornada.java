package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.JornadaJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.PartidoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.ResumenpartidoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Jornada;
import com.mycompany.cbronda_carlosorozco.DTO.Partido;
import com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.File;
import java.io.IOException;
import java.util.List;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig
public class gestionPasarJornada extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");

        if (usu == null || !usu.getAdmin()) {
            response.sendRedirect("inicio.jsp");
            return;
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        JornadaJpaController ctrJornada = new JornadaJpaController(emf);
        PartidoJpaController ctrPartido = new PartidoJpaController(emf);
        ResumenpartidoJpaController ctrResumen = new ResumenpartidoJpaController(emf);

        try {
            Jornada jornadaActiva = ctrJornada.findJornadaActiva();
            if (jornadaActiva == null) {
                miSesion.setAttribute("mensajeAdmin", "error");
                response.sendRedirect("panelAdmin.jsp");
                return;
            }

            List<Partido> partidos = ctrPartido.findByJornada(jornadaActiva.getIdJornada());

            for (Partido partido : partidos) {
                String id = String.valueOf(partido.getIdPartido());
                String rl = request.getParameter("rl_" + id);
                String rv = request.getParameter("rv_" + id);
                String resumenTxt = request.getParameter("resumen_" + id);
                Part foto = request.getPart("foto_" + id);
                if (rl == null || rl.isEmpty() || rv == null || rv.isEmpty()
                        || resumenTxt == null || resumenTxt.isEmpty()
                        || foto == null || foto.getSize() == 0) {
                    miSesion.setAttribute("mensajeAdmin", "camposObligatorios");
                    response.sendRedirect("panelAdmin.jsp");
                    return;
                }
            }

            for (Partido partido : partidos) {
                String idPartido = String.valueOf(partido.getIdPartido());

                String resultadoLocalStr = request.getParameter("rl_" + idPartido);
                String resultadoVisitanteStr = request.getParameter("rv_" + idPartido);
                String textoResumen = request.getParameter("resumen_" + idPartido);

                if (resultadoLocalStr != null && !resultadoLocalStr.isEmpty()
                        && resultadoVisitanteStr != null && !resultadoVisitanteStr.isEmpty()) {
                    int resultadoLocal = Integer.parseInt(resultadoLocalStr);
                    int resultadoVisitante = Integer.parseInt(resultadoVisitanteStr);
                    ctrPartido.actualizarResultado(partido.getIdPartido(), resultadoLocal, resultadoVisitante);
                }

                Part fotoPartido = request.getPart("foto_" + idPartido);
                String nombreFoto = null;
                if (fotoPartido != null && fotoPartido.getSize() > 0) {
                    String ext = ".jpg";
                    String submitted = fotoPartido.getSubmittedFileName();
                    if (submitted != null && submitted.contains(".")) {
                        ext = submitted.substring(submitted.lastIndexOf("."));
                    }
                    nombreFoto = "partido_" + idPartido + ext;
                    String rutaCarpeta = getServletContext().getRealPath("/") + "Imagenes" + File.separator + "resumenes";
                    new File(rutaCarpeta).mkdirs();
                    java.io.File destino = new java.io.File(rutaCarpeta, nombreFoto);
                    try (java.io.InputStream is = fotoPartido.getInputStream();
                         java.io.FileOutputStream fos = new java.io.FileOutputStream(destino)) {
                        byte[] buf = new byte[4096];
                        int n;
                        while ((n = is.read(buf)) != -1) {
                            fos.write(buf, 0, n);
                        }
                    }
                }

                if (textoResumen != null && !textoResumen.isEmpty()) {
                    Resumenpartido resumen = new Resumenpartido();
                    resumen.setResumen(textoResumen);
                    resumen.setFotos(nombreFoto);
                    Partido partidoCompleto = ctrPartido.findPartido(partido.getIdPartido());
                    resumen.setIdPartido(partidoCompleto);
                    ctrResumen.create(resumen);
                }
            }

            // Buscar siguiente jornada
            List<Jornada> todasJornadas = ctrJornada.findJornadaEntities();
            Jornada jornadaSiguiente = null;
            for (Jornada jornada : todasJornadas) {
                if (jornada.getNumeroJornada() == jornadaActiva.getNumeroJornada() + 1) {
                    jornadaSiguiente = jornada;
                    break;
                }
            }

            if (jornadaSiguiente != null) {
                ctrJornada.cambiarActiva(jornadaActiva.getIdJornada(), jornadaSiguiente.getIdJornada());
                miSesion.setAttribute("mensajeAdmin", "jornadaPasada");
            } else {
                miSesion.setAttribute("mensajeAdmin", "ultimaJornada");
            }

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajeAdmin", "error");
        }

        response.sendRedirect("panelAdmin.jsp");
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
