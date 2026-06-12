<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Partidos</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.min.js"></script>

        <style>
            html, body {
                overflow-x: hidden;
                max-width: 100%;
            }
            body {
                background-color: #1f3f6a;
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
            .linea {
                border-color: #F5620F;
                opacity: 1;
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
            .nav-tabs {
                border-bottom: 1px solid rgba(255,255,255,0.15);
            }
            .nav-tabs .nav-link {
                border: none;
                border-radius: 0;
                color: rgba(255,255,255,0.4);
            }
            .nav-tabs .nav-link:hover {
                color: #fff;
            }
            .nav-tabs .nav-link.active {
                color: #F5620F !important;
                border-bottom: 2px solid #F5620F;
                background: transparent;
            }
            @media (max-width: 1199px) {
                body {
                    padding-top: 56px;
                    padding-bottom: 70px;
                }
                .btnFiltro {
                    font-size: 0.75rem;
                }
            }
            @media (min-width: 1200px) {
                body {
                    padding-bottom: 0;
                }
            }
        </style>
    </head>

    <jsp:include page="gestionPartido"/>
    <jsp:include page="gestionCarritoCantidad"/>

    <body class="d-flex flex-column min-vh-100">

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
                        <a href="#" class="dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false" style="text-decoration:none;">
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

            <nav class="d-none d-xl-flex flex-column bg-dark sidebar" aria-label="Menú lateral">
                <a href="inicio.jsp" class="d-flex align-items-center p-3 text-decoration-none gap-2">
                    <img src="Imagenes/logoSinLetras.png" style="width:45px;" alt="Logo CBRONDA">
                    <span class="text-white fw-bold fs-5">CBRONDA</span>
                </a>
                <hr class="text-white mx-3 mt-0">
                <ul class="nav flex-column p-3">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link text-white"><i class="bi bi-house-fill me-2"></i>Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-trophy-fill me-2"></i>Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link text-white"><i class="bi bi-calendar-fill me-2"></i>Eventos</a></li>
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

            <div class="d-flex flex-column flex-grow-1" role="main">

                <div class="p-4 d-flex flex-column flex-xl-row justify-content-between" style="background-color:#152641;">
                    <h1 class="text-white mb-3">PARTIDOS</h1>
                    <div>
                        <form action="partidos.jsp" method="post">
                            <div class="d-flex gap-2 flex-wrap">
                                <button type="submit" name="categoria" value="Todos" class="btn btn-lg btnFiltro ${empty sessionScope.filtroCategoria || sessionScope.filtroCategoria == 'Todos' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Todos</button>
                                <button type="submit" name="categoria" value="Infantil" class="btn btn-lg btnFiltro ${sessionScope.filtroCategoria == 'Infantil' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Infantil</button>
                                <button type="submit" name="categoria" value="Cadete" class="btn btn-lg btnFiltro ${sessionScope.filtroCategoria == 'Cadete' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Cadete</button>
                                <button type="submit" name="categoria" value="Junior" class="btn btn-lg btnFiltro ${sessionScope.filtroCategoria == 'Junior' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Junior</button>
                                <button type="submit" name="categoria" value="Senior" class="btn btn-lg btnFiltro ${sessionScope.filtroCategoria == 'Senior' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Senior</button>
                            </div>
                        </form>
                    </div>
                </div>

                <%-- Pestañas --%>
                <div class="px-3 pt-3" style="background-color:#152641;">
                    <ul class="nav nav-tabs border-0" id="tabsPartidos">
                        <li class="nav-item">
                            <a class="nav-link active fw-bold" data-bs-toggle="tab" href="#proximos">
                                <i class="bi bi-calendar-event me-1"></i>Próximos
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white-50 fw-bold" data-bs-toggle="tab" href="#pasados">
                                <i class="bi bi-clock-history me-1"></i>Pasados
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="p-3 flex-grow-1 tab-content">

                    <%-- Pestaña Próximos --%>
                    <div class="tab-pane fade show active" id="proximos">
                        <c:set var="hayProximos" value="${!empty sessionScope.proximosSenior || !empty sessionScope.proximosJunior || !empty sessionScope.proximosCadete || !empty sessionScope.proximosInfantil}"/>
                        <c:choose>
                            <c:when test="${!hayProximos}">
                                <div class="text-center py-5">
                                    <i class="bi bi-calendar-x text-white-50" style="font-size:3rem;"></i>
                                    <p class="text-white-50 mt-3">No hay partidos próximos programados.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:if test="${!empty sessionScope.proximosSenior}">
                                    <h4 class="colorNaranja fw-bold mb-1">SENIOR</h4>
                                    <hr class="border-2 mb-3 linea">
                                    <div class="d-flex flex-column gap-2 mb-4">
                                        <c:forEach var="partido" items="${sessionScope.proximosSenior}">
                                            <div class="rounded-3 px-3 py-2 bg-white">
                                                <div class="d-flex align-items-center gap-3">
                                                    <div class="text-center" style="min-width:35px;">
                                                        <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.hora}" pattern="HH:mm"/></div>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-2 flex-grow-1">
                                                        <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                        <span class="small text-muted">VS</span>
                                                        <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                                    </div>
                                                    <c:if test="${not empty partido.lugar}">
                                                        <span class="small text-muted text-nowrap"><i class="bi bi-geo-alt me-1"></i>${partido.lugar}</span>
                                                    </c:if>
                                                    <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                        <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                            <i class="bi bi-pencil"></i>
                                                        </a>
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </c:if>
                                <c:if test="${!empty sessionScope.proximosJunior}">
                                    <h4 class="colorNaranja fw-bold mb-1">JUNIOR</h4>
                                    <hr class="border-2 mb-3 linea">
                                    <div class="d-flex flex-column gap-2 mb-4">
                                        <c:forEach var="partido" items="${sessionScope.proximosJunior}">
                                            <div class="rounded-3 px-3 py-2 bg-white">
                                                <div class="d-flex align-items-center gap-3">
                                                    <div class="text-center" style="min-width:35px;">
                                                        <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.hora}" pattern="HH:mm"/></div>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-2 flex-grow-1">
                                                        <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                        <span class="small text-muted">VS</span>
                                                        <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                                    </div>
                                                    <c:if test="${not empty partido.lugar}">
                                                        <span class="small text-muted text-nowrap"><i class="bi bi-geo-alt me-1"></i>${partido.lugar}</span>
                                                    </c:if>
                                                    <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                        <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                            <i class="bi bi-pencil"></i>
                                                        </a>
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </c:if>
                                <c:if test="${!empty sessionScope.proximosCadete}">
                                    <h4 class="colorNaranja fw-bold mb-1">CADETE</h4>
                                    <hr class="border-2 mb-3 linea">
                                    <div class="d-flex flex-column gap-2 mb-4">
                                        <c:forEach var="partido" items="${sessionScope.proximosCadete}">
                                            <div class="rounded-3 px-3 py-2 bg-white">
                                                <div class="d-flex align-items-center gap-3">
                                                    <div class="text-center" style="min-width:35px;">
                                                        <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.hora}" pattern="HH:mm"/></div>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-2 flex-grow-1">
                                                        <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                        <span class="small text-muted">VS</span>
                                                        <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                                    </div>
                                                    <c:if test="${not empty partido.lugar}">
                                                        <span class="small text-muted text-nowrap"><i class="bi bi-geo-alt me-1"></i>${partido.lugar}</span>
                                                    </c:if>
                                                    <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                        <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                            <i class="bi bi-pencil"></i>
                                                        </a>
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </c:if>
                                <c:if test="${!empty sessionScope.proximosInfantil}">
                                    <h4 class="colorNaranja fw-bold mb-1">INFANTIL</h4>
                                    <hr class="border-2 mb-3 linea">
                                    <div class="d-flex flex-column gap-2 mb-4">
                                        <c:forEach var="partido" items="${sessionScope.proximosInfantil}">
                                            <div class="rounded-3 px-3 py-2 bg-white">
                                                <div class="d-flex align-items-center gap-3">
                                                    <div class="text-center" style="min-width:35px;">
                                                        <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                                        <div class="small text-muted"><fmt:formatDate value="${partido.hora}" pattern="HH:mm"/></div>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-2 flex-grow-1">
                                                        <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                        <span class="small text-muted">VS</span>
                                                        <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                                    </div>
                                                    <c:if test="${not empty partido.lugar}">
                                                        <span class="small text-muted text-nowrap"><i class="bi bi-geo-alt me-1"></i>${partido.lugar}</span>
                                                    </c:if>
                                                    <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                        <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                            <i class="bi bi-pencil"></i>
                                                        </a>
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </c:if>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <%-- Pestaña Pasados --%>
                    <div class="tab-pane fade" id="pasados">

                        <div class="d-flex gap-3 mb-3 mt-1">
                            <span class="small text-white-50"><span class="badge bg-success">V</span> Victoria</span>
                            <span class="small text-white-50"><span class="badge bg-danger">D</span> Derrota</span>
                        </div>

                        <c:if test="${!empty sessionScope.partidosSenior}">
                            <h4 class="colorNaranja fw-bold mb-1">SENIOR</h4>
                            <hr class="border-2 mb-2 linea">
                            <div class="d-none d-sm-flex align-items-center gap-3 px-3 pb-1 small fw-semibold" style="color:rgba(255,255,255,0.35); border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:2px;">
                                <div style="min-width:35px;">Fecha</div>
                                <div class="flex-grow-1" style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px;">Partido</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px; min-width:60px;">Resultado</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:8px; min-width:40px;">V / D</div>
                                <div style="visibility:hidden; min-width:85px;">Ver resumen -></div>
                            </div>
                            <div class="d-flex flex-column gap-2 mb-4">
                                <c:forEach var="partido" items="${sessionScope.partidosSenior}">
                                    <div onclick="verResumen(${partido.idPartido})" class="rounded-3 px-3 py-2 bg-white d-block d-sm-none" style="cursor:pointer;">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="text-center" style="min-width:30px;">
                                                <div class="fw-bold text-dark small"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="text-muted" style="font-size:0.7rem;"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-1 flex-grow-1" style="min-width:0;">
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoLocal.nombre}</span>
                                                <span class="text-muted" style="font-size:0.7rem; flex-shrink:0;">VS</span>
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-dark small text-nowrap">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <c:choose>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:when>
                                                <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:otherwise><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:otherwise>
                                            </c:choose>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary ms-auto" aria-label="Editar partido" onclick="event.stopPropagation();">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="rounded-3 px-3 py-2 bg-white d-none d-sm-block">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="text-center" style="min-width:35px;">
                                                <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-2 flex-grow-1" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">
                                                <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                <span class="small text-muted">VS</span>
                                                <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-nowrap" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <div style="border-left:1px solid rgba(0,0,0,0.12); padding-left:8px;">
                                                <c:choose>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2">D</span></c:when>
                                                    <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:otherwise><span class="badge rounded-circle bg-danger p-2">D</span></c:otherwise>
                                                </c:choose>
                                            </div>
                                            <a href="javascript:void(0)" onclick="verResumen(${partido.idPartido})" class="colorNaranja small text-decoration-none text-nowrap" style="min-width:85px;">Ver resumen -></a>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>

                        <c:if test="${!empty sessionScope.partidosJunior}">
                            <h4 class="colorNaranja fw-bold mb-1">JUNIOR</h4>
                            <hr class="border-2 mb-2 linea">
                            <div class="d-none d-sm-flex align-items-center gap-3 px-3 pb-1 small fw-semibold" style="color:rgba(255,255,255,0.35); border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:2px;">
                                <div style="min-width:35px;">Fecha</div>
                                <div class="flex-grow-1" style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px;">Partido</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px; min-width:60px;">Resultado</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:8px; min-width:40px;">V / D</div>
                                <div style="visibility:hidden; min-width:85px;">Ver resumen -></div>
                            </div>
                            <div class="d-flex flex-column gap-2 mb-4">
                                <c:forEach var="partido" items="${sessionScope.partidosJunior}">
                                    <div onclick="verResumen(${partido.idPartido})" class="rounded-3 px-3 py-2 bg-white d-block d-sm-none" style="cursor:pointer;">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="text-center" style="min-width:30px;">
                                                <div class="fw-bold text-dark small"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="text-muted" style="font-size:0.7rem;"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-1 flex-grow-1" style="min-width:0;">
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoLocal.nombre}</span>
                                                <span class="text-muted" style="font-size:0.7rem; flex-shrink:0;">VS</span>
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-dark small text-nowrap">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <c:choose>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:when>
                                                <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:otherwise><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:otherwise>
                                            </c:choose>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary ms-auto" aria-label="Editar partido" onclick="event.stopPropagation();">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="rounded-3 px-3 py-2 bg-white d-none d-sm-block">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="text-center" style="min-width:35px;">
                                                <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-2 flex-grow-1" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">
                                                <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                <span class="small text-muted">VS</span>
                                                <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-nowrap" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <div style="border-left:1px solid rgba(0,0,0,0.12); padding-left:8px;">
                                                <c:choose>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2">D</span></c:when>
                                                    <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:otherwise><span class="badge rounded-circle bg-danger p-2">D</span></c:otherwise>
                                                </c:choose>
                                            </div>
                                            <a href="javascript:void(0)" onclick="verResumen(${partido.idPartido})" class="colorNaranja small text-decoration-none text-nowrap" style="min-width:85px;">Ver resumen -></a>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>

                        <c:if test="${!empty sessionScope.partidosCadete}">
                            <h4 class="colorNaranja fw-bold mb-1">CADETE</h4>
                            <hr class="border-2 mb-2 linea">
                            <div class="d-none d-sm-flex align-items-center gap-3 px-3 pb-1 small fw-semibold" style="color:rgba(255,255,255,0.35); border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:2px;">
                                <div style="min-width:35px;">Fecha</div>
                                <div class="flex-grow-1" style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px;">Partido</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px; min-width:60px;">Resultado</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:8px; min-width:40px;">V / D</div>
                                <div style="visibility:hidden; min-width:85px;">Ver resumen -></div>
                            </div>
                            <div class="d-flex flex-column gap-2 mb-4">
                                <c:forEach var="partido" items="${sessionScope.partidosCadete}">
                                    <div onclick="verResumen(${partido.idPartido})" class="rounded-3 px-3 py-2 bg-white d-block d-sm-none" style="cursor:pointer;">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="text-center" style="min-width:30px;">
                                                <div class="fw-bold text-dark small"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="text-muted" style="font-size:0.7rem;"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-1 flex-grow-1" style="min-width:0;">
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoLocal.nombre}</span>
                                                <span class="text-muted" style="font-size:0.7rem; flex-shrink:0;">VS</span>
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-dark small text-nowrap">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <c:choose>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:when>
                                                <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:otherwise><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:otherwise>
                                            </c:choose>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary ms-auto" aria-label="Editar partido" onclick="event.stopPropagation();">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="rounded-3 px-3 py-2 bg-white d-none d-sm-block">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="text-center" style="min-width:35px;">
                                                <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-2 flex-grow-1" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">
                                                <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                <span class="small text-muted">VS</span>
                                                <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-nowrap" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <div style="border-left:1px solid rgba(0,0,0,0.12); padding-left:8px;">
                                                <c:choose>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2">D</span></c:when>
                                                    <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:otherwise><span class="badge rounded-circle bg-danger p-2">D</span></c:otherwise>
                                                </c:choose>
                                            </div>
                                            <a href="javascript:void(0)" onclick="verResumen(${partido.idPartido})" class="colorNaranja small text-decoration-none text-nowrap" style="min-width:85px;">Ver resumen -></a>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>

                        <c:if test="${!empty sessionScope.partidosInfantil}">
                            <h4 class="colorNaranja fw-bold mb-1">INFANTIL</h4>
                            <hr class="border-2 mb-2 linea">
                            <div class="d-none d-sm-flex align-items-center gap-3 px-3 pb-1 small fw-semibold" style="color:rgba(255,255,255,0.35); border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:2px;">
                                <div style="min-width:35px;">Fecha</div>
                                <div class="flex-grow-1" style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px;">Partido</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:12px; min-width:60px;">Resultado</div>
                                <div style="border-left:1px solid rgba(255,255,255,0.12); padding-left:8px; min-width:40px;">V / D</div>
                                <div style="visibility:hidden; min-width:85px;">Ver resumen -></div>
                            </div>
                            <div class="d-flex flex-column gap-2 mb-4">
                                <c:forEach var="partido" items="${sessionScope.partidosInfantil}">
                                    <div onclick="verResumen(${partido.idPartido})" class="rounded-3 px-3 py-2 bg-white d-block d-sm-none" style="cursor:pointer;">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="text-center" style="min-width:30px;">
                                                <div class="fw-bold text-dark small"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="text-muted" style="font-size:0.7rem;"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-1 flex-grow-1" style="min-width:0;">
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoLocal.nombre}</span>
                                                <span class="text-muted" style="font-size:0.7rem; flex-shrink:0;">VS</span>
                                                <span class="fw-bold text-dark text-truncate small">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-dark small text-nowrap">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <c:choose>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:when>
                                                <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2" style="flex-shrink:0;">V</span></c:when>
                                                <c:otherwise><span class="badge rounded-circle bg-danger p-2" style="flex-shrink:0;">D</span></c:otherwise>
                                            </c:choose>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary ms-auto" aria-label="Editar partido" onclick="event.stopPropagation();">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="rounded-3 px-3 py-2 bg-white d-none d-sm-block">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="text-center" style="min-width:35px;">
                                                <div class="fw-bold"><fmt:formatDate value="${partido.fecha}" pattern="d"/></div>
                                                <div class="small text-muted"><fmt:formatDate value="${partido.fecha}" pattern="MMM"/></div>
                                            </div>
                                            <div class="d-flex align-items-center gap-2 flex-grow-1" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">
                                                <span class="fw-bold">${partido.idEquipoLocal.nombre}</span>
                                                <span class="small text-muted">VS</span>
                                                <span class="fw-bold">${partido.idEquipoVisitante.nombre}</span>
                                            </div>
                                            <span class="fw-bold text-nowrap" style="border-left:1px solid rgba(0,0,0,0.12); padding-left:12px;">${partido.resultadoLocal}-${partido.resultadoVisitante}</span>
                                            <div style="border-left:1px solid rgba(0,0,0,0.12); padding-left:8px;">
                                                <c:choose>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal > partido.resultadoVisitante}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:when test="${partido.idEquipoLocal.nombre == 'CB Ronda' && partido.resultadoLocal < partido.resultadoVisitante}"><span class="badge rounded-circle bg-danger p-2">D</span></c:when>
                                                    <c:when test="${partido.idEquipoVisitante.nombre == 'CB Ronda' && partido.resultadoVisitante > partido.resultadoLocal}"><span class="badge rounded-circle bg-success p-2">V</span></c:when>
                                                    <c:otherwise><span class="badge rounded-circle bg-danger p-2">D</span></c:otherwise>
                                                </c:choose>
                                            </div>
                                            <a href="javascript:void(0)" onclick="verResumen(${partido.idPartido})" class="colorNaranja small text-decoration-none text-nowrap" style="min-width:85px;">Ver resumen -></a>
                                            <c:if test="${not empty sessionScope.usuario && sessionScope.usuario.admin}">
                                                <a href="editarPartido?idPartido=${partido.idPartido}" class="btn btn-sm btn-outline-secondary" aria-label="Editar partido">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>
                    </div>
                </div>

                <div class="modal fade" id="modalResumen" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content" style="background-color:#1f3f6a; border: 1px solid #2d5a9e;">
                            <div class="modal-header border-0">
                                <h5 class="modal-title text-white">
                                    <i class="bi bi-file-text me-2 colorNaranja"></i>Resumen del partido
                                </h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                            </div>
                            <div class="modal-body" id="cuerpoResumen">
                            </div>
                            <div class="modal-footer border-0">
                                <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Cerrar</button>
                            </div>
                        </div>
                    </div>
                </div>

                <footer class="bg-dark text-white p-4 mt-auto">
                    <div class="d-flex flex-column flex-xl-row justify-content-between gap-4 text-center">
                        <div>
                            <p class="fw-bold">CBRONDA</p>
                            <p class="small text-white">Avda. Málaga 32<br>29400 Ronda<br>Teléfono: 630107234</p>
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

        <nav class="fixed-bottom bg-white p-1 d-xl-none" aria-label="Navegación inferior">
            <div class="d-none d-sm-block d-xl-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link fs-5">Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link active fs-5" aria-current="page">Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link fs-5">Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link fs-5">Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link fs-5">Perfil</a></li>
                </ul>
            </div>
            <div class="d-block d-sm-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link" aria-label="Inicio"><i class="bi bi-house-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link active" aria-current="page" aria-label="Partidos"><i class="bi bi-trophy-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link" aria-label="Eventos"><i class="bi bi-calendar-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link" aria-label="Tienda"><i class="bi bi-basket2-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link" aria-label="Perfil"><i class="bi bi-person-fill fs-2" aria-hidden="true"></i></a></li>
                </ul>
            </div>
        </nav>

        <script>
            function verResumen(idPartido) {
                $.ajax({
                    url: 'gestionResumen',
                    type: 'GET',
                    data: {id: idPartido},
                    dataType: 'json',
                    success: function (d) {
                        var html = '';
                        if (d.foto) {
                            var fotoSrc = d.foto.indexOf('.') !== -1 ? d.foto : d.foto + '.jpg';
                            html += '<img src="Imagenes/resumenes/' + fotoSrc + '" class="img-fluid rounded-3 mb-3 w-100" alt="Foto del partido">';
                        }
                        if (d.resumen) {
                            html += '<p class="text-white">' + d.resumen + '</p>';
                        }
                        if (!d.foto && !d.resumen) {
                            html = '<p class="text-white-50">No hay resumen disponible para este partido.</p>';
                        }
                        $('#cuerpoResumen').html(html);
                        new bootstrap.Modal(document.getElementById('modalResumen')).show();
                    }, error: function () {
                        $('#cuerpoResumen').html('<p class="text-white-50">Error al cargar el resumen.</p>');
                        new bootstrap.Modal(document.getElementById('modalResumen')).show();
                    }
                });
            }
        </script>

    </body>
</html>