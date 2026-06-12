package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.PartidoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.ResumenpartidoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Partido;
import com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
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
public class editarPartido extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        PartidoJpaController ctrPartido = new PartidoJpaController(emf);
        ResumenpartidoJpaController ctrResumen = new ResumenpartidoJpaController(emf);

        try {
            if ("GET".equals(request.getMethod())) {
                int idPartido = Integer.parseInt(request.getParameter("idPartido"));
                Partido partido = ctrPartido.findPartido(idPartido);
                miSesion.setAttribute("partidoEditar", partido);
                if (partido.getResultadoLocal() != null) {
                    miSesion.setAttribute("resumenEditar", ctrResumen.findByIdPartido(idPartido));
                } else {
                    miSesion.removeAttribute("resumenEditar");
                }
                response.sendRedirect("editarPartido.jsp");
            } else {
                Part foto = null;
                String ct = request.getContentType();
                if (ct != null && ct.startsWith("multipart/")) {
                    for (Part part : request.getParts()) {
                        if ("foto".equals(part.getName())) {
                            foto = part;
                        }
                    }
                }
                int idPartido = Integer.parseInt(request.getParameter("idPartido"));
                Partido partido = ctrPartido.findPartido(idPartido);

                if (partido.getResultadoLocal() == null) {
                    String fechaStr = request.getParameter("fecha");
                    String horaStr = request.getParameter("hora");
                    String lugar = request.getParameter("lugar");
                    if (fechaStr != null && !fechaStr.isEmpty()) {
                        java.util.Date fechaNueva = new SimpleDateFormat("yyyy-MM-dd").parse(fechaStr);
                        java.util.Date hoy = new SimpleDateFormat("yyyy-MM-dd").parse(new SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()));
                        if (fechaNueva.before(hoy)) {
                            response.sendRedirect("editarPartido?idPartido=" + idPartido);
                            return;
                        }
                        partido.setFecha(fechaNueva);
                    }
                    if (horaStr != null && !horaStr.isEmpty()) {
                        partido.setHora(new SimpleDateFormat("HH:mm").parse(horaStr));
                    }
                    if (lugar != null) {
                        partido.setLugar(lugar.trim());
                    }
                    ctrPartido.edit(partido);
                } else {
                    String rlStr = request.getParameter("resultadoLocal");
                    String rvStr = request.getParameter("resultadoVisitante");
                    if (rlStr != null && !rlStr.isEmpty() && rvStr != null && !rvStr.isEmpty()) {
                        ctrPartido.editarResultado(idPartido, Integer.parseInt(rlStr), Integer.parseInt(rvStr));
                    }

                    String resumenTxt = request.getParameter("resumen");
                    String nombreFoto = null;

                    if (foto != null && foto.getSize() > 0) {
                        String submitted = foto.getSubmittedFileName();
                        if (submitted != null && !submitted.isEmpty()) {
                            nombreFoto = submitted;
                        }
                    }

                    Resumenpartido resumen = ctrResumen.findByIdPartido(idPartido);
                    if (resumen != null) {
                        if (resumenTxt != null) {
                            resumen.setResumen(resumenTxt);
                        }
                        if (nombreFoto != null) {
                            resumen.setFotos(nombreFoto);
                        }
                        ctrResumen.edit(resumen);
                    } else if (resumenTxt != null && !resumenTxt.isEmpty()) {
                        resumen = new Resumenpartido();
                        resumen.setResumen(resumenTxt);
                        resumen.setFotos(nombreFoto);
                        resumen.setIdPartido(ctrPartido.findPartido(idPartido));
                        ctrResumen.create(resumen);
                    }
                }

                response.sendRedirect("partidos.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("partidos.jsp");
        }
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
