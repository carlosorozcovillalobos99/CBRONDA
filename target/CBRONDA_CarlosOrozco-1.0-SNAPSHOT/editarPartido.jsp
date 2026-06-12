<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Editar partido</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

        <style>
            body {
                background-color: #1f3f6a;
                min-width: 375px;
                padding-bottom: 60px;
            }
            .sidebar { width: 200px; flex-shrink: 0; }
            .sidebar .nav-link { font-size: 1.1rem; padding: 12px 16px; }
            .sidebar .nav-link.active {
                color: #F5620F;
                border-left: 3px solid #F5620F;
                background-color: rgba(245, 98, 15, 0.1);
            }
            .fondoNaranja { background-color: #F5620F; }
            .colorNaranja { color: #F5620F; }
            #navbarTop { background-color: #152641; }
            #navbarTop img { width: 32px; }
            .nav-pills .nav-link { color: #6c757d; }
            .nav-pills .nav-link.active { background-color: transparent; color: #F5620F; }
            @media (max-width: 1199px) { body { padding-top: 56px; } }
            @media (min-width: 1200px) { body { padding-bottom: 0; } }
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
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-trophy-fill me-2"></i>Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link text-white"><i class="bi bi-calendar-fill me-2"></i>Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link text-white"><i class="bi bi-basket2-fill me-2"></i>Tienda</a></li>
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
                            <a href="partidos.jsp" class="text-white-50 text-decoration-none">
                                <i class="bi bi-trophy-fill me-1"></i>Partidos
                            </a>
                        </li>
                        <li class="breadcrumb-item active colorNaranja">Editar partido</li>
                    </ol>
                    <h1 class="text-white mb-1">
                        ${sessionScope.partidoEditar.idEquipoLocal.nombre}
                        <span class="text-white-50 fs-4">vs</span>
                        ${sessionScope.partidoEditar.idEquipoVisitante.nombre}
                    </h1>
                    <span class="badge fondoNaranja">${sessionScope.partidoEditar.categoria}</span>
                </div>

                <%-- Formulario --%>
                <div class="p-4 flex-grow-1">
                    <div class="bg-dark rounded-3 border border-secondary p-4" style="max-width:600px;">

                        <c:choose>
                            <c:when test="${empty sessionScope.partidoEditar.resultadoLocal}">

                                <%-- PRÓXIMO: editar fecha, hora, lugar --%>
                                <h5 class="text-white mb-4"><i class="bi bi-calendar-event me-2 colorNaranja"></i>Editar partido próximo</h5>
                                <form action="editarPartido" method="post">
                                    <input type="hidden" name="idPartido" value="${sessionScope.partidoEditar.idPartido}"/>

                                    <div class="row g-3 mb-3">
                                        <div class="col-12 col-md-6">
                                            <label for="fecha" class="text-white-50 small">Fecha</label>
                                            <input type="date" id="fecha" name="fecha" class="form-control"
                                                   value="<fmt:formatDate value="${sessionScope.partidoEditar.fecha}" pattern="yyyy-MM-dd"/>"
                                                   min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>" required>
                                        </div>
                                        <div class="col-12 col-md-6">
                                            <label for="hora" class="text-white-50 small">Hora</label>
                                            <input type="time" id="hora" name="hora" class="form-control"
                                                   value="<fmt:formatDate value="${sessionScope.partidoEditar.hora}" pattern="HH:mm"/>" required>
                                        </div>
                                    </div>

                                    <div class="mb-4">
                                        <label for="lugar" class="text-white-50 small">Lugar</label>
                                        <input type="text" id="lugar" name="lugar" class="form-control"
                                               value="${sessionScope.partidoEditar.lugar}" required>
                                    </div>

                                    <div class="d-flex gap-3">
                                        <a href="partidos.jsp" class="btn btn-outline-light w-50">Cancelar</a>
                                        <button type="submit" class="btn fondoNaranja text-white w-50">
                                            <i class="bi bi-check-lg me-1"></i>Guardar cambios
                                        </button>
                                    </div>
                                </form>

                            </c:when>
                            <c:otherwise>

                                <%-- PASADO: editar resultado + resumen --%>
                                <h5 class="text-white mb-4"><i class="bi bi-clock-history me-2 colorNaranja"></i>Editar partido pasado</h5>
                                <form action="editarPartido" method="post" enctype="multipart/form-data">
                                    <input type="hidden" name="idPartido" value="${sessionScope.partidoEditar.idPartido}"/>

                                    <h6 class="text-white-50 mb-2">Resultado</h6>
                                    <div class="row g-3 mb-4">
                                        <div class="col-6">
                                            <label for="resultadoLocal" class="text-white-50 small">${sessionScope.partidoEditar.idEquipoLocal.nombre}</label>
                                            <input type="number" id="resultadoLocal" name="resultadoLocal" class="form-control"
                                                   value="${sessionScope.partidoEditar.resultadoLocal}" min="0" required>
                                        </div>
                                        <div class="col-6">
                                            <label for="resultadoVisitante" class="text-white-50 small">${sessionScope.partidoEditar.idEquipoVisitante.nombre}</label>
                                            <input type="number" id="resultadoVisitante" name="resultadoVisitante" class="form-control"
                                                   value="${sessionScope.partidoEditar.resultadoVisitante}" min="0" required>
                                        </div>
                                    </div>

                                    <h6 class="text-white-50 mb-2">Resumen</h6>
                                    <div class="mb-3">
                                        <label for="resumen" class="text-white-50 small">Texto del resumen</label>
                                        <textarea id="resumen" name="resumen" class="form-control" rows="4">${sessionScope.resumenEditar.resumen}</textarea>
                                    </div>

                                    <div class="mb-4">
                                        <label for="fotoResumen" class="text-white-50 small">Foto del partido</label>
                                        <c:if test="${not empty sessionScope.resumenEditar.fotos}">
                                            <div class="mb-2">
                                                <img src="Imagenes/resumenes/${sessionScope.resumenEditar.fotos}"
                                                     class="img-fluid rounded-2" style="max-height:150px;"
                                                     alt="Foto actual del partido">
                                            </div>
                                        </c:if>
                                        <input type="file" id="fotoResumen" name="foto" accept="image/*" class="form-control">
                                        <div class="text-white-50 small mt-1">Deja vacío para mantener la foto actual.</div>
                                    </div>

                                    <div class="d-flex gap-3">
                                        <a href="partidos.jsp" class="btn btn-outline-light w-50">Cancelar</a>
                                        <button type="submit" class="btn fondoNaranja text-white w-50">
                                            <i class="bi bi-check-lg me-1"></i>Guardar cambios
                                        </button>
                                    </div>
                                </form>

                            </c:otherwise>
                        </c:choose>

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

    </body>
</html>
