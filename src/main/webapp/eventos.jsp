<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Eventos</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.min.js"></script>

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
            .colorCategoria {
                background-color: #152641;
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
            .pestanas .nav-link {
                color: rgba(255,255,255,0.5);
                border: none;
                border-bottom: 3px solid transparent;
                border-radius: 0;
                padding: 10px 20px;
                font-weight: 600;
            }
            .pestanas .nav-link:hover {
                color: rgba(255,255,255,0.8);
                border-bottom-color: rgba(245,98,15,0.4);
            }
            .pestanas .nav-link.active {
                color: #F5620F;
                border-bottom: 3px solid #F5620F;
                background-color: transparent;
            }
            @media (max-width: 1199px) {
                body {
                    padding-top: 56px;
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

    <jsp:include page="gestionEvento"/>
    <jsp:include page="gestionCarritoCantidad"/>

    <body class="d-flex flex-column min-vh-100">

        <nav id="navbarTop" class="d-xl-none navbar fixed-top px-3 py-2">
            <a href="inicio.jsp" class="d-flex align-items-center text-decoration-none gap-2">
                <img src="Imagenes/logoSinLetras.png" alt="Logo CBRONDA">
                <span class="fw-bold fs-5 text-white">CBRONDA</span>
            </a>
            <c:choose>
                <c:when test="${empty sessionScope.usuario}">
                    <a href="login.jsp" class="ms-auto">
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

            <nav class="d-none d-xl-flex flex-column bg-dark sidebar">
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

            <div class="d-flex flex-column flex-grow-1" role="main">

                <div class="p-4" style="background-color:#152641;">
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <h1 class="text-white mb-0">EVENTOS</h1>
                        <c:if test="${sessionScope.usuario.admin}">
                            <a href="crearEvento.jsp" class="btn fondoNaranja text-white">
                                <i class="bi bi-plus-circle me-1"></i> Crear evento
                            </a>
                        </c:if>
                    </div>
                    <form action="eventos.jsp" method="post" class="d-flex gap-3 flex-wrap align-items-end">
                        <div>
                            <label class="text-white small d-block mb-1">Tipo</label>
                            <select name="tipo" class="form-select form-select-sm" style="min-width:160px;">
                                <option value="Todos"   ${empty sessionScope.filtroTipo || sessionScope.filtroTipo == 'Todos'   ? 'selected' : ''}>Todos</option>
                                <option value="Entreno" ${sessionScope.filtroTipo == 'Entreno' ? 'selected' : ''}>Entreno</option>
                                <option value="Torneo"  ${sessionScope.filtroTipo == 'Torneo'  ? 'selected' : ''}>Torneo amistoso</option>
                            </select>
                        </div>
                        <c:if test="${empty sessionScope.jugador || sessionScope.usuario.admin}">
                            <div>
                                <label class="text-white small d-block mb-1">Categoría</label>
                                <select name="categoria" class="form-select form-select-sm" style="min-width:130px;">
                                    <option value="Todas"    ${empty sessionScope.filtroCategoria || sessionScope.filtroCategoria == 'Todas'    ? 'selected' : ''}>Todas</option>
                                    <option value="Senior"   ${sessionScope.filtroCategoria == 'Senior'   ? 'selected' : ''}>Senior</option>
                                    <option value="Junior"   ${sessionScope.filtroCategoria == 'Junior'   ? 'selected' : ''}>Junior</option>
                                    <option value="Cadete"   ${sessionScope.filtroCategoria == 'Cadete'   ? 'selected' : ''}>Cadete</option>
                                    <option value="Infantil" ${sessionScope.filtroCategoria == 'Infantil' ? 'selected' : ''}>Infantil</option>
                                </select>
                            </div>
                        </c:if>
                        <div class="align-self-end">
                            <button type="submit" class="btn btn-sm fondoNaranja text-white">Filtrar</button>
                        </div>
                    </form>
                </div>

                <div class="p-4 flex-grow-1">
                    <c:if test="${not empty sessionScope.jugador && !sessionScope.usuario.admin}">
                        <h3 class="text-white">${sessionScope.usuario.nombre} ${sessionScope.usuario.apellido1} ${sessionScope.usuario.apellido2} - Categoría: ${sessionScope.jugador.categoria}</h3>
                    </c:if>

                    <%-- Mensajes --%>
                    <c:if test="${not empty sessionScope.mensajeEvento}">
                        <c:choose>
                            <c:when test="${sessionScope.mensajeEvento == 'eliminado'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Evento eliminado correctamente.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeEvento == 'editado'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Evento editado correctamente.</div>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-danger"><i class="bi bi-x-circle me-2"></i>Error al procesar el evento.</div>
                            </c:otherwise>
                        </c:choose>
                        <c:remove var="mensajeEvento" scope="session"/>
                    </c:if>

                    <ul class="nav pestanas mb-3">
                        <li class="nav-item">
                            <a class="nav-link active" data-bs-toggle="tab" href="#activos">
                                <i class="bi bi-calendar-check me-1"></i> Próximos
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" data-bs-toggle="tab" href="#pasados">
                                <i class="bi bi-clock-history me-1"></i> Pasados
                            </a>
                        </li>
                    </ul>

                    <div class="tab-content">

                        <%-- Próximos --%>
                        <div class="tab-pane fade show active" id="activos">
                            <c:forEach var="evento" items="${sessionScope.listaEventosProximos}">
                                    <div class="rounded-3 p-3 d-flex flex-column flex-sm-row justify-content-between align-items-sm-center mb-3 gap-2"
                                         style="background: linear-gradient(135deg, #ffffff 70%, #fde8dc 100%);">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="text-center" style="min-width:35px;">
                                                <span class="fw-bold">
                                                    <c:choose>
                                                        <c:when test="${evento.tipo == 'Torneo'}">Torneo amistoso</c:when>
                                                        <c:otherwise>${evento.tipo}</c:otherwise>
                                                    </c:choose>
                                                </span><br>
                                                <span class="text-muted small"><fmt:formatDate value="${evento.fecha}" pattern="dd MMM"/></span>
                                            </div>
                                            <div>
                                                <span class="fw-bold">${evento.lugar}</span><br>
                                                <span class="text-muted small"><fmt:formatDate value="${evento.hora}" pattern="HH:mm"/></span>
                                            </div>
                                            <span class="badge rounded-pill colorCategoria">${evento.categoria}</span>
                                        </div>
                                        <div class="d-flex gap-2 align-items-center">
                                            <c:choose>
                                                <c:when test="${sessionScope.usuario.admin == true}">
                                                    <button class="btn btn-sm btn-outline-success" disabled>Sí asisto</button>
                                                    <button class="btn btn-sm btn-outline-danger" disabled>No puedo</button>
                                                </c:when>
                                                <c:when test="${not empty sessionScope.jugador}">
                                                    <c:set var="miVoto" value="${sessionScope.votosJugador[evento.idEvento]}"/>
                                                    <form action="gestionVotarEvento" method="post" class="d-flex gap-2">
                                                        <input type="hidden" name="idEvento" value="${evento.idEvento}"/>
                                                        <button type="submit" name="voto" value="Presente"
                                                                class="btn btn-sm ${miVoto == 'Presente' ? 'btn-success' : 'btn-outline-success'}">
                                                            <c:if test="${miVoto == 'Presente'}"><i class="bi bi-check-lg me-1"></i></c:if>Sí asisto
                                                        </button>
                                                        <button type="submit" name="voto" value="Ausente"
                                                                class="btn btn-sm ${miVoto == 'Ausente' ? 'btn-danger' : 'btn-outline-danger'}">
                                                            <c:if test="${miVoto == 'Ausente'}"><i class="bi bi-x-lg me-1"></i></c:if>No puedo
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                </c:otherwise>
                                            </c:choose>
                                            <c:if test="${sessionScope.usuario.admin}">
                                                <div class="dropdown">
                                                    <button class="btn btn-sm btn-outline-secondary" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <a class="dropdown-item" href="gestionDetalleEvento?idEvento=${evento.idEvento}">
                                                                <i class="bi bi-people me-2"></i>Ver asistencia
                                                            </a>
                                                        </li>
                                                        <li><hr class="dropdown-divider"></li>
                                                        <li>
                                                            <a class="dropdown-item" href="javascript:void(0)"
                                                               onclick="abrirEditar('${evento.idEvento}', '${evento.tipo}', '${evento.categoria}', '${evento.lugar}', '<fmt:formatDate value="${evento.fecha}" pattern="yyyy-MM-dd"/>', '<fmt:formatDate value="${evento.hora}" pattern="HH:mm"/>')">
                                                                <i class="bi bi-pencil me-2"></i>Editar
                                                            </a>
                                                        </li>
                                                        <li>
                                                            <button type="button" class="dropdown-item text-danger" onclick="abrirEliminar('${evento.idEvento}')">
                                                                <i class="bi bi-trash me-2"></i>Eliminar
                                                            </button>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </c:if>
                                        </div>
                                    </div>
                            </c:forEach>
                        </div>

                        <%-- Pasados --%>
                        <div class="tab-pane fade" id="pasados">
                            <c:forEach var="evento" items="${sessionScope.listaEventosPasados}">
                                    <div class="rounded-3 p-3 d-flex flex-column flex-sm-row justify-content-between align-items-sm-center mb-3 gap-2"
                                         style="background: linear-gradient(135deg, #ffffff 70%, #fde8dc 100%);">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="text-center" style="min-width:35px;">
                                                <span class="fw-bold">
                                                    <c:choose>
                                                        <c:when test="${evento.tipo == 'Torneo'}">Torneo amistoso</c:when>
                                                        <c:otherwise>${evento.tipo}</c:otherwise>
                                                    </c:choose>
                                                </span><br>
                                                <span class="text-muted small"><fmt:formatDate value="${evento.fecha}" pattern="dd MMM"/></span>
                                            </div>
                                            <div>
                                                <span class="fw-bold">${evento.lugar}</span><br>
                                                <span class="text-muted small"><fmt:formatDate value="${evento.hora}" pattern="HH:mm"/></span>
                                            </div>
                                            <span class="badge rounded-pill colorCategoria">${evento.categoria}</span>
                                        </div>
                                        <c:if test="${sessionScope.usuario.admin}">
                                            <div class="dropdown">
                                                <button class="btn btn-sm btn-outline-secondary" data-bs-toggle="dropdown">
                                                    <i class="bi bi-three-dots-vertical"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end">
                                                    <li>
                                                        <a class="dropdown-item" href="gestionDetalleEvento?idEvento=${evento.idEvento}">
                                                            <i class="bi bi-people me-2"></i>Ver asistencia
                                                        </a>
                                                    </li>
                                                    <li><hr class="dropdown-divider"></li>
                                                    <li>
                                                        <a class="dropdown-item" href="javascript:void(0)"
                                                           onclick="abrirEditar('${evento.idEvento}', '${evento.tipo}', '${evento.categoria}', '${evento.lugar}', '<fmt:formatDate value="${evento.fecha}" pattern="yyyy-MM-dd"/>', '<fmt:formatDate value="${evento.hora}" pattern="HH:mm"/>')">
                                                            <i class="bi bi-pencil me-2"></i>Editar
                                                        </a>
                                                    </li>
                                                    <li>
                                                        <button type="button" class="dropdown-item text-danger" onclick="abrirEliminar('${evento.idEvento}')">
                                                            <i class="bi bi-trash me-2"></i>Eliminar
                                                        </button>
                                                    </li>
                                                </ul>
                                            </div>
                                        </c:if>
                                    </div>
                            </c:forEach>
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

        <%-- Modal eliminar evento --%>
        <div class="modal fade" id="modalEliminarEvento" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="background-color:#1f3f6a; border: 1px solid #2d5a9e;">
                    <div class="modal-header border-0">
                        <h5 class="modal-title text-white"><i class="bi bi-trash me-2 text-danger"></i>Eliminar evento</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <p class="text-white">¿Estás seguro de que quieres eliminar este evento? Esta acción no se puede deshacer.</p>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Cancelar</button>
                        <form id="formEliminarEvento" action="eliminarEvento" method="post">
                            <input type="hidden" id="eliminarIdEvento" name="idEvento"/>
                            <button type="submit" class="btn btn-danger">Eliminar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <%-- Modal editar evento --%>
        <div class="modal fade" id="modalEditarEvento" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="background-color:#1f3f6a; border: 1px solid #2d5a9e;">
                    <div class="modal-header border-0">
                        <h5 class="modal-title text-white"><i class="bi bi-pencil me-2 colorNaranja"></i>Editar evento</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="editarEvento" method="post">
                        <input type="hidden" id="modalIdEvento" name="idEvento"/>
                        <div class="modal-body">
                            <div class="row g-3">
                                <div class="col-12 col-md-6">
                                    <label class="text-white-50 small">Tipo</label>
                                    <select name="tipo" id="modalTipo" class="form-select">
                                        <option value="Entreno">Entreno</option>
                                        <option value="Torneo">Torneo amistoso</option>
                                    </select>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="text-white-50 small">Categoría</label>
                                    <select name="categoria" id="modalCategoria" class="form-select">
                                        <option value="Senior">Senior</option>
                                        <option value="Junior">Junior</option>
                                        <option value="Cadete">Cadete</option>
                                        <option value="Infantil">Infantil</option>
                                    </select>
                                </div>
                                <div class="col-12">
                                    <label class="text-white-50 small">Lugar</label>
                                    <input type="text" name="lugar" id="modalLugar" class="form-control">
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="text-white-50 small">Fecha</label>
                                    <input type="date" name="fecha" id="modalFecha" class="form-control">
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="text-white-50 small">Hora</label>
                                    <input type="time" name="hora" id="modalHora" class="form-control">
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer border-0">
                            <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn fondoNaranja text-white">Guardar cambios</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script>
            function abrirEditar(idEvento, tipo, categoria, lugar, fecha, hora) {
                document.getElementById('modalIdEvento').value = idEvento;
                document.getElementById('modalTipo').value = tipo;
                document.getElementById('modalCategoria').value = categoria;
                document.getElementById('modalLugar').value = lugar;
                document.getElementById('modalFecha').value = fecha;
                document.getElementById('modalHora').value = hora;
                new bootstrap.Modal(document.getElementById('modalEditarEvento')).show();
            }

            function abrirEliminar(idEvento) {
                document.getElementById('eliminarIdEvento').value = idEvento;
                new bootstrap.Modal(document.getElementById('modalEliminarEvento')).show();
            }

            setTimeout(function () {
                var alerta = document.querySelector('.alert');
                if (alerta) { alerta.style.display = 'none'; }
            }, 5000);
        </script>

    </body>
</html>