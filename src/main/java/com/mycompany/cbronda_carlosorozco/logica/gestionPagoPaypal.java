package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DTO.Carrito;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;
import org.json.JSONArray;
import org.json.JSONObject;
import java.util.Base64;

public class gestionPagoPaypal extends HttpServlet {

    private static final String CLIENT_ID = "AYhKJpa4bFviyUgQgvi9haBpBrdgpaeCaPFWG1dR1L4kOCHO8QXWxvfdPPQt_DZ0oGi44U6N2CsDTnmT";
    private static final String SECRET = "EF7j5xKik2pxnm3qAu6G54OhKVp0g5x4NEOkLkJ3W6EhEqiOj78WcyNQMkZLvp0V0edCfcxBsCwDLkvx";
    private static final String BASE_URL = "https://api-m.sandbox.paypal.com";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");
        List<Carrito> listaCarrito = (List<Carrito>) miSesion.getAttribute("listaCarrito");

        if (usu == null || listaCarrito == null || listaCarrito.isEmpty()) {
            response.sendRedirect("carrito.jsp");
            return;
        }

        try {
            // 1. Obtener token de acceso
            String accessToken = obtenerToken();

            // 2. Calcular total
            double total = 0;
            for (Carrito item : listaCarrito) {
                total += item.getIdProducto().getPrecio().doubleValue() * item.getCantidad();
            }
            String totalStr = String.format(java.util.Locale.US, "%.2f", total);

            // 3. Crear orden en PayPal
            CloseableHttpClient httpClient = HttpClients.createDefault();
            HttpPost post = new HttpPost(BASE_URL + "/v2/checkout/orders");
            post.setHeader("Content-Type", "application/json");
            post.setHeader("Authorization", "Bearer " + accessToken);

            JSONObject body = new JSONObject();
            body.put("intent", "CAPTURE");

            JSONArray purchaseUnits = new JSONArray();
            JSONObject unit = new JSONObject();
            JSONObject amount = new JSONObject();
            amount.put("currency_code", "EUR");
            amount.put("value", totalStr);
            unit.put("amount", amount);
            purchaseUnits.put(unit);
            body.put("purchase_units", purchaseUnits);

            JSONObject appContext = new JSONObject();
            appContext.put("return_url", "http://localhost:8081/CBRONDA_CarlosOrozco/gestionPagoRealizado");
            appContext.put("cancel_url", "http://localhost:8081/CBRONDA_CarlosOrozco/gestionPagoCancelado");
            body.put("application_context", appContext);

            post.setEntity(new StringEntity(body.toString()));
            CloseableHttpResponse res = httpClient.execute(post);
            String responseBody = EntityUtils.toString(res.getEntity());
            System.out.println("Respuesta PayPal: " + responseBody);

            JSONObject orden = new JSONObject(responseBody);
            JSONArray links = orden.getJSONArray("links");

            // 4. Buscar la URL de aprobación
            String approvalUrl = null;
            for (int i = 0; i < links.length(); i++) {
                if (links.getJSONObject(i).getString("rel").equals("approve")) {
                    approvalUrl = links.getJSONObject(i).getString("href");
                    break;
                }
            }

            // 5. Guardar el ID de la orden en sesión
            miSesion.setAttribute("paypalOrderId", orden.getString("id"));

            // 6. Redirigir a PayPal
            response.sendRedirect(approvalUrl);

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajePedido", "error");
            response.sendRedirect("carrito.jsp");
        }
    }

    private String obtenerToken() throws Exception {
        CloseableHttpClient httpClient = HttpClients.createDefault();
        HttpPost post = new HttpPost(BASE_URL + "/v1/oauth2/token");

        String credentials = Base64.getEncoder().encodeToString((CLIENT_ID + ":" + SECRET).getBytes());
        post.setHeader("Authorization", "Basic " + credentials);
        post.setHeader("Content-Type", "application/x-www-form-urlencoded");
        post.setEntity(new StringEntity("grant_type=client_credentials"));

        CloseableHttpResponse res = httpClient.execute(post);
        String body = EntityUtils.toString(res.getEntity());
        JSONObject json = new JSONObject(body);
        return json.getString("access_token");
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
