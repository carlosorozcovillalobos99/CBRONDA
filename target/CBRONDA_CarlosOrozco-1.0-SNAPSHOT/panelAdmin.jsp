<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Panel Admin</title>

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

            /* Colores de marca */
            .naranja       {
                color: #F5620F;
            }
            .fondoNaranja {
                background-color: #F5620F;
                border-color: #F5620F;
            }

            /* Barra lateral escritorio */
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

            /* Nav pills móvil */
            .nav-pills .nav-link {
                color: #6c757d;
            }
            .nav-pills .nav-link.active {
                background-color: transparent;
                color: #F5620F;
            }

            /* Acordeón oscuro */
            .accordion-button {
                background-color: #212529 !important;
                color: white !important;
                box-shadow: none !important;
            }
            .accordion-item {
                background-color: #212529;
                border: 1px solid rgba(108, 117, 125, 0.5) !important;
            }
            .accordion-body {
                background-color: #212529;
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

    <jsp:include page="gestionPanelAdmin"/>

    <c:if test="${empty sessionScope.usuario || !sessionScope.usuario.admin}">
        <c:redirect url="inicio.jsp"/>
    </c:if>

    <body class="d-flex flex-column min-vh-100">

        <%-- Navbar móvil --%>
        <nav id="navbarTop" class="d-xl-none navbar fixed-top px-3 py-2" aria-label="Navegación principal">
            <a href="inicio.jsp" class="d-flex align-items-center text-decoration-none gap-2">
                <img src="Imagenes/logoSinLetras.png" style="width:32px;" alt="Logo CBRONDA">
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

            <%-- Sidebar escritorio --%>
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
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link text-white"><i class="bi bi-basket2-fill me-2"></i>Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-person-fill me-2"></i>Perfil</a></li>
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

            <%-- Contenido principal --%>
            <div class="d-flex flex-column flex-grow-1">

                <div class="px-4 pt-4 pb-2">
                    <h1 class="text-white">Panel de administración</h1>
                    <p class="text-white-50 small">Bienvenido, ${sessionScope.usuario.nombre}.</p>
                </div>

                <%-- Mensajes de estado --%>
                <c:if test="${not empty sessionScope.mensajeAdmin}">
                    <div class="mx-4">
                        <c:choose>
                            <c:when test="${sessionScope.mensajeAdmin == 'jornadaPasada'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Jornada pasada correctamente.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'ultimaJornada'}">
                                <div class="alert alert-warning"><i class="bi bi-exclamation-circle me-2"></i>No hay más jornadas disponibles.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'inscripcionAceptada'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Inscripción aceptada correctamente.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'inscripcionRechazada'}">
                                <div class="alert alert-info"><i class="bi bi-info-circle me-2"></i>Inscripción rechazada.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'jugadorBaja'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Jugador dado de baja correctamente.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'camposObligatorios'}">
                                <div class="alert alert-warning"><i class="bi bi-exclamation-circle me-2"></i>Debes rellenar todos los campos de cada partido antes de pasar la jornada.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'productoEditado'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Producto actualizado correctamente.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'productoEliminado'}">
                                <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>Producto eliminado correctamente.</div>
                            </c:when>
                            <c:when test="${sessionScope.mensajeAdmin == 'productoConPedidos'}">
                                <div class="alert alert-warning"><i class="bi bi-exclamation-circle me-2"></i>No se puede eliminar este producto porque tiene pedidos asociados.</div>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-danger"><i class="bi bi-x-circle me-2"></i>Ha ocurrido un error.</div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <c:remove var="mensajeAdmin" scope="session"/>
                </c:if>

                <%-- Acordeón de secciones --%>
                <div class="p-4 flex-grow-1">
                    <div class="accordion" id="panelAcordeon">

                        <%-- Sección: Jugadores --%>
                        <div class="accordion-item mb-3">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed fw-medium" type="button"
                                        data-bs-toggle="collapse" data-bs-target="#seccionJugadores"
                                        aria-expanded="false" aria-controls="seccionJugadores">
                                    <i class="bi bi-people-fill me-2 naranja"></i>Jugadores
                                </button>
                            </h2>
                            <div id="seccionJugadores" class="accordion-collapse collapse" data-bs-parent="#panelAcordeon">
                                <div class="accordion-body">
                                    <form action="panelAdmin.jsp" method="post" class="mb-3">
                                        <div class="d-flex gap-2 flex-wrap">
                                            <button type="submit" name="categoriaJugador" value="Todos"
                                                    class="btn btn-sm ${empty sessionScope.filtroCategoriaJugador || sessionScope.filtroCategoriaJugador == 'Todos' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Todos</button>
                                            <button type="submit" name="categoriaJugador" value="Senior"
                                                    class="btn btn-sm ${sessionScope.filtroCategoriaJugador == 'Senior'   ? 'fondoNaranja text-white' : 'btn-outline-light'}">Senior</button>
                                            <button type="submit" name="categoriaJugador" value="Junior"
                                                    class="btn btn-sm ${sessionScope.filtroCategoriaJugador == 'Junior'   ? 'fondoNaranja text-white' : 'btn-outline-light'}">Junior</button>
                                            <button type="submit" name="categoriaJugador" value="Cadete"
                                                    class="btn btn-sm ${sessionScope.filtroCategoriaJugador == 'Cadete'   ? 'fondoNaranja text-white' : 'btn-outline-light'}">Cadete</button>
                                            <button type="submit" name="categoriaJugador" value="Infantil"
                                                    class="btn btn-sm ${sessionScope.filtroCategoriaJugador == 'Infantil' ? 'fondoNaranja text-white' : 'btn-outline-light'}">Infantil</button>
                                        </div>
                                    </form>
                                    <input type="text" id="buscadorJugadores" class="form-control mb-3"
                                           placeholder="Buscar jugador..." style="max-width:300px;" aria-label="Buscar jugador">
                                    <c:choose>
                                        <c:when test="${empty sessionScope.listaJugadores}">
                                            <p class="text-white-50">No hay jugadores en esta categoría.</p>
                                        </c:when>
                                        <c:otherwise>
                                            <div id="listaJugadores" class="d-flex flex-column gap-2">
                                                <c:forEach var="jugador" items="${sessionScope.listaJugadores}">
                                                    <div class="jugadorFila d-flex align-items-center gap-3 bg-secondary bg-opacity-10 rounded-2 p-2">
                                                        <img src="${pageContext.request.contextPath}/Imagenes/jugadores/${jugador.foto}.png"
                                                             class="rounded-circle flex-shrink-0" style="width:45px;height:45px;object-fit:cover;"
                                                             alt="Foto de ${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}">
                                                        <div class="flex-grow-1">
                                                            <p class="text-white mb-0 fw-bold">${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}</p>
                                                            <p class="text-white-50 small mb-0">${jugador.categoria}</p>
                                                        </div>
                                                        <a href="verJugador?idJugador=${jugador.idJugador}" class="btn btn-sm btn-outline-light">
                                                            <i class="bi bi-eye me-1"></i>Ver
                                                        </a>
                                                        <button type="button" class="btn btn-sm btn-outline-danger"
                                                                onclick="abrirBajaJugador('${jugador.idJugador}', '${jugador.idUsuario.nombre} ${jugador.idUsuario.apellido1}')">
                                                            Dar de baja
                                                        </button>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <%-- Sección: Inscripciones --%>
                        <div class="accordion-item mb-3">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed fw-medium" type="button"
                                        data-bs-toggle="collapse" data-bs-target="#seccionInscripciones"
                                        aria-expanded="false" aria-controls="seccionInscripciones">
                                    <i class="bi bi-person-check-fill me-2 naranja"></i>Inscripciones pendientes
                                </button>
                            </h2>
                            <div id="seccionInscripciones" class="accordion-collapse collapse" data-bs-parent="#panelAcordeon">
                                <div class="accordion-body">
                                    <c:choose>
                                        <c:when test="${empty sessionScope.listaInscripciones}">
                                            <p class="text-white-50">No hay inscripciones pendientes.</p>
                                        </c:when>
                                        <c:otherwise>
                                            <input type="text" id="buscadorInscripciones" class="form-control mb-3"
                                                   placeholder="Buscar inscripción..." style="max-width:300px;" aria-label="Buscar inscripción">
                                            <div id="listaInscripciones" class="d-flex flex-column gap-2">
                                                <c:forEach var="inscripcion" items="${sessionScope.listaInscripciones}">
                                                    <div class="inscripcionFila d-flex align-items-center gap-3 bg-secondary bg-opacity-10 rounded-2 p-2">
                                                        <img src="${pageContext.request.contextPath}/Imagenes/jugadores/${inscripcion.foto}.png"
                                                             class="rounded-circle flex-shrink-0" style="width:45px;height:45px;object-fit:cover;"
                                                             alt="Foto de ${inscripcion.idUsuario.nombre} ${inscripcion.idUsuario.apellido1}">
                                                        <div class="flex-grow-1">
                                                            <p class="text-white mb-0 fw-bold">${inscripcion.idUsuario.nombre} ${inscripcion.idUsuario.apellido1}</p>
                                                            <p class="text-white-50 small mb-0">
                                                                Fecha de nacimiento: <fmt:formatDate value="${inscripcion.fechaNacimiento}" pattern="dd/MM/yyyy"/>
                                                            </p>
                                                        </div>
                                                        <div class="d-flex gap-2">
                                                            <form action="gestionAceptarInscripcion" method="post">
                                                                <input type="hidden" name="idInscripcion" value="${inscripcion.idInscripcion}"/>
                                                                <button type="submit" class="btn btn-sm btn-success"><i class="bi bi-check-lg"></i></button>
                                                            </form>
                                                            <form action="gestionRechazarInscripcion" method="post">
                                                                <input type="hidden" name="idInscripcion" value="${inscripcion.idInscripcion}"/>
                                                                <button type="submit" class="btn btn-sm btn-danger"><i class="bi bi-x-lg"></i></button>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <%-- Sección: Pasar jornada --%>
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed fw-medium" type="button"
                                        data-bs-toggle="collapse" data-bs-target="#seccionJornada"
                                        aria-expanded="false" aria-controls="seccionJornada">
                                    <i class="bi bi-trophy-fill me-2 naranja"></i>Pasar jornada
                                </button>
                            </h2>
                            <div id="seccionJornada" class="accordion-collapse collapse" data-bs-parent="#panelAcordeon">
                                <div class="accordion-body">
                                    <c:choose>
                                        <c:when test="${empty sessionScope.jornadaActiva}">
                                            <p class="text-white-50">No hay jornada activa.</p>
                                        </c:when>
                                        <c:otherwise>
                                            <p class="text-white-50 small mb-3">Jornada activa: <span class="text-white fw-bold">${sessionScope.jornadaActiva.numeroJornada}</span></p>
                                            <form action="gestionPasarJornada" method="post" enctype="multipart/form-data">
                                                <div class="d-flex flex-column gap-3">
                                                    <c:forEach var="partido" items="${sessionScope.partidosJornada}">
                                                        <div class="bg-secondary bg-opacity-10 rounded-2 p-3">
                                                            <p class="text-white fw-bold mb-2">
                                                                ${partido.idEquipoLocal.nombre} vs ${partido.idEquipoVisitante.nombre}
                                                                <span class="badge bg-secondary ms-2">${partido.categoria}</span>
                                                            </p>
                                                            <div class="row g-2">
                                                                <div class="col-6 col-md-3">
                                                                    <label class="text-white-50 small">Resultado local</label>
                                                                    <input type="number" name="rl_${partido.idPartido}" class="form-control" min="0" placeholder="0" required>
                                                                </div>
                                                                <div class="col-6 col-md-3">
                                                                    <label class="text-white-50 small">Resultado visitante</label>
                                                                    <input type="number" name="rv_${partido.idPartido}" class="form-control" min="0" placeholder="0" required>
                                                                </div>
                                                                <div class="col-12 col-md-6">
                                                                    <label class="text-white-50 small">Resumen</label>
                                                                    <textarea name="resumen_${partido.idPartido}" class="form-control" rows="2" placeholder="Escribe el resumen..." required></textarea>
                                                                </div>
                                                                <div class="col-12">
                                                                    <label class="text-white-50 small">Foto del partido</label>
                                                                    <input type="file" name="foto_${partido.idPartido}" accept="image/*" class="form-control" required>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </c:forEach>
                                                </div>
                                                <button type="submit" class="btn fondoNaranja text-white mt-3 w-100"
                                                        onclick="return confirm('¿Pasar a la siguiente jornada?')">
                                                    <i class="bi bi-arrow-right-circle me-2"></i>Pasar jornada
                                                </button>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

                <%-- Pie de página --%>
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
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link fs-5">Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link fs-5">Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link active fs-5" aria-current="page">Perfil</a></li>
                </ul>
            </div>
            <div class="d-block d-sm-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link" aria-label="Inicio"><i class="bi bi-house-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link" aria-label="Partidos"><i class="bi bi-trophy-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link" aria-label="Eventos"><i class="bi bi-calendar-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link" aria-label="Tienda"><i class="bi bi-basket2-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link active" aria-current="page" aria-label="Perfil"><i class="bi bi-person-fill fs-2" aria-hidden="true"></i></a></li>
                </ul>
            </div>
        </nav>

        <%-- Modal: confirmar eliminar producto --%>
        <div class="modal fade" id="modalEliminarProducto" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content bg-dark border border-secondary">
                    <div class="modal-header border-0">
                        <h5 class="modal-title text-white"><i class="bi bi-trash me-2 text-danger"></i>Eliminar producto</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                    </div>
                    <div class="modal-body">
                        <p class="text-white mb-0">¿Estás seguro de que quieres eliminar <span id="nombreEliminarProducto" class="fw-bold"></span>? Esta acción no se puede deshacer.</p>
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

        <%-- Modal: confirmar baja de jugador --%>
        <div class="modal fade" id="modalBajaJugador" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content bg-dark border border-secondary">
                    <div class="modal-header border-0">
                        <h5 class="modal-title text-white"><i class="bi bi-person-x me-2 text-danger"></i>Dar de baja al jugador</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                    </div>
                    <div class="modal-body">
                        <p class="text-white mb-0">¿Estás seguro de que quieres dar de baja a <span id="nombreBajaJugador" class="fw-bold"></span>? Esta acción no se puede deshacer.</p>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Cancelar</button>
                        <form action="gestionDarBajaJugador" method="post">
                            <input type="hidden" id="bajaIdJugador" name="idJugador"/>
                            <button type="submit" class="btn btn-danger">Dar de baja</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script>
            setTimeout(function () {
                var alerta = document.querySelector('.alert');
                if (alerta) {
                    alerta.style.display = 'none';
                }
            }, 5000);

            $('#buscadorJugadores').on('input', function () {
                var busqueda = $(this).val().toLowerCase().trim();
                $('.jugadorFila').each(function () {
                    var nombre = $(this).find('.fw-bold').first().text().toLowerCase().trim();
                    $(this).toggleClass('d-none', !nombre.includes(busqueda));
                });
            });

            $('#buscadorInscripciones').on('input', function () {
                var busqueda = $(this).val().toLowerCase().trim();
                $('.inscripcionFila').each(function () {
                    var nombre = $(this).find('.fw-bold').first().text().toLowerCase().trim();
                    $(this).toggleClass('d-none', !nombre.includes(busqueda));
                });
            });

            function abrirBajaJugador(idJugador, nombre) {
                document.getElementById('bajaIdJugador').value = idJugador;
                document.getElementById('nombreBajaJugador').textContent = nombre;
                new bootstrap.Modal(document.getElementById('modalBajaJugador')).show();
            }

            function abrirEliminarProducto(idProducto, nombre) {
                document.getElementById('eliminarIdProducto').value = idProducto;
                document.getElementById('nombreEliminarProducto').textContent = nombre;
                new bootstrap.Modal(document.getElementById('modalEliminarProducto')).show();
            }

        </script>

    </body>
</html>
