<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Registro | Gourmet</title>
    <%@include file="layout/head.jsp" %>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>
    
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow border-0 p-4">
                    <h2 class="text-center fw-bold mb-4">Crea tu Cuenta</h2>
                    
                    <form action="RegistroController" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Nombre Completo</label>
                            <input type="text" name="txtNombre" class="form-control" required placeholder="Ej: Juan Perez">
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">DNI</label>
                                <input type="text" name="txtDni" class="form-control" maxlength="8" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Teléfono</label>
                                <input type="text" name="txtTelefono" class="form-control" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Dirección de Entrega</label>
                            <input type="text" name="txtDireccion" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Correo Electrónico</label>
                            <input type="email" name="txtCorreo" class="form-control" required placeholder="correo@ejemplo.com">
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-bold">Contraseña</label>
                            <div class="input-group">
                                <input type="password" name="txtClave" id="passRegistro" class="form-control" required>
                                <button class="btn btn-outline-secondary" type="button" onclick="toggleRegistro()">
                                    <i id="iconoOjo" class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-success fw-bold py-3 text-uppercase shadow-sm">
                                Registrar y Comprar <i class="bi bi-cart-check ms-2"></i>
                            </button>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>

    <script>
        function toggleRegistro() {
            var input = document.getElementById("passRegistro");
            var icono = document.getElementById("iconoOjo");
            
            if (input.type === "password") {
                input.type = "text";
                icono.classList.replace("bi-eye", "bi-eye-slash");
            } else {
                input.type = "password";
                icono.classList.replace("bi-eye-slash", "bi-eye");
            }
        }
    </script>
    
    <%@include file="layout/footer.jsp" %>
</body>
</html>