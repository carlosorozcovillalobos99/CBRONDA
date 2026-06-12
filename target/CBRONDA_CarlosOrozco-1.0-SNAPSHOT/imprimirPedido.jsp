<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Ticket Pedido #${requestScope.pedido.idPedido}</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            body {
                background-color: #f8f9fa;
                font-family: Arial, sans-serif;
            }
            .ticket {
                max-width: 600px;
                margin: 40px auto;
                background: #fff;
                border: 1px solid #dee2e6;
                border-radius: 12px;
                padding: 40px;
                box-shadow: 0 4px 16px rgba(0,0,0,0.08);
            }
            .ticketHeader {
                border-bottom: 2px dashed #dee2e6;
                padding-bottom: 20px;
                margin-bottom: 20px;
            }
            .ticketFooter {
                border-top: 2px dashed #dee2e6;
                padding-top: 20px;
                margin-top: 20px;
            }
            .colorNaranja { color: #212529; }
            .fondoNaranja { background-color: #212529; }
            .lineaProducto {
                border-bottom: 1px solid #f0f0f0;
                padding: 10px 0;
            }
            .lineaProducto:last-child {
                border-bottom: none;
            }
            .noPrint {
                text-align: center;
                margin-bottom: 24px;
            }
            @media print {
                .noPrint { display: none !important; }
                body { background-color: #fff; }
                .ticket {
                    box-shadow: none;
                    border: none;
                    margin: 0;
                    padding: 20px;
                }
            }
        </style>
    </head>
    <body>

        <div class="noPrint mt-4">
            <a href="pedidos.jsp" class="btn btn-outline-secondary me-2">
                <i class="bi bi-arrow-left me-1"></i> Volver a mis pedidos
            </a>
            <button class="btn text-white fondoNaranja" onclick="window.print()">
                <i class="bi bi-printer-fill me-1"></i> Imprimir
            </button>
        </div>

        <div class="ticket">

            <%-- Cabecera --%>
            <div class="ticketHeader d-flex justify-content-between align-items-start">
                <div>
                    <img src="${pageContext.request.contextPath}/Imagenes/logoSinLetras.png" alt="Logo CBRONDA" style="width:50px;">
                    <span class="fw-bold fs-4 ms-2" style="color:#152641;">CBRONDA</span>
                    <p class="text-muted small mb-0 mt-1">Avda. Málaga 32, 29400 Ronda</p>
                    <p class="text-muted small mb-0">Tel: 630107234</p>
                </div>
                <div class="text-end">
                    <p class="fw-bold mb-0" style="color:#152641;">TICKET DE PEDIDO</p>
                    <p class="colorNaranja fw-bold fs-5 mb-0">#${requestScope.pedido.idPedido}</p>
                    <p class="text-muted small mb-0">
                        <fmt:formatDate value="${requestScope.pedido.fecha}" pattern="dd/MM/yyyy"/>
                    </p>
                </div>
            </div>

            <%-- Datos del cliente --%>
            <div class="mb-3">
                <p class="text-muted small mb-1 fw-bold text-uppercase">Cliente</p>
                <p class="mb-0 fw-bold">${requestScope.pedido.idUsuario.nombre} ${requestScope.pedido.idUsuario.apellido1} ${requestScope.pedido.idUsuario.apellido2}</p>
                <p class="text-muted small mb-0">${requestScope.pedido.idUsuario.email}</p>
            </div>

            <%-- Líneas de productos --%>
            <div class="mb-2">
                <div class="d-flex justify-content-between text-muted small fw-bold text-uppercase mb-1">
                    <span>Producto</span>
                    <span>Subtotal</span>
                </div>
                <c:forEach var="linea" items="${requestScope.pedido.pedidoProductoList}">
                    <div class="lineaProducto d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-0 fw-bold">${linea.producto.nombre}</p>
                            <p class="text-muted small mb-0">
                                <fmt:formatNumber value="${linea.precioUnitario}" pattern="#,##0.00"/>€ x ${linea.cantidad}
                            </p>
                        </div>
                        <span class="fw-bold">
                            <fmt:formatNumber value="${linea.precioUnitario * linea.cantidad}" pattern="#,##0.00"/>€
                        </span>
                    </div>
                </c:forEach>
            </div>

            <%-- Total --%>
            <div class="ticketFooter d-flex justify-content-between align-items-center">
                <span class="fw-bold fs-5" style="color:#152641;">TOTAL</span>
                <span class="fw-bold fs-4 colorNaranja">
                    <fmt:formatNumber value="${requestScope.pedido.total}" pattern="#,##0.00"/>€
                </span>
            </div>

            <p class="text-center text-muted small mt-4 mb-0">Gracias por tu compra. ¡Hasta pronto!</p>

        </div>

    </body>
</html>
