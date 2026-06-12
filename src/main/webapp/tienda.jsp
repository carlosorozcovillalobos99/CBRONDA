<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Tienda</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.min.js"></script>

        <style>
            body {
                background-color: #152641;
                min-width: 375px;
                padding-bottom: 60px;
            }
            .sidebar {
                width: 200px;
                flex-shrink: 0;
            }
            .sidebar .nav-link {
                font-size: 1.1rem;
                padding: 12px 16px;
            }
            .sidebar .nav-link.active {
                color: #F5620F;
                border-left: 3px solid #F5620F;
                background-color: rgba(245, 98, 15, 0.1);
            }
            .fondoNaranja {
                background-color: #F5620F;
            }
            .colorNaranja {
                color: rgb(245, 142, 90);
            }
            .nav-pills .nav-link {
                color: #6c757d;
            }
            .nav-pills .nav-link.active {
                background-color: transparent;
                color: #F5620F;
            }
            #navbarTop {
                background-color: #152641;
            }
            #navbarTop img {
                width: 32px;
            }
            .card {
                border: none;
                border-radius: 12px;
                overflow: hidden;
            }
            .card-img-top {
                height: 200px;
                object-fit: contain;
                padding: 1rem;
                background-color: #f8f9fa;
            }
            .btn.fondoNaranja:hover {
                background-color: #dc3545;
                border-color: #dc3545;
            }
            @media (max-width: 1199px) {
                body {
                    padding-top: 56px;
                }
            }
            @media (min-width: 1200px) {
                body {
                    padding-bottom: 0;
                }
            }
        </style>
    </head>

    <jsp:include page="gestionTienda"/>
    <jsp:include page="gestionCarritoCantidad"/>

    <body class="d-flex flex-column min-vh-100">

        <%-- Navbar móvil --%>
        <nav id="navbarTop" class="d-xl-none navbar fixed-top px-3 py-2" aria-label="Navegación principal">
            <a href="inicio.jsp" class="d-flex align-items-center text-decoration-none gap-2">
                <img src="Imagenes/logoSinLetras.png" alt="Logo CBRONDA">
                <span class="fw-bold fs-5 text-white">CBRONDA</span>
            </a>
            <c:choose>
                <c:when test="${empty sessionScope.usuario}">
                    <a href="login.jsp" class="ms-auto" aria-label="Iniciar sesión">
                        <i class="bi bi-person-circle text-white fs-1"></i>
                    </a>
                </c:when>
                <c:otherwise>
                    <div class="ms-auto dropdown">
                        <a href="#" class="dropdown-toggle" data-bs-toggle="dropdown" style="text-decoration:none;">
                            <i class="bi bi-person-circle text-white fs-1"></i>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <c:if test="${!sessionScope.usuario.admin}">
                                <li><a class="dropdown-item" href="pedidos.jsp"><i class="bi bi-bag-fill me-2"></i>Mis pedidos</a></li>
                                    <c:if test="${empty sessionScope.jugador}">
                                    <li><a class="dropdown-item" href="inscripcion.jsp"><i class="bi bi-person-plus-fill me-2"></i>Inscripción</a></li>
                                    </c:if>
                                <li>
                                    <a class="dropdown-item d-flex align-items-center justify-content-between" href="carrito.jsp">
                                        <span><i class="bi bi-cart3 me-2"></i>Carrito</span>
                                        <c:if test="${sessionScope.totalCarrito > 0}">
                                            <span class="badge rounded-pill fondoNaranja">${sessionScope.totalCarrito}</span>
                                        </c:if>
                                    </a>
                                </li>
                                <li><hr class="dropdown-divider"></li>
                                </c:if>
                            <li><a class="dropdown-item text-danger" href="cerrarSesion"><i class="bi bi-box-arrow-right me-2"></i>Cerrar sesión</a></li>
                        </ul>
                    </div>
                </c:otherwise>
            </c:choose>
        </nav>

        <div class="d-flex flex-row flex-grow-1">

            <%-- Sidebar PC --%>
            <nav class="d-none d-xl-flex flex-column bg-dark sidebar" aria-label="Menú lateral">
                <a href="inicio.jsp" class="d-flex align-items-center p-3 text-decoration-none gap-2">
                    <img src="Imagenes/logoSinLetras.png" style="width:45px;" alt="Logo CBRONDA">
                    <span class="text-white fw-bold fs-5">CBRONDA</span>
                </a>
                <hr class="text-white mx-3 mt-0">
                <ul class="nav flex-column p-3">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link text-white"><i class="bi bi-house-fill me-2"></i>Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link text-white"><i class="bi bi-trophy-fill me-2"></i>Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link text-white"><i class="bi bi-calendar-fill me-2"></i>Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-basket2-fill me-2"></i>Tienda</a></li>
                        <c:if test="${not empty sessionScope.usuario && !sessionScope.usuario.admin}">
                        <li class="nav-item">
                            <a href="carrito.jsp" class="nav-link text-white d-flex align-items-center justify-content-between">
                                <span><i class="bi bi-cart3 me-2"></i>Carrito</span>
                                <c:if test="${sessionScope.totalCarrito > 0}">
                                    <span class="badge rounded-pill fondoNaranja">${sessionScope.totalCarrito}</span>
                                </c:if>
                            </a>
                        </li>
                        <li class="nav-item"><a href="pedidos.jsp" class="nav-link text-white"><i class="bi bi-bag-fill me-2"></i>Mis pedidos</a></li>
                        </c:if>
                        <c:if test="${empty sessionScope.jugador && !sessionScope.usuario.admin}">
                        <li class="nav-item">
                            <a href="${empty sessionScope.usuario ? 'login.jsp' : 'inscripcion.jsp'}" class="nav-link text-white">
                                <i class="bi bi-person-plus-fill me-2"></i>Inscripción
                            </a>
                        </li>
                    </c:if>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link text-white"><i class="bi bi-person-fill me-2"></i>Perfil</a></li>
                    <li class="nav-item mt-auto">
                        <hr class="text-white mx-0">
                        <c:choose>
                            <c:when test="${empty sessionScope.usuario}">
                                <a href="login.jsp" class="nav-link text-white"><i class="bi bi-box-arrow-in-right me-2"></i>Iniciar sesión</a>
                            </c:when>
                            <c:otherwise>
                                <a href="cerrarSesion" class="nav-link text-danger"><i class="bi bi-box-arrow-right me-2"></i>Cerrar sesión</a>
                            </c:otherwise>
                        </c:choose>
                    </li>
                </ul>
            </nav>

            <div class="d-flex flex-column flex-grow-1" role="main">

                <%-- Cabecera --%>
                <div class="p-4 d-flex flex-column gap-3" style="background-color:#152641;">
                    <div class="d-flex align-items-center justify-content-between">
                        <h1 class="text-white mb-0">TIENDA</h1>
                        <c:if test="${sessionScope.usuario.admin}">
                            <a href="crearProducto.jsp" class="btn fondoNaranja text-white">
                                <i class="bi bi-plus-circle me-1"></i> Añadir producto
                            </a>
                        </c:if>
                    </div>
                    <c:if test="${!sessionScope.usuario.admin}">
                        <input type="text" id="buscador" class="form-control" placeholder="Buscar producto..." style="max-width:300px;" aria-label="Buscar producto">
                    </c:if>
                </div>

                <%-- Alertas carrito (usuarios) --%>
                <c:if test="${not empty sessionScope.mensajeCarrito}">
                    <div class="px-4 pt-3">
                        <c:choose>
                            <c:when test="${sessionScope.mensajeCarrito == 'ok'}">
                                <div class="alert alert-success alert-dismissible fade show" role="alert">
                                    <i class="bi bi-check-circle me-2"></i>Producto añadido al carrito correctamente.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="bi bi-x-circle me-2"></i>No hay suficiente stock disponible.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
                                </div>
                            </c:otherwise>
                        </c:choose>
                        <% session.removeAttribute("mensajeCarrito");%>
                    </div>
                </c:if>

                <%-- Alertas gestión productos (admin) --%>
                <c:if test="${sessionScope.usuario.admin && not empty sessionScope.mensajeAdmin}">
                    <div class="px-4 pt-3">
                        <c:choose>
                            <c:when test="${sessionScope.mensajeAdmin == 'productoEditado'}">
                                <div class="alert alert-success alert-dismissible fade show" role="alert">
                                    <i class="bi bi-check-circle me-2"></i>Producto actualizado correctamente.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'productoEliminado'}">
                                <div class="alert alert-success alert-dismissible fade show" role="alert">
                                    <i class="bi bi-check-circle me-2"></i>Producto eliminado correctamente.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'productoConPedidos'}">
                                <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                    <i class="bi bi-exclamation-circle me-2"></i>No se puede eliminar: el producto tiene pedidos asociados.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'error'}">
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="bi bi-x-circle me-2"></i>Ha ocurrido un error.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:when>
                        </c:choose>
                        <% session.removeAttribute("mensajeAdmin"); %>
                    </div>
                </c:if>

                <%-- Productos --%>
                <div class="p-4 flex-grow-1">
                    <c:choose>

                        <%-- Vista admin: lista con edición en fila --%>
                        <c:when test="${sessionScope.usuario.admin}">
                            <c:choose>
                                <c:when test="${empty sessionScope.listaProductos}">
                                    <p class="text-white-50">No hay productos en la tienda.</p>
                                </c:when>
                                <c:otherwise>
                                    <div class="d-flex flex-column gap-2">
                                        <c:forEach var="producto" items="${sessionScope.listaProductos}">
                                            <div class="bg-dark rounded-2 border border-secondary p-3">
                                                <div class="d-flex align-items-center gap-3 flex-wrap">
                                                    <img src="${pageContext.request.contextPath}/Imagenes/tienda/${producto.imagen}"
                                                         class="rounded flex-shrink-0" style="width:55px;height:55px;object-fit:cover;"
                                                         alt="${producto.nombre}">
                                                    <div class="flex-grow-1">
                                                        <p class="text-white fw-bold mb-0">${producto.nombre}</p>
                                                    </div>
                                                    <form action="gestionEditarProducto" method="post" class="d-flex align-items-end gap-2 flex-wrap">
                                                        <input type="hidden" name="idProducto" value="${producto.idProducto}"/>
                                                        <div>
                                                            <label class="text-white-50 small d-block">Precio (€)</label>
                                                            <input type="number" name="precio" step="0.01" min="0"
                                                                   value="${producto.precio}" class="form-control form-control-sm" style="width:95px;" required>
                                                        </div>
                                                        <div>
                                                            <label class="text-white-50 small d-block">Stock</label>
                                                            <input type="number" name="stock" min="0"
                                                                   value="${producto.stock}" class="form-control form-control-sm" style="width:75px;" required>
                                                        </div>
                                                        <button type="submit" class="btn btn-sm fondoNaranja text-white">
                                                            <i class="bi bi-floppy me-1"></i>Guardar
                                                        </button>
                                                    </form>
                                                    <button type="button" class="btn btn-sm btn-outline-danger"
                                                            onclick="abrirEliminarProducto(${producto.idProducto}, '${producto.nombre}')">
                                                        <i class="bi bi-trash me-1"></i>Eliminar
                                                    </button>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </c:when>

                        <%-- Vista usuarios: grid de tarjetas --%>
                        <c:otherwise>
                            <div class="row g-3" id="gridProductos">
                                <c:forEach var="producto" items="${sessionScope.listaProductos}">
                                    <div class="buscador col-12 col-sm-6 col-xl-4">
                                        <div class="card h-100">
                                            <img src="${pageContext.request.contextPath}/Imagenes/tienda/${producto.imagen}"
                                                 class="card-img-top" alt="${producto.nombre}">
                                            <div class="card-body d-flex flex-column">
                                                <h5 class="card-title fw-bold">${producto.nombre}</h5>
                                                <p class="card-text text-muted small">Stock disponible: ${producto.stock}</p>
                                                <p class="card-text fw-bold fs-5 colorNaranja">${producto.precio}€</p>
                                                <form action="gestionCarrito" method="post" class="mt-auto">
                                                    <input type="hidden" name="idProducto" value="${producto.idProducto}"/>
                                                    <div class="d-flex gap-2">
                                                        <input type="number" name="cantidad" class="form-control" min="1" value="1"/>
                                                        <button type="submit" class="btn fondoNaranja text-white">
                                                            <i class="bi bi-cart-plus"></i>
                                                        </button>
                                                    </div>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>

                    </c:choose>
                </div>

                <%-- Footer --%>
                <footer class="bg-dark text-white p-4 mt-auto">
                    <div class="d-flex flex-column flex-xl-row justify-content-between gap-4 text-center">
                        <div>
                            <p class="fw-bold">CBRONDA</p>
                            <p class="small text-white">Avda. Málaga 32<br>29400 Ronda<br>Teléfono: 630107234</p>
                        </div>
                        <div>
                            <p class="fw-bold">Redes Sociales</p>
                            <div class="d-flex gap-3 justify-content-center">
                                <i class="bi bi-instagram fs-4" aria-hidden="true"></i>
                                <i class="bi bi-facebook fs-4" aria-hidden="true"></i>
                                <i class="bi bi-twitter-x fs-4" aria-hidden="true"></i>
                                <i class="bi bi-youtube fs-4" aria-hidden="true"></i>
                            </div>
                        </div>
                        <div class="small">
                            <p>© CBRONDA<br>Política de privacidad · Aviso Legal</p>
                        </div>
                    </div>
                </footer>

            </div>
        </div>

        <%-- Footer fijo móvil/tablet --%>
        <nav class="fixed-bottom bg-white p-1 d-xl-none" aria-label="Navegación inferior">
            <div class="d-none d-sm-block d-xl-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link fs-5">Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link fs-5">Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link fs-5">Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link active fs-5" aria-current="page">Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link fs-5">Perfil</a></li>
                </ul>
            </div>
            <div class="d-block d-sm-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link" aria-label="Inicio"><i class="bi bi-house-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link" aria-label="Partidos"><i class="bi bi-trophy-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link" aria-label="Eventos"><i class="bi bi-calendar-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link active" aria-label="Tienda"><i class="bi bi-basket2-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link" aria-label="Perfil"><i class="bi bi-person-fill fs-2" aria-hidden="true"></i></a></li>
                </ul>
            </div>
        </nav>

        <%-- Modal confirmar eliminar producto --%>
        <div class="modal fade" id="modalEliminarProducto" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content bg-dark border border-secondary">
                    <div class="modal-header border-0">
                        <h5 class="modal-title text-white"><i class="bi bi-trash-fill me-2 text-danger"></i>Eliminar producto</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body text-white">
                        ¿Seguro que quieres eliminar <strong id="nombreEliminarProducto"></strong>? Esta acción no se puede deshacer.
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Cancelar</button>
                        <form action="gestionEliminarProducto" method="post">
                            <input type="hidden" id="eliminarIdProducto" name="idProducto"/>
                            <button type="submit" class="btn btn-danger">Eliminar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script>
            setTimeout(function () {
                document.querySelectorAll('.alert').forEach(function (alerta) {
                    alerta.style.display = 'none';
                });
            }, 5000);

            $('#buscador').on('input', function () {
                var busqueda = $(this).val().toLowerCase();
                $('.buscador').each(function () {
                    var nombre = $(this).find('.card-title').text().toLowerCase();
                    if (nombre.includes(busqueda)) {
                        $(this).show();
                    } else {
                        $(this).hide();
                    }
                });
            });

            function abrirEliminarProducto(idProducto, nombre) {
                document.getElementById('eliminarIdProducto').value = idProducto;
                document.getElementById('nombreEliminarProducto').textContent = nombre;
                new bootstrap.Modal(document.getElementById('modalEliminarProducto')).show();
            }
        </script>

    </body>
</html>