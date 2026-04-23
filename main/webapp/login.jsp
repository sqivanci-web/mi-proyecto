<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Iniciar Sesión | Gourmet</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>

    <div class="container py-5 mt-5">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card shadow border-0 p-4">
                    <h3 class="text-center fw-bold mb-4">Bienvenido</h3>
                    
                    <form action="LoginController" method="post">
                        <% if(request.getParameter("error") != null) { %>
                            <div class="alert alert-danger p-2 small text-center">Correo o clave incorrectos</div>
                        <% } %>
                        <% if(request.getParameter("reg") != null) { %>
                            <div class="alert alert-success p-2 small text-center">¡Registro exitoso!</div>
                        <% } %>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Correo electrónico</label>
                            <input type="email" name="txtCorreo" class="form-control" placeholder="nombre@ejemplo.com" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-bold">Contraseña</label>
                            <div class="input-group">
                                <input type="password" name="txtClave" id="passLogin" class="form-control" required>
                                <button class="btn btn-outline-secondary" type="button" onclick="toggleLogin()">
                                    <i id="iconLogin" class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 fw-bold py-2 shadow-sm">INGRESAR</button>
                    </form>

                    <hr>
                    <p class="text-center mb-0">¿No tienes cuenta? <a href="registro.jsp" class="fw-bold">Regístrate aquí</a></p>
                </div>
            </div>
        </div>
    </div>

    <script>
    function toggleLogin() {
        var x = document.getElementById("passLogin");
        var icon = document.getElementById("iconLogin");
        if (x.type === "password") {
            x.type = "text";
            icon.classList.replace("bi-eye", "bi-eye-slash");
        } else {
            x.type = "password";
            icon.classList.replace("bi-eye-slash", "bi-eye");
        }
    }
    </script>

    <%@include file="layout/footer.jsp" %>
</body>
</html>