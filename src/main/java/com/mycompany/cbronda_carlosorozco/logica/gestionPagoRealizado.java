package com.mycompany.cbronda_carlosorozco.logica;

import com.mycompany.cbronda_carlosorozco.DAO.CarritoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.PedidoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.PedidoProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DAO.ProductoJpaController;
import com.mycompany.cbronda_carlosorozco.DTO.Carrito;
import com.mycompany.cbronda_carlosorozco.DTO.Pedido;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProductoPK;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;
import org.json.JSONObject;
import java.util.Base64;

public class gestionPagoRealizado extends HttpServlet {

    private static final String CLIENT_ID = "AYhKJpa4bFviyUgQgvi9haBpBrdgpaeCaPFWG1dR1L4kOCHO8QXWxvfdPPQt_DZ0oGi44U6N2CsDTnmT";
    private static final String SECRET = "EF7j5xKik2pxnm3qAu6G54OhKVp0g5x4NEOkLkJ3W6EhEqiOj78WcyNQMkZLvp0V0edCfcxBsCwDLkvx";
    private static final String BASE_URL = "https://api-m.sandbox.paypal.com";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession miSesion = request.getSession();
        Usuario usu = (Usuario) miSesion.getAttribute("usuario");
        List<Carrito> listaCarrito = (List<Carrito>) miSesion.getAttribute("listaCarrito");
        String orderId = (String) miSesion.getAttribute("paypalOrderId");

        if (usu == null || listaCarrito == null || orderId == null) {
            response.sendRedirect("carrito.jsp");
            return;
        }

        try {
            // 1. Capturar el pago en PayPal
            String accessToken = obtenerToken();
            CloseableHttpClient httpClient = HttpClients.createDefault();
            HttpPost post = new HttpPost(BASE_URL + "/v2/checkout/orders/" + orderId + "/capture");
            post.setHeader("Content-Type", "application/json");
            post.setHeader("Authorization", "Bearer " + accessToken);

            CloseableHttpResponse res = httpClient.execute(post);
            String responseBody = EntityUtils.toString(res.getEntity());
            JSONObject orden = new JSONObject(responseBody);

            if (orden.getString("status").equals("COMPLETED")) {

                EntityManagerFactory emf = Persistence.createEntityManagerFactory("com.mycompany_CBRONDA_CarlosOrozco_war_1.0-SNAPSHOTPU");
                CarritoJpaController ctrCarrito = new CarritoJpaController(emf);
                PedidoJpaController ctrPedido = new PedidoJpaController(emf);
                PedidoProductoJpaController ctrPedidoProducto = new PedidoProductoJpaController(emf);
                ProductoJpaController ctrProducto = new ProductoJpaController(emf);

                // 2. Calcular total
                BigDecimal total = new BigDecimal("0.00");
                for (Carrito item : listaCarrito) {
                    total = total.add(item.getIdProducto().getPrecio()
                            .multiply(new BigDecimal(item.getCantidad())));
                }

                // 3. Crear pedido
                Pedido pedido = new Pedido(usu, new Date(), total);
                ctrPedido.create(pedido);

                // 4. Crear lineas de pedido y restar stock
                for (Carrito item : listaCarrito) {
                    Producto producto = ctrProducto.findProducto(item.getIdProducto().getIdProducto());

                    PedidoProductoPK pk = new PedidoProductoPK(producto.getIdProducto(), pedido.getIdPedido());
                    PedidoProducto pp = new PedidoProducto(pk);
                    pp.setPedido(pedido);
                    pp.setProducto(producto);
                    pp.setCantidad(item.getCantidad());
                    pp.setPrecioUnitario(producto.getPrecio());
                    ctrPedidoProducto.create(pp);

                    // Restar stock con query directa para evitar lazy loading
                    EntityManager em = emf.createEntityManager();
                    try {
                        em.getTransaction().begin();
                        em.createQuery("UPDATE Producto p SET p.stock = p.stock - :cantidad WHERE p.idProducto = :id")
                                .setParameter("cantidad", item.getCantidad())
                                .setParameter("id", producto.getIdProducto())
                                .executeUpdate();
                        em.getTransaction().commit();
                    } finally {
                        em.close();
                    }
                }

                // 5. Vaciar carrito
                ctrCarrito.deleteByUsuario(usu.getIdUsuario());
                miSesion.setAttribute("listaCarrito", null);
                miSesion.setAttribute("totalCarrito", 0);
                miSesion.removeAttribute("paypalOrderId");
                miSesion.setAttribute("mensajePedido", "ok");

            } else {
                miSesion.setAttribute("mensajePedido", "error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            miSesion.setAttribute("mensajePedido", "error");
        }

        response.sendRedirect("pedidos.jsp");
    }

    private String obtenerToken() throws Exception {
        CloseableHttpClient httpClient = HttpClients.createDefault();
        HttpPost post = new HttpPost(BASE_URL + "/v1/oauth2/token");
        String credentials = Base64.getEncoder().encodeToString((CLIENT_ID + ":" + SECRET).getBytes());
        post.setHeader("Authorization", "Basic " + credentials);
        post.setHeader("Content-Type", "application/x-www-form-urlencoded");
        post.setEntity(new org.apache.http.entity.StringEntity("grant_type=client_credentials"));
        CloseableHttpResponse res = httpClient.execute(post);
        String body = EntityUtils.toString(res.getEntity());
        return new JSONObject(body).getString("access_token");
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
