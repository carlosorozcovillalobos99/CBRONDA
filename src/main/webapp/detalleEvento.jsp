<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Asistencia</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            body {
                background-color: #1f3f6a;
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
            .fondoNaranja { background-color: #F5620F; }
            .colorNaranja { color: #F5620F; }
            #navbarTop { background-color: #152641; }
            #navbarTop img { width: 32px; }
            .tarjetaJugador {
                display: flex;
                align-items: center;
                gap: 10px;
                padding: 10px 14px;
                border-radius: 10px;
            }
            .tarjetaJugador img {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                object-fit: cover;
                flex-shrink: 0;
            }
            .statBox {
                border-radius: 12px;
                padding: 14px 20px;
                text-align: center;
                min-width: 90px;
            }
            @media (max-width: 1199px) {
                body { padding-top: 56px; }
            }
            @media (min-width: 1200px) {
                body { padding-bottom: 0; }
            }
        </style>
    </head>

    <jsp:include page="gestionCarritoCantidad"/>

    <c:if test="${empty sessionScope.usuario || !sessionScope.usuario.admin}">
        <c:redirect url="inicio.jsp"/>
    </c:if>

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
                        <a href="#" class="dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false" aria-label="Menú de usuario" style="text-decoration:none;">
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

            <%-- Sidebar --%>
            <nav class="d-none d-xl-flex flex-column bg-dark sidebar" aria-label="Menú lateral">
                <a href="inicio.jsp" class="d-flex align-items-center p-3 text-decoration-none gap-2">
                    <img src="Imagenes/logoSinLetras.png" style="width:45px;" alt="Logo CBRONDA">
                    <span class="text-white fw-bold fs-5">CBRONDA</span>
                </a>
                <hr class="text-white mx-3 mt-0">
                <ul class="nav flex-column p-3">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link text-white"><i class="bi bi-house-fill me-2"></i>Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link text-white"><i class="bi bi-trophy-fill me-2"></i>Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-calendar-fill me-2"></i>Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link text-white"><i class="bi bi-basket2-fill me-2"></i>Tienda</a></li>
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

            <%-- Contenido --%>
            <div class="d-flex flex-column flex-grow-1">

                <%-- Cabecera --%>
                <div class="px-4 pt-3 pb-4" style="background-color:#152641;">
                    <ol class="breadcrumb mb-2">
                        <li class="breadcrumb-item">
                            <a href="eventos.jsp" class="text-white-50 text-decoration-none">
                                <i class="bi bi-calendar-fill me-1"></i>Eventos
                            </a>
                        </li>
                        <li class="breadcrumb-item active colorNaranja">
                            <c:choose>
                                <c:when test="${sessionScope.eventoDetalle.tipo == 'Amistoso'}">Partido Amistoso</c:when>
                                <c:otherwise>${sessionScope.eventoDetalle.tipo}</c:otherwise>
                            </c:choose>
                            &mdash; ${sessionScope.eventoDetalle.lugar}
                        </li>
                    </ol>

                    <h1 class="text-white mb-1">
                        <c:choose>
                            <c:when test="${sessionScope.eventoDetalle.tipo == 'Amistoso'}">Partido Amistoso</c:when>
                            <c:otherwise>${sessionScope.eventoDetalle.tipo}</c:otherwise>
                        </c:choose>
                    </h1>

                    <div class="d-flex flex-wrap gap-3 mb-4">
                        <span class="text-white-50">
                            <i class="bi bi-geo-alt-fill me-1 colorNaranja"></i>${sessionScope.eventoDetalle.lugar}
                        </span>
                        <span class="text-white-50">
                            <i class="bi bi-calendar3 me-1 colorNaranja"></i>
                            <fmt:formatDate value="${sessionScope.eventoDetalle.fecha}" pattern="dd/MM/yyyy"/>
                        </span>
                        <span class="text-white-50">
                            <i class="bi bi-clock me-1 colorNaranja"></i>
                            <fmt:formatDate value="${sessionScope.eventoDetalle.hora}" pattern="HH:mm"/>
                        </span>
                        <span class="badge fondoNaranja fs-6">${sessionScope.eventoDetalle.categoria}</span>
                    </div>

                    <%-- Contadores --%>
                    <div class="d-flex gap-3 flex-wrap">
                        <div class="statBox bg-success bg-opacity-25 border border-success">
                            <div class="fw-bold text-success fs-3">${presentesDetalle.size()}</div>
                            <div class="text-success small">Sí asisten</div>
                        </div>
                        <div class="statBox bg-danger bg-opacity-25 border border-danger">
                            <div class="fw-bold text-danger fs-3">${ausentesDetalle.size()}</div>
                            <div class="text-danger small">No pueden</div>
                        </div>
                        <div class="statBox" style="background:rgba(108,117,125,0.2); border: 1px solid #6c757d;">
                            <div class="fw-bold text-white-50 fs-3">${pendientesDetalle.size()}</div>
                            <div class="text-white-50 small">Sin responder</div>
                        </div>
                    </div>
                </div>

                <%-- Barra de asistencia --%>
                <div class="px-4 pb-3" style="background-color:#152641;">
                    <p class="text-white-50 small mb-1">Resumen de asistencia — ${sessionScope.totalAsistencia} jugadores</p>
                    <div class="progress rounded-3" style="height:28px;">
                        <div class="progress-bar bg-success fw-bold" style="width:${sessionScope.pctPresentes}%;">
                            <c:if test="${sessionScope.pctPresentes >= 10}">${sessionScope.pctPresentes}%</c:if>
                        </div>
                        <div class="progress-bar bg-danger fw-bold" style="width:${sessionScope.pctAusentes}%;">
                            <c:if test="${sessionScope.pctAusentes >= 10}">${sessionScope.pctAusentes}%</c:if>
                        </div>
                        <div class="progress-bar bg-secondary fw-bold" style="width:${sessionScope.pctPendientes}%;">
                            <c:if test="${sessionScope.pctPendientes >= 10}">${sessionScope.pctPendientes}%</c:if>
                        </div>
                    </div>
                    <div class="d-flex gap-3 mt-2">
                        <span class="text-white-50 small"><span class="badge bg-success me-1">&nbsp;</span>Asisten ${sessionScope.pctPresentes}%</span>
                        <span class="text-white-50 small"><span class="badge bg-danger me-1">&nbsp;</span>No pueden ${sessionScope.pctAusentes}%</span>
                        <span class="text-white-50 small"><span class="badge bg-secondary me-1">&nbsp;</span>Sin responder ${sessionScope.pctPendientes}%</span>
                    </div>
                </div>

                <%-- Listas --%>
                <div class="p-4 flex-grow-1">
                    <div class="row g-4">

                        <%-- Presentes --%>
                        <div class="col-12 col-md-4">
                            <div class="rounded-3 p-3 h-100" style="background-color:#152641; border: 1px solid rgba(25,135,84,0.4);">
                                <h5 class="text-white mb-3">
                                    <i class="bi bi-check-circle-fill text-success me-2"></i>Sí asisten
                                    <span class="badge bg-success ms-1">${presentesDetalle.size()}</span>
                                </h5>
                                <c:choose>
                                    <c:when test="${empty presentesDetalle}">
                                        <p class="text-white-50 small fst-italic">Nadie ha confirmado todavía.</p>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="d-flex flex-column gap-2">
                                            <c:forEach var="jugador" items="${presentesDetalle}">
                                                <div class="tarjetaJugador" style="background:rgba(25,135,84,0.15); border:1px solid rgba(25,135,84,0.3);">
                                                    <img src="Imagenes/jugadores/${jugador.foto}.png"
                                                         onerror="this.src='Imagenes/logoSinLetras.png'"
                                                         alt="Foto de ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}">
                                                    <span class="text-white">
                                                        ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}
                                                    </span>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <%-- Ausentes --%>
                        <div class="col-12 col-md-4">
                            <div class="rounded-3 p-3 h-100" style="background-color:#152641; border: 1px solid rgba(220,53,69,0.4);">
                                <h5 class="text-white mb-3">
                                    <i class="bi bi-x-circle-fill text-danger me-2"></i>No pueden
                                    <span class="badge bg-danger ms-1">${ausentesDetalle.size()}</span>
                                </h5>
                                <c:choose>
                                    <c:when test="${empty ausentesDetalle}">
                                        <p class="text-white-50 small fst-italic">Ninguna ausencia registrada.</p>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="d-flex flex-column gap-2">
                                            <c:forEach var="jugador" items="${ausentesDetalle}">
                                                <div class="tarjetaJugador" style="background:rgba(220,53,69,0.15); border:1px solid rgba(220,53,69,0.3);">
                                                    <img src="Imagenes/jugadores/${jugador.foto}.png"
                                                         onerror="this.src='Imagenes/logoSinLetras.png'"
                                                         alt="Foto de ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}">
                                                    <span class="text-white">
                                                        ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}
                                                    </span>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <%-- Pendientes --%>
                        <div class="col-12 col-md-4">
                            <div class="rounded-3 p-3 h-100" style="background-color:#152641; border: 1px solid rgba(108,117,125,0.4);">
                                <h5 class="text-white mb-3">
                                    <i class="bi bi-hourglass-split text-warning me-2"></i>Sin responder
                                    <span class="badge bg-secondary ms-1">${pendientesDetalle.size()}</span>
                                </h5>
                                <c:choose>
                                    <c:when test="${empty pendientesDetalle}">
                                        <p class="text-white-50 small fst-italic">Todos han respondido.</p>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="d-flex flex-column gap-2">
                                            <c:forEach var="jugador" items="${pendientesDetalle}">
                                                <div class="tarjetaJugador" style="background:rgba(108,117,125,0.15); border:1px solid rgba(108,117,125,0.3);">
                                                    <img src="Imagenes/jugadores/${jugador.foto}.png"
                                                         onerror="this.src='Imagenes/logoSinLetras.png'"
                                                         alt="Foto de ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}">
                                                    <span class="text-white-50">
                                                        ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}
                                                    </span>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                    </div>
                </div>

                <%-- Footer --%>
                <footer class="bg-dark text-white p-4 mt-auto">
                    <div class="d-flex flex-column flex-xl-row justify-content-between gap-4 text-center">
                        <div>
                            <p class="fw-bold">CBRONDA</p>
                            <p class="small">Avda. Málaga 32<br>29400 Ronda<br>Teléfono: 630107234</p>
                        </div>
                        <div>
                            <p class="fw-bold">Redes Sociales</p>
                            <div class="d-flex gap-3 justify-content-center">
                                <i class="bi bi-instagram fs-4"></i>
                                <i class="bi bi-facebook fs-4"></i>
                                <i class="bi bi-twitter-x fs-4"></i>
                                <i class="bi bi-youtube fs-4"></i>
                            </div>
                        </div>
                        <div class="small">
                            <p>© CBRONDA<br>Política de privacidad · Aviso Legal</p>
                        </div>
                    </div>
                </footer>

            </div>
        </div>

        <%-- Nav fijo móvil/tablet --%>
        <nav class="fixed-bottom bg-white p-1 d-xl-none" aria-label="Navegación inferior">
            <div class="d-none d-sm-block d-xl-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link fs-5">Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link fs-5">Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link active fs-5" aria-current="page">Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link fs-5">Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link fs-5">Perfil</a></li>
                </ul>
            </div>
            <div class="d-block d-sm-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link" aria-label="Inicio"><i class="bi bi-house-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link" aria-label="Partidos"><i class="bi bi-trophy-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link active" aria-current="page" aria-label="Eventos"><i class="bi bi-calendar-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link" aria-label="Tienda"><i class="bi bi-basket2-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link" aria-label="Perfil"><i class="bi bi-person-fill fs-2" aria-hidden="true"></i></a></li>
                </ul>
            </div>
        </nav>

    </body>
</html>
