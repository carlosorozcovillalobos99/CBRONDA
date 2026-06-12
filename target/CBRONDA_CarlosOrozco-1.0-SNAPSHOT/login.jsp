<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<fmt:setLocale value="${not empty sessionScope.idioma ? sessionScope.idioma : 'es'}"/>
<fmt:setBundle basename="messages"/>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/flag-icons@7.3.2/css/flag-icons.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.min.js"></script>

        <style>
            body {
                background-color: #152641;
                min-width: 375px;
                padding-bottom: 60px;
            }

            .sidebar {
                width: 200px;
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

            h3, span.olvidar {
                color: #6c757d;
            }
            .olvidar {
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }

            .caja {
                background-color: #1f3f6a;
                max-width: 550px;
                width: 100%;
            }

            .fondoNaranja {
                background-color: #F5620F;
            }
            .colorNaranja {
                color: #f5620f;
            }

            .nav-pills .nav-link {
                color: #6c757d;
            }
            .nav-pills .nav-link.active {
                background-color: transparent;
                color: #F5620F;
            }

            .selectorIdioma a {
                display: inline-flex;
                text-decoration: none;
            }
            .selectorIdioma .fi {
                width: 28px;
                height: 28px;
                border-radius: 50%;
                border: 2px solid transparent;
                opacity: 0.45;
                transition: opacity 0.2s, border-color 0.2s;
                background-size: cover;
                background-position: center;
                flex-shrink: 0;
            }
            .selectorIdioma .fi:hover {
                opacity: 0.8;
            }
            .selectorIdioma .fi.activo {
                opacity: 1;
                border-color: #F5620F;
            }

            @media (min-width: 1200px) {
                body {
                    padding-bottom: 0;
                }
            }
            @media (max-width: 1199px) {
                body {
                    padding-bottom: 60px;
                }
            }
        </style>
    </head>

    <c:if test="${!empty param.email}">
        <jsp:include page="gestionLogin"/>
    </c:if>

    <c:if test="${!empty sessionScope.usuario}">
        <c:redirect url="inicio.jsp"/>
    </c:if>

    <jsp:include page="gestionCarritoCantidad"/>

    <body class="d-flex flex-column min-vh-100">

        <div class="d-flex flex-row flex-grow-1">

            <%-- Sidebar PC --%>
            <nav class="d-none d-xl-flex flex-column bg-dark sidebar">
                <a href="inicio.jsp" class="d-flex align-items-center p-3 text-decoration-none gap-2">
                    <img src="Imagenes/logoSinLetras.png" style="width:45px;" alt="Logo CBRONDA">
                    <span class="text-white fw-bold fs-5">CBRONDA</span>
                </a>
                <hr class="text-white mx-3 mt-0">
                <ul class="nav flex-column p-3">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link text-white"><i class="bi bi-house-fill me-2"></i><fmt:message key="nav.inicio"/></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link text-white"><i class="bi bi-trophy-fill me-2"></i><fmt:message key="nav.partidos"/></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link text-white"><i class="bi bi-calendar-fill me-2"></i><fmt:message key="nav.eventos"/></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link text-white"><i class="bi bi-basket2-fill me-2"></i><fmt:message key="nav.tienda"/></a></li>
                    <c:if test="${not empty sessionScope.usuario}">
                        <li class="nav-item">
                            <a href="carrito.jsp" class="nav-link text-white d-flex align-items-center justify-content-between">
                                <span><i class="bi bi-cart3 me-2"></i><fmt:message key="nav.carrito"/></span>
                                <c:if test="${sessionScope.totalCarrito > 0}">
                                    <span class="badge rounded-pill fondoNaranja">${sessionScope.totalCarrito}</span>
                                </c:if>
                            </a>
                        </li>
                        <li class="nav-item"><a href="pedidos.jsp" class="nav-link text-white"><i class="bi bi-bag-fill me-2"></i><fmt:message key="nav.pedidos"/></a></li>
                    </c:if>
                    <c:if test="${empty sessionScope.jugador}">
                        <li class="nav-item">
                            <a href="${empty sessionScope.usuario ? 'login.jsp' : 'inscripcion.jsp'}" class="nav-link text-white">
                                <i class="bi bi-person-plus-fill me-2"></i><fmt:message key="nav.inscripcion"/>
                            </a>
                        </li>
                    </c:if>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link text-white"><i class="bi bi-person-fill me-2"></i><fmt:message key="nav.perfil"/></a></li>
                    <li class="nav-item mt-auto">
                        <hr class="text-white mx-0">
                        <c:choose>
                            <c:when test="${empty sessionScope.usuario}">
                                <a href="login.jsp" class="nav-link text-white active" aria-current="page"><i class="bi bi-box-arrow-in-right me-2"></i><fmt:message key="nav.iniciarSesion"/></a>
                            </c:when>
                            <c:otherwise>
                                <a href="cerrarSesion" class="nav-link text-danger"><i class="bi bi-box-arrow-right me-2"></i><fmt:message key="nav.cerrarSesion"/></a>
                            </c:otherwise>
                        </c:choose>
                    </li>
                </ul>
            </nav>

            <%-- Contenido --%>
            <div class="d-flex flex-column flex-grow-1">

                <%-- Breadcrumb + selector de idioma --%>
                <div class="p-4 d-flex align-items-center justify-content-between">
                    <nav aria-label="Ruta de navegación">
                        <ol class="breadcrumb mb-0">
                            <c:choose>
                                <c:when test="${not empty sessionScope.paginaOrigen}">
                                    <li class="breadcrumb-item">
                                        <a href="${sessionScope.paginaOrigen}" class="text-white-50 text-decoration-none">
                                            <i class="bi bi-basket2-fill me-1"></i><fmt:message key="breadcrumb.tienda"/>
                                        </a>
                                    </li>
                                </c:when>
                                <c:otherwise>
                                    <li class="breadcrumb-item">
                                        <a href="inicio.jsp" class="text-white-50 text-decoration-none">
                                            <i class="bi bi-house-fill me-1"></i><fmt:message key="breadcrumb.inicio"/>
                                        </a>
                                    </li>
                                </c:otherwise>
                            </c:choose>
                            <li class="breadcrumb-item active colorNaranja">
                                <i class="bi bi-person-fill me-1"></i><fmt:message key="breadcrumb.login"/>
                            </li>
                        </ol>
                    </nav>
                    <div class="selectorIdioma d-flex align-items-center gap-2">
                        <a href="gestionIdioma?lang=es&origen=login.jsp" title="Español">
                            <span class="fi fi-es fis ${sessionScope.idioma == 'es' || empty sessionScope.idioma ? 'activo' : ''}"></span>
                        </a>
                        <a href="gestionIdioma?lang=en&origen=login.jsp" title="English">
                            <span class="fi fi-gb fis ${sessionScope.idioma == 'en' ? 'activo' : ''}"></span>
                        </a>
                        <a href="gestionIdioma?lang=fr&origen=login.jsp" title="Français">
                            <span class="fi fi-fr fis ${sessionScope.idioma == 'fr' ? 'activo' : ''}"></span>
                        </a>
                        <a href="gestionIdioma?lang=pl&origen=login.jsp" title="Polski">
                            <span class="fi fi-pl fis ${sessionScope.idioma == 'pl' ? 'activo' : ''}"></span>
                        </a>
                    </div>
                </div>

                <%-- Formulario centrado --%>
                <div class="d-flex flex-column align-items-center justify-content-center flex-grow-1 px-3 pb-4">
                    <img src="Imagenes/logoSinLetras.png" class="w-25 d-xl-none mb-2" alt="Logo del CBRONDA">
                    <h1 class="text-white display-2 d-xl-none">CBRONDA</h1>
                    <h3 class="fs-5 pb-3 d-xl-none"><fmt:message key="login.subtitle"/></h3>
                    <div class="caja p-4 rounded-3">

                        <h1 class="text-white text-center"><fmt:message key="login.title"/></h1>
                        <form id="formLogin" action="login.jsp" method="post">
                            <div class="p-2">
                                <label for="email" class="text-white"><fmt:message key="login.email"/></label>
                                <input type="text" id="email" name="email" class="form-control">
                            </div>
                            <div class="p-2">
                                <label for="contra" class="text-white"><fmt:message key="login.password"/></label>
                                <input type="password" id="contra" name="contra" class="form-control">
                            </div>
                            <c:if test="${!empty param.email && !empty param.contra && empty sessionScope.usuario}">
                                <div class="d-flex align-items-center gap-2 bg-danger bg-opacity-25 border border-danger rounded-2 px-3 py-2 mt-3">
                                    <i class="bi bi-exclamation-circle-fill text-danger"></i>
                                    <span class="text-danger small"><fmt:message key="login.error"/></span>
                                </div>
                            </c:if>
                            <div class="d-flex justify-content-center pt-4">
                                <button class="btn w-75 fondoNaranja text-white"><fmt:message key="login.btn"/></button>
                            </div>
                        </form>
                        <div class="d-flex gap-2 justify-content-center pt-2 pb-5">
                            <span class="olvidar fs-6"><fmt:message key="login.olvidar"/></span>
                            <span class="colorNaranja fs-6"><fmt:message key="login.recuperar"/></span>
                        </div>
                        <form action="registro.jsp" method="post">
                            <button class="btn btn-info w-100"><fmt:message key="login.registro"/></button>
                        </form>
                    </div>
                </div>

                <%-- Footer --%>
                <footer class="bg-dark text-white p-4 mt-auto">
                    <div class="d-flex flex-column flex-xl-row justify-content-between gap-4 text-center">
                        <div>
                            <p class="fw-bold">CBRONDA</p>
                            <p class="small text-white">
                                Avda. Málaga 32<br>
                                29400 Ronda<br>
                                Teléfono: 630107234
                            </p>
                        </div>
                        <div>
                            <p class="fw-bold"><fmt:message key="footer.redes"/></p>
                            <div class="d-flex gap-3 justify-content-center">
                                <i class="bi bi-instagram fs-4"></i>
                                <i class="bi bi-facebook fs-4"></i>
                                <i class="bi bi-twitter-x fs-4"></i>
                                <i class="bi bi-youtube fs-4"></i>
                            </div>
                        </div>
                        <div class="small">
                            <p>© CBRONDA<br><fmt:message key="footer.privacidad"/></p>
                        </div>
                    </div>
                </footer>

            </div>
        </div>

        <%-- Nav fijo móvil/tablet --%>
        <nav class="fixed-bottom bg-white p-1 d-xl-none" aria-label="Navegación inferior">
            <div class="d-none d-sm-block d-xl-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link fs-5"><fmt:message key="nav.inicio"/></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link fs-5"><fmt:message key="nav.partidos"/></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link fs-5"><fmt:message key="nav.eventos"/></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link fs-5"><fmt:message key="nav.tienda"/></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link fs-5"><fmt:message key="nav.perfil"/></a></li>
                </ul>
            </div>
            <div class="d-block d-sm-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link" aria-label="Inicio"><i class="bi bi-house-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link" aria-label="Partidos"><i class="bi bi-trophy-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link" aria-label="Eventos"><i class="bi bi-calendar-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link" aria-label="Tienda"><i class="bi bi-basket2-fill fs-2" aria-hidden="true"></i></a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link" aria-label="Perfil"><i class="bi bi-person-fill fs-2" aria-hidden="true"></i></a></li>
                </ul>
            </div>
        </nav>

        <script>
            var msgEmailVacio = '<fmt:message key="js.emailVacio"/>';
            var msgEmailInvalido = '<fmt:message key="js.emailInvalido"/>';
            var msgContraVacio = '<fmt:message key="js.contraVacio"/>';

            $(document).ready(function () {
                $("#email").focus();
                $("#formLogin").submit(function (e) {
                    $(".mensaje").remove();
                    if ($("#email").val() === "") {
                        $("#email").after('<span class="mensaje text-danger small">' + msgEmailVacio + '</span>');
                        e.preventDefault();
                    } else if (!/@.+\.(com|es|org)$/.test($("#email").val())) {
                        $("#email").after('<span class="mensaje text-danger small">' + msgEmailInvalido + '</span>');
                        e.preventDefault();
                    }
                    if ($("#contra").val() === "") {
                        $("#contra").after('<span class="mensaje text-danger small">' + msgContraVacio + '</span>');
                        e.preventDefault();
                    }
                });
            });
        </script>

    </body>
</html>
