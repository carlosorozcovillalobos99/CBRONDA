<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA - Perfil</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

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
            #navbarTop {
                background-color: #152641;
            }
            #navbarTop img {
                width: 32px;
            }
            .fondoNaranja {
                background-color: #F5620F;
            }
            .colorNaranja {
                color: #F5620F;
            }
            .nav-pills .nav-link {
                color: #6c757d;
            }
            .nav-pills .nav-link.active {
                background-color: transparent;
                color: #F5620F;
            }
            .avatar {
                width: 90px;
                height: 90px;
                border-radius: 50%;
                object-fit: cover;
                border: 3px solid #F5620F;
                cursor: pointer;
            }
            .avatarPlaceholder {
                width: 90px;
                height: 90px;
                border-radius: 50%;
                background-color: #1f3f6a;
                border: 3px solid #F5620F;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 2.5rem;
                color: #F5620F;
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

            <%-- Contenido --%>
            <div class="d-flex flex-column flex-grow-1">

                <div class="px-4 pt-3">
                    <h1 class="text-white">MI PERFIL</h1>
                </div>

                <div class="p-4 flex-grow-1">
                    <c:choose>
                        <c:when test="${empty sessionScope.usuario}">
                            <div class="text-center py-5">
                                <i class="bi bi-person-x text-white-50" style="font-size:4rem;"></i>
                                <p class="text-white-50 mt-3">Debes iniciar sesión para ver tu perfil</p>
                                <a href="login.jsp" class="btn fondoNaranja text-white mt-2">Iniciar sesión</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="row g-4 justify-content-center">
                                <div class="col-12 col-lg-6">

                                    <%-- Cabecera perfil --%>
                                    <div class="bg-dark rounded-3 border border-secondary p-4 mb-4">
                                        <div class="d-flex align-items-center gap-3">
                                            <c:choose>
                                                <c:when test="${not empty sessionScope.jugador}">
                                                    <img src="${pageContext.request.contextPath}/Imagenes/jugadores/${sessionScope.jugador.foto}.png"
                                                         class="avatar" alt="Foto de perfil"
                                                         onclick="abrirFoto(this.src)">
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="avatarPlaceholder">
                                                        <i class="bi bi-person-fill"></i>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                            <div>
                                                <h4 class="text-white mb-1">
                                                    ${sessionScope.usuario.nombre}
                                                    ${sessionScope.usuario.apellido1}
                                                    <c:if test="${not empty sessionScope.usuario.apellido2}">
                                                        ${sessionScope.usuario.apellido2}
                                                    </c:if>
                                                </h4>
                                                <c:choose>
                                                    <c:when test="${sessionScope.usuario.admin}">
                                                        <span class="badge bg-danger">Administrador</span>
                                                    </c:when>
                                                    <c:when test="${not empty sessionScope.jugador}">
                                                        <span class="badge fondoNaranja">Jugador</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">Aficionado</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- Datos personales --%>
                                    <div class="bg-dark rounded-3 border border-secondary p-4 mb-4">
                                        <h5 class="text-white mb-3">
                                            <i class="bi bi-person-lines-fill me-2 colorNaranja"></i>Datos personales
                                        </h5>
                                        <div class="d-flex flex-column gap-2">
                                            <div class="d-flex justify-content-between border-bottom border-secondary pb-2">
                                                <span class="text-white-50">Nombre</span>
                                                <span class="text-white">${sessionScope.usuario.nombre}</span>
                                            </div>
                                            <div class="d-flex justify-content-between border-bottom border-secondary pb-2">
                                                <span class="text-white-50">Primer apellido</span>
                                                <span class="text-white">${sessionScope.usuario.apellido1}</span>
                                            </div>
                                            <c:if test="${not empty sessionScope.usuario.apellido2}">
                                                <div class="d-flex justify-content-between border-bottom border-secondary pb-2">
                                                    <span class="text-white-50">Segundo apellido</span>
                                                    <span class="text-white">${sessionScope.usuario.apellido2}</span>
                                                </div>
                                            </c:if>
                                            <div class="d-flex justify-content-between">
                                                <span class="text-white-50">Email</span>
                                                <span class="text-white">${sessionScope.usuario.email}</span>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- Datos jugador --%>
                                    <c:if test="${not empty sessionScope.jugador && !sessionScope.usuario.admin}">
                                        <div class="bg-dark rounded-3 border border-secondary p-4 mb-4">
                                            <h5 class="text-white mb-3">
                                                <i class="bi bi-dribbble me-2 colorNaranja"></i>Datos de jugador
                                            </h5>
                                            <div class="d-flex flex-column gap-2">
                                                <div class="d-flex justify-content-between">
                                                    <span class="text-white-50">Categoría</span>
                                                    <span class="text-white">${sessionScope.jugador.categoria}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </c:if>

                                    <%-- Botón panel admin --%>
                                    <c:if test="${sessionScope.usuario.admin}">
                                        <div class="bg-dark rounded-3 border border-secondary p-4 mb-4">
                                            <h5 class="text-white mb-3">
                                                <i class="bi bi-gear-fill me-2 colorNaranja"></i>Administración
                                            </h5>
                                            <a href="panelAdmin.jsp" class="btn bg-danger text-white w-100">
                                                <i class="bi bi-layout-dashboard me-2"></i>Ir al panel de administración
                                            </a>
                                        </div>
                                    </c:if>

                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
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

        <%-- Modal foto ampliada --%>
        <div class="modal fade" id="modalFoto" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content bg-dark border border-secondary">
                    <div class="modal-body text-center p-2">
                        <img src="" id="imgModal" class="img-fluid rounded" alt="Foto ampliada">
                    </div>
                </div>
            </div>
        </div>

        <script>
            function abrirFoto(src) {
                document.getElementById('imgModal').src = src;
                new bootstrap.Modal(document.getElementById('modalFoto')).show();
            }
        </script>

    </body>
</html>