<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CBRONDA</title>

        <!--Boostrap-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <!--iconos-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <!--jQuery-->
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
                max-width: 450px;
            }

            .sidebar .nav-link {
                font-size: 1.1rem;
                padding: 12px 16px;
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

            @media (min-width: 1200px) {
                body {
                    padding-bottom: 0;
                }
                .caja {
                    max-width: 50%;
                }
            }

        </style>
    </head>

    <c:if test="${!empty param.nombre}">
        <jsp:include page="gestionRegistro"/>
    </c:if>

    <c:if test="${empty sessionScope.emailDuplicado && !empty param.nombre}">
        <c:redirect url="login.jsp"/>
    </c:if>

    <%--Con este include hacemos que salga la cantidad al lado del carrito si estás logueado--%>
    <jsp:include page="gestionCarritoCantidad"/>

    <body class="d-flex flex-column min-vh-100">

        <div class="d-flex flex-row flex-grow-1">

            <%-- Menú lateral solo para PC (xl) --%>
            <nav class="d-none d-xl-flex flex-column bg-dark sidebar">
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
                        <c:if test="${not empty sessionScope.usuario}">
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
                        <c:if test="${empty sessionScope.jugador}">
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

            <%-- Columna derecha: contenido + footer --%>
            <div class="d-flex flex-column flex-grow-1">

                <%-- Contenido principal --%>
                <div class="d-flex flex-column flex-xl-row align-items-center flex-grow-1">

                    <%-- Formulario --%>
                    <div class="d-flex flex-column align-items-center flex-grow-1">
                        <img src="Imagenes/logoSinLetras.png" class="w-25 d-xl-none" alt="Logo del CBRONDA">
                        <h1 class="text-white display-2 d-xl-none">CBRONDA</h1>
                        <h3 class="fs-5 pb-3 d-xl-none">Club Baloncesto Ronda</h3>
                        <div class="caja p-5 rounded-3 w-75 w-xl-100 mt-5">
                            <%--Alert para cuando el email ya esté duplicado--%>
                            <c:if test="${!empty sessionScope.emailDuplicado}">
                                <div class="alert alert-danger alert-dismissible text-center small" role="alert">
                                    Este email ya está registrado.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:if>
                            <c:remove var="emailDuplicado" scope="session"/>
                            <h1 class="text-white text-center">REGISTRO</h1>
                            <form action="registro.jsp" method="post">
                                <div class="d-xl-flex justify-content-around">
                                    <div class="flex-grow-1 mx-2">
                                        <div class="p-2">
                                            <label for="nombre" class="text-white">Nombre</label>
                                            <input type="text" id="nombre" name="nombre" class="form-control" value="${param.nombre}">
                                        </div>
                                        <div class="p-2">
                                            <label for="apellido1" class="text-white">Primer apellido</label>
                                            <input type="text" id="apellido1" name="apellido1" class="form-control" value="${param.apellido1}">
                                        </div>
                                        <div class="p-2">
                                            <label for="apellido2" class="text-white">Segundo apellido</label>
                                            <input type="text" id="apellido2" name="apellido2" class="form-control" value="${param.apellido2}">
                                        </div>
                                    </div>
                                    <div class="flex-grow-1 mx-2">
                                        <div class="p-2">
                                            <label for="email" class="text-white">Email</label>
                                            <input type="text" id="email" name="email" class="form-control" value="${param.email}">
                                        </div>
                                        <div class="p-2">
                                            <label for="contra" class="text-white">Contraseña</label>
                                            <input type="password" id="contra" name="contra" class="form-control">
                                        </div>
                                        <div class="p-2">
                                            <label for="confiContra" class="text-white">Confirmar contraseña</label>
                                            <input type="password" id="confiContra" name="confiContra" class="form-control">
                                        </div>
                                    </div>
                                </div>
                                <div class="d-flex justify-content-center pt-5">
                                    <button class="btn w-75 fondoNaranja">CREAR CUENTA</button>
                                </div>
                            </form>

                            <div class="d-flex gap-2 justify-content-center pt-2 pb-5">
                                <span class="olvidar fs-6">¿Ya tienes cuenta?</span>
                                <a href="login.jsp" class="colorNaranja fs-6 text-decoration-none">Iniciar sesión</a>
                            </div>

                        </div>
                    </div>
                </div>

                <%-- Footer informativo --%>
                <footer class="bg-dark text-white p-4 mt-4">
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
                            <p class="fw-bold">Redes Sociales</p>
                            <div class="d-flex gap-3 justify-content-center">
                                <i class="bi bi-instagram fs-4"></i>
                                <i class="bi bi-facebook fs-4"></i>
                                <i class="bi bi-twitter-x fs-4"></i>
                                <i class="bi bi-youtube fs-4"></i>
                            </div>
                        </div>
                        <div class="small">
                            <p>© CBRONDA<br>
                                Política de privacidad · Aviso Legal</p>
                        </div>
                    </div>
                </footer>

            </div>
        </div>

        <%-- Nav fijo abajo para móvil y tablet (oculto en xl) --%>
        <nav class="fixed-bottom bg-white p-1 d-xl-none" aria-label="Navegación inferior">
            <div class="d-none d-sm-block d-xl-none">
                <ul class="nav nav-pills justify-content-around">
                    <li class="nav-item"><a href="inicio.jsp" class="nav-link fs-5">Inicio</a></li>
                    <li class="nav-item"><a href="partidos.jsp" class="nav-link fs-5">Partidos</a></li>
                    <li class="nav-item"><a href="eventos.jsp" class="nav-link fs-5">Eventos</a></li>
                    <li class="nav-item"><a href="tienda.jsp" class="nav-link fs-5">Tienda</a></li>
                    <li class="nav-item"><a href="perfil.jsp" class="nav-link fs-5">Perfil</a></li>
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
            $(document).ready(function () {

                //Para coger el foco en nombre nada mas entrar
                $("#nombre").focus();

                $("form").submit(function (e) {

                    //Validación del formulario
                    $(".mensaje").remove();
                    let soloLetras = /^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/;

                    //El nombre no puede estar vacío
                    if ($("#nombre").val() === "") {
                        $("#nombre").after('<span class="mensaje text-danger small">El nombre no puede estar vacío.</span>');
                        e.preventDefault();
                        //El nombre no puede contener números
                    } else if (!soloLetras.test($("#nombre").val())) {
                        $("#nombre").after('<span class="mensaje text-danger small">El nombre no puede contener números.</span>');
                        e.preventDefault();
                    }

                    //El primer apellido no puede estar vacío
                    if ($("#apellido1").val() === "") {
                        $("#apellido1").after('<span class="mensaje text-danger small">El primer apellido no puede estar vacío.</span>');
                        e.preventDefault();
                        //El primer apellido no puede contener números
                    } else if (!soloLetras.test($("#apellido1").val())) {
                        $("#apellido1").after('<span class="mensaje text-danger small">El apellido no puede contener números.</span>');
                        e.preventDefault();
                    }

                    //El segundo apellido no puede estar vacío
                    if ($("#apellido2").val() === "") {
                        $("#apellido2").after('<span class="mensaje text-danger small">El segundo apellido no puede estar vacío.</span>');
                        e.preventDefault();
                        //El segundo apellido no puede contener números
                    } else if (!soloLetras.test($("#apellido2").val())) {
                        $("#apellido2").after('<span class="mensaje text-danger small">El apellido no puede contener números.</span>');
                        e.preventDefault();
                    }

                    //El email no puede estar vacío
                    if ($("#email").val() === "") {
                        $("#email").after('<span class="mensaje text-danger small">El email no puede estar vacío.</span>');
                        e.preventDefault();
                        //Que contenga @ y que acabe .com, .es y .org
                    } else if (!/@.+\.(com|es|org)$/.test($("#email").val())) {
                        $("#email").after('<span class="mensaje text-danger small">El email no es válido.</span>');
                        e.preventDefault();
                    }

                    //Las contraseñas no pueden estar vacías
                    if ($("#contra").val() === "") {
                        $("#contra").after('<span class="mensaje text-danger small">La contraseña no puede estar vacía.</span>');
                        e.preventDefault();
                    } else {
                        let contra = $("#contra").val();
                        let errores = [];

                        if (contra.length < 8)
                            errores.push("Mínimo 8 caracteres");
                        if (!/[A-ZÁÉÍÓÚ]/.test(contra))
                            errores.push("Al menos 1 mayúscula");
                        if (!/[a-záéíóú]/.test(contra))
                            errores.push("Al menos 1 minúscula");
                        if (!/[0-9]/.test(contra))
                            errores.push("Al menos 1 número");

                        if (errores.length > 0) {
                            errores.forEach(function (err) {
                                $("#contra").after('<span class="mensaje text-danger small d-block"> ' + err + '</span>');
                            });
                            e.preventDefault();
                        } else if ($("#contra").val() !== $("#confiContra").val()) {
                            $("#confiContra").after('<span class="mensaje text-danger small">Las contraseñas no coinciden.</span>');
                            e.preventDefault();
                        }
                    }
                });
            });
        </script>
    </body>
</html>
