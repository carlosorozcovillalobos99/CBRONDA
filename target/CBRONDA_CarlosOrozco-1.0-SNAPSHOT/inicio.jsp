<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Inicio</title>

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

            .caja {
                background: linear-gradient(180deg, #1f3f6a 0%, #152641 100%);
                border-radius: 0 0 24px 24px;
            }

            .fondoNaranja {
                background-color: #F5620F;
            }
            .colorNaranja {
                color: rgb(245, 142, 90);
            }
            .colorCategoria {
                background-color: #152641;
            }

            .posicionDer {
                position: relative;
                right: -20px;
            }
            .posicionIzq {
                position: relative;
                left: -20px;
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

            .tarjeta-Senior   {
                background-color: #7b9ec9;
            }
            .tarjeta-Junior   {
                background-color: #8ec98b;
            }
            .tarjeta-Cadete   {
                background-color: #c9a87b;
            }
            .tarjeta-Infantil {
                background-color: #c97b9e;
            }

            @media (max-width: 1199px) {
                body {
                    padding-top: 56px;
                }
                .caja {
                    border-radius: 0 !important;
                }
            }
            @media (min-width: 1200px) {
                body {
                    padding-bottom: 0;
                }
                .caja {
                    max-width: 350px;
                    min-height: 100%;
                }
            }
        </style>
    </head>

    <jsp:include page="gestionInicio"/>
    <jsp:include page="gestionCarritoCantidad"/>

    <body class="d-flex flex-column min-vh-100">

        <%-- Navbar móvil/tablet --%>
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

        <%-- Fila principal: sidebar + contenido --%>
        <div class="d-flex flex-row flex-grow-1">

            <%-- Sidebar PC --%>
            <nav class="d-none d-xl-flex flex-column bg-dark sidebar" aria-label="Menú lateral">
                <a href="inicio.jsp" class="d-flex align-items-center p-3 text-decoration-none gap-2">
                    <img src="Imagenes/logoSinLetras.png" style="width:45px;" alt="Logo CBRONDA">
                    <span class="text-white fw-bold fs-5">CBRONDA</span>
                </a>
                <hr class="text-white mx-3 mt-0">
                <ul class="nav flex-column p-3">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-house-fill me-2"></i>Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link text-white"><i class="bi bi-trophy-fill me-2"></i>Partidos</a></li>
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

            <%-- Contenido --%>
            <div class="d-flex flex-column flex-grow-1" role="main">

                <%-- PC --%>
                <div class="d-none d-xl-block flex-grow-1">
                    <%-- Hero PC: carrusel con texto superpuesto --%>
                    <div id="carouselFotosPC" class="carousel slide position-relative overflow-hidden" style="height:420px;" data-bs-ride="carousel" data-bs-interval="3500">
                        <div class="carousel-inner h-100">
                            <c:forEach begin="1" end="8" var="n" varStatus="st">
                                <div class="carousel-item h-100 ${st.first ? 'active' : ''}">
                                    <img src="Imagenes/resumenes/resumen${n}.jpg" class="d-block w-100 h-100" style="object-fit:cover;" alt="Foto ${n}">
                                </div>
                            </c:forEach>
                        </div>
                        <div class="position-absolute top-0 start-0 w-100 h-100"
                             style="background:linear-gradient(to bottom,rgba(21,38,65,0.88) 0%,rgba(21,38,65,0.3) 50%,transparent 100%);pointer-events:none;z-index:5;"></div>
                        <div class="position-absolute top-0 start-0 p-4" style="z-index:6;pointer-events:none;">
                            <h1 class="text-white mb-0">CLUB <span class="colorNaranja">BALONCESTO</span></h1>
                            <h1 class="text-white">RONDA</h1>
                            <p class="text-white-50 small mb-0">Toda la información de tu club en un solo lugar. Partidos, resultados, eventos y mucho más. ¡Vamos Ronda!</p>
                        </div>
                        <div class="carousel-indicators" style="z-index:10;">
                            <c:forEach begin="0" end="7" var="i">
                                <button type="button" data-bs-target="#carouselFotosPC" data-bs-slide-to="${i}"
                                        class="${i == 0 ? 'active' : ''}" aria-current="${i == 0 ? 'true' : 'false'}"></button>
                            </c:forEach>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#carouselFotosPC" data-bs-slide="prev" style="z-index:10;" aria-label="Anterior">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#carouselFotosPC" data-bs-slide="next" style="z-index:10;" aria-label="Siguiente">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        </button>
                    </div>

                    <%-- Próximos partidos PC --%>
                    <div class="flex-grow-1 p-4">
                        <h2 class="text-center fw-bold text-white mb-3">PRÓXIMOS PARTIDOS</h2>
                        <div class="row g-3">
                            <c:forEach var="partido" items="${sessionScope.listaProximosPartidos}">
                                <div class="col-6">
                                    <c:set var="clase" value="tarjeta-default"/>
                                    <c:if test="${partido.categoria == 'Senior'}"><c:set var="clase" value="tarjeta-Senior"/></c:if>
                                    <c:if test="${partido.categoria == 'Junior'}"><c:set var="clase" value="tarjeta-Junior"/></c:if>
                                    <c:if test="${partido.categoria == 'Cadete'}"><c:set var="clase" value="tarjeta-Cadete"/></c:if>
                                    <c:if test="${partido.categoria == 'Infantil'}"><c:set var="clase" value="tarjeta-Infantil"/></c:if>
                                    <div class="rounded-3 p-3 h-100 ${clase} text-center">
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <span class="small fw-bold">${partido.categoria}</span>
                                            <span class="small">
                                                <fmt:formatDate value="${partido.fecha}" pattern="EEE d MMM"/>
                                                · <fmt:formatDate value="${partido.hora}" pattern="HH:mm"/>h
                                            </span>
                                        </div>
                                        <h6 class="fw-bold my-2">${partido.idEquipoLocal.nombre} VS ${partido.idEquipoVisitante.nombre}</h6>
                                        <p class="small mb-0"><i class="bi bi-geo-alt-fill me-1"></i>${partido.lugar}</p>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>

                    <%-- Últimos resultados PC --%>
                    <div class="flex-grow-1 p-4">
                        <h2 class="text-center fw-bold text-white mb-3">ÚLTIMOS RESULTADOS</h2>
                        <div class="row g-3">
                            <c:forEach var="partido" items="${sessionScope.listaUltimosPartidos}">
                                <div class="col-6">
                                    <div class="rounded-3 p-3 bg-white d-flex justify-content-between align-items-center">
                                        <p class="small text-muted mb-0">${partido.categoria}</p>
                                        <h6 class="fw-bold mb-0">${partido.idEquipoLocal.nombre} ${partido.resultadoLocal} - ${partido.resultadoVisitante} ${partido.idEquipoVisitante.nombre}</h6>
                                        <c:choose>
                                            <c:when test="${partido.resultadoLocal > partido.resultadoVisitante}">
                                                <span class="badge bg-success">VICTORIA</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger">DERROTA</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>

                <%-- Móvil/tablet --%>
                <div class="d-xl-none d-flex flex-column">

                    <%-- Hero móvil: carrusel con texto superpuesto --%>
                    <div id="carouselFotosMobile" class="carousel slide position-relative overflow-hidden" style="height:340px;" data-bs-ride="carousel" data-bs-interval="3500">
                        <div class="carousel-inner h-100">
                            <c:forEach begin="1" end="8" var="n" varStatus="st">
                                <div class="carousel-item h-100 ${st.first ? 'active' : ''}">
                                    <img src="Imagenes/resumenes/resumen${n}.jpg" class="d-block w-100 h-100" style="object-fit:cover;" alt="Foto ${n}">
                                </div>
                            </c:forEach>
                        </div>
                        <div class="position-absolute top-0 start-0 w-100 h-100"
                             style="background:linear-gradient(to bottom,rgba(21,38,65,0.88) 0%,rgba(21,38,65,0.3) 50%,transparent 100%);pointer-events:none;z-index:5;"></div>
                        <div class="position-absolute top-0 start-0 p-3" style="z-index:6;pointer-events:none;">
                            <h1 class="text-white fs-3 mb-0">CLUB <span class="colorNaranja">BALONCESTO</span></h1>
                            <h1 class="text-white fs-3 mb-1">RONDA</h1>
                            <p class="text-white-50 small mb-0">Toda la información de tu club en un solo lugar. Partidos, resultados, eventos y mucho más. ¡Vamos Ronda!</p>
                        </div>
                        <div class="carousel-indicators" style="z-index:10;">
                            <c:forEach begin="0" end="7" var="i">
                                <button type="button" data-bs-target="#carouselFotosMobile" data-bs-slide-to="${i}"
                                        class="${i == 0 ? 'active' : ''}" aria-current="${i == 0 ? 'true' : 'false'}"></button>
                            </c:forEach>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#carouselFotosMobile" data-bs-slide="prev" style="z-index:10;" aria-label="Anterior">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#carouselFotosMobile" data-bs-slide="next" style="z-index:10;" aria-label="Siguiente">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        </button>
                    </div>

                    <%-- Próximos partidos carrusel --%>
                    <div class="p-4">
                        <h2 class="text-center fw-bold text-white">PRÓXIMOS PARTIDOS</h2>
                        <div id="carouselPartidos" class="carousel slide px-4" aria-label="Carrusel de próximos partidos">
                            <div class="carousel-inner">
                                <c:forEach var="partido" items="${sessionScope.listaProximosPartidos}" varStatus="status">
                                    <div class="carousel-item ${status.first ? 'active' : ''}">
                                        <div class="rounded-3 overflow-hidden">
                                            <div class="fondoNaranja px-3 py-2 d-flex justify-content-between align-items-center">
                                                <span class="small fw-bold"><i class="bi bi-calendar3 me-1"></i>Jornada ${partido.idJornada.numeroJornada}</span>
                                                <span class="small">
                                                    <fmt:formatDate value="${partido.fecha}" pattern="dd/MM/yyyy"/>
                                                    - <fmt:formatDate value="${partido.hora}" pattern="HH:mm"/>
                                                </span>
                                            </div>
                                            <div class="p-3" style="background-color:#1f3f6a;">
                                                <div class="d-flex justify-content-between align-items-center py-2">
                                                    <span class="text-white fw-bold text-center" style="width:40%">${partido.idEquipoLocal.nombre}</span>
                                                    <span class="colorNaranja fw-bold fs-4">VS</span>
                                                    <span class="text-white fw-bold text-center" style="width:40%">${partido.idEquipoVisitante.nombre}</span>
                                                </div>
                                                <hr class="border-secondary my-2">
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <p class="text-white-50 small mb-0"><i class="bi bi-geo-alt-fill me-1"></i>${partido.lugar}</p>
                                                    <span class="badge rounded-pill colorCategoria">${partido.categoria}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#carouselPartidos" data-bs-slide="prev" aria-label="Anterior">
                                <span class="carousel-control-prev-icon posicionIzq" aria-hidden="true"></span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#carouselPartidos" data-bs-slide="next" aria-label="Siguiente">
                                <span class="carousel-control-next-icon posicionDer" aria-hidden="true"></span>
                            </button>
                        </div>
                    </div>

                    <%-- Últimos partidos carrusel --%>
                    <div class="p-4">
                        <h2 class="text-center fw-bold text-white">ÚLTIMOS PARTIDOS</h2>
                        <div id="carouselUltimos" class="carousel slide px-4" aria-label="Carrusel de últimos partidos">
                            <div class="carousel-inner">
                                <c:forEach var="partido" items="${sessionScope.listaUltimosPartidos}" varStatus="status">
                                    <div class="carousel-item ${status.first ? 'active' : ''}">
                                        <div class="rounded-3 overflow-hidden">
                                            <div class="fondoNaranja px-3 py-2 d-flex justify-content-between align-items-center">
                                                <span class="small fw-bold"><i class="bi bi-calendar3 me-1"></i>Jornada ${partido.idJornada.numeroJornada}</span>
                                                <span class="small"><fmt:formatDate value="${partido.fecha}" pattern="dd/MM/yyyy"/></span>
                                            </div>
                                            <div class="p-3" style="background-color:#1f3f6a;">
                                                <div class="d-flex justify-content-between align-items-center py-2">
                                                    <span class="text-white fw-bold text-center" style="width:35%">${partido.idEquipoLocal.nombre}</span>
                                                    <span class="colorNaranja fw-bold fs-4">${partido.resultadoLocal} - ${partido.resultadoVisitante}</span>
                                                    <span class="text-white fw-bold text-center" style="width:35%">${partido.idEquipoVisitante.nombre}</span>
                                                </div>
                                                <hr class="border-secondary my-2">
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <p class="text-white-50 small mb-0"><i class="bi bi-geo-alt-fill me-1"></i>${partido.lugar}</p>
                                                    <span class="badge rounded-pill colorCategoria">${partido.categoria}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#carouselUltimos" data-bs-slide="prev" aria-label="Anterior">
                                <span class="carousel-control-prev-icon posicionIzq" aria-hidden="true"></span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#carouselUltimos" data-bs-slide="next" aria-label="Siguiente">
                                <span class="carousel-control-next-icon posicionDer" aria-hidden="true"></span>
                            </button>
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
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link active fs-5" aria-current="page">Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link fs-5">Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link fs-5">Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link fs-5">Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link fs-5">Perfil</a></li>
                </ul>
            </div>
            <div class="d-block d-sm-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link active" aria-current="page" aria-label="Inicio"><i class="bi bi-house-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link" aria-label="Partidos"><i class="bi bi-trophy-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link" aria-label="Eventos"><i class="bi bi-calendar-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link" aria-label="Tienda"><i class="bi bi-basket2-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link" aria-label="Perfil"><i class="bi bi-person-fill fs-2" aria-hidden="true"></i></a></li>
                </ul>
            </div>
        </nav>

    </body>
</html>