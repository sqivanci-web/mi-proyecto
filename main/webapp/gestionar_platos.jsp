<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Registro de Platos</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>

    <div class="container py-5">
        <div class="card shadow-sm border-0 mx-auto" style="max-width: 600px;">
            <div class="card-body p-4">
                <h3 class="fw-bold mb-4">Añadir Nuevo Plato/Bebida</h3>
                
                <form action="PlatoController" method="post">
                    <div class="mb-3">
                        <label class="form-label">Nombre</label>
                        <input type="text" name="txtNom" class="form-control" placeholder="Ej: Tallarines Rojos" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Precio (S/)</label>
                        <input type="number" step="0.01" name="txtPre" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Link de Imagen (URL)</label>
                        <input type="text" name="txtImg" class="form-control" placeholder="https://..." required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Categoría</label>
                        <select name="txtCat" class="form-select">
                            <option>Entradas</option>
                            <option>Segundos</option>
                            <option>Bebidas</option>
                            <option>Postres</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2 mt-3">Guardar en la Carta</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>