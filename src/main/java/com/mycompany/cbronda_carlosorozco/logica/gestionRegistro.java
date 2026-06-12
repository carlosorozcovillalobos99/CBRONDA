package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.UsuarioJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.util.Properties;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class gestionRegistro extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        HttpSession miSesion = request.getSession();

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
        UsuarioJpaController ctrUsuario = new UsuarioJpaController(emf);

        String nombre = request.getParameter("nombre");
        String apellido1 = request.getParameter("apellido1");
        String apellido2 = request.getParameter("apellido2");
        String email = request.getParameter("email");
        String contra = request.getParameter("contra");

        Usuario usuExistente = ctrUsuario.findByEmail(email);

        if (usuExistente != null) {
            miSesion.setAttribute("emailDuplicado", true);
        } else {
            miSesion.setAttribute("emailDuplicado", null);
            Usuario nuevoUsu = new Usuario(null, nombre, apellido1, apellido2, email, false, contra);
            try {
                ctrUsuario.create(nuevoUsu);
                enviarCorreoBienvenida(email, nombre);
            } catch (Exception e) {
                System.out.println("Error al crear usuario: " + e.getMessage());
            }
        }
    }

    private void enviarCorreoBienvenida(String emailDestino, String nombre) {
        final String host = "sandbox.smtp.mailtrap.io";
        final String puerto = "2525";
        final String usuarioSmtp = "f9a6a7c0624d66";
        final String passwordSmtp = "013c4208006d0e";

        Properties propiedades = new Properties();
        propiedades.put("mail.smtp.auth", "true");
        propiedades.put("mail.smtp.starttls.enable", "true");
        propiedades.put("mail.smtp.host", host);
        propiedades.put("mail.smtp.port", puerto);

        Session sesionCorreo = Session.getInstance(propiedades, new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(usuarioSmtp, passwordSmtp);
            }
        });

        try {
            Message mensaje = new MimeMessage(sesionCorreo);
            mensaje.setFrom(new InternetAddress("noreply@cbronda.es"));
            mensaje.setRecipients(Message.RecipientType.TO, InternetAddress.parse(emailDestino));
            mensaje.setSubject("Bienvenido a CBRONDA");
            mensaje.setContent(
                    "<div style='font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; width: 100%;'>"
                    + "  <div style='background-color: #152641; padding: 20px; text-align: center;'>"
                    + "    <img src='https://i.imgur.com/m91KKN3.png' style='width: 70px; max-width: 100%;' alt='CBRONDA'>"
                    + "    <h1 style='color: #F5620F; margin: 10px 0;'>CBRONDA</h1>"
                    + "  </div>"
                    + "  <div style='background-color: #1f3f6a; padding: 24px;'>"
                    + "    <h2 style='color: white; margin-bottom: 16px;'>¡Bienvenido, " + nombre + "!</h2>"
                    + "    <p style='color: #ccc; line-height: 1.6;'>Gracias por registrarte en CBRONDA. Ya puedes acceder a tu cuenta y disfrutar de todos los servicios del club.</p>"
                    + "    <div style='text-align: center; margin: 24px 0;'>"
                    + "      <a href='http://localhost:8081/CBRONDA_CarlosOrozco/login.jsp'"
                    + "         style='background-color: #F5620F; color: white; padding: 12px 28px; text-decoration: none; border-radius: 6px; display: inline-block;'>"
                    + "        Acceder a mi cuenta"
                    + "      </a>"
                    + "    </div>"
                    + "  </div>"
                    + "  <div style='background-color: #0e1e35; padding: 14px; text-align: center;'>"
                    + "    <p style='color: #6c757d; font-size: 12px; margin: 0;'>© CBRONDA · Avda. Málaga 32, 29400 Ronda</p>"
                    + "  </div>"
                    + "</div>",
                    "text/html; charset=utf-8"
            );
            Transport.send(mensaje);
        } catch (MessagingException e) {
            e.printStackTrace();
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
