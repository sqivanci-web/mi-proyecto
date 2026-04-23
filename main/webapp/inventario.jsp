<%@page import="models.Inventario"%>
<%@page import="dao.InventarioDAO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Inventario | Panel Maestro</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/head.jsp" %>

    <div class="container py-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold"><i class="bi bi-box-seam me-2"></i>Control de Inventario</h2>
            <span class="badge bg-dark px-3 py-2">Módulo de Insumos</span>
        </div>
        
        <div class="card shadow-sm border-0 p-4 mb-5">
            <h5 class="fw-bold text-muted mb-3">Registrar Entrada de Insumo</h5>
            <form action="InventarioController" method="post" class="row g-3">
                <div class="col-md-4">
                    <label class="form-label small fw-bold text-uppercase">Nombre del Insumo</label>
                    <input type="text" name="txtNom" class="form-control" placeholder="Ej: Arroz Extra" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-bold text-uppercase">Cantidad / Stock</label>
                    <input type="number" step="0.01" name="txtStock" class="form-control" placeholder="0.00" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-bold text-uppercase">U. Medida</label>
                    <select name="txtUni" class="form-select">
                        <option value="Kg">Kilogramos (Kg)</option>
                        <option value="Litros">Litros (L)</option>
                        <option value="Unidades">Unidades (Und)</option>
                        <option value="Sacos">Sacos</option>
                    </select>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <button type="submit" class="btn btn-primary w-100 shadow-sm">
                        <i class="bi bi-plus-lg"></i> Agregar
                    </button>
                </div>
            </form>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle bg-white shadow-sm rounded overflow-hidden">
                <thead class="table-dark">
                    <tr>
                        <th class="ps-4">ID</th>
                        <th>Descripción del Insumo</th>
                        <th>Stock Disponible</th>
                        <th>U. Medida</th>
                        <th class="text-center">Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    InventarioDAO dao = new InventarioDAO();
                                            List<Inventario> lista = dao.listarTodo();
                                            if(lista != null && !lista.isEmpty()) {
                                                for(Inventario ins : lista) {
                    %>
                    <tr>
                        <td class="ps-4 text-muted">#<%= ins.getIdInsumo() %></td>
                        <td class="fw-bold text-dark"><%= ins.getNombre() %></td>
                        <td><%= ins.getStock() %></td>
                        <td><span class="badge bg-light text-dark border"><%= ins.getUnidadMedida() %></span></td>
                        <td class="text-center">
                            <% if(ins.getStock() > 10) { %>
                                <span class="text-success"><i class="bi bi-check-circle-fill"></i> Abastecido</span>
                            <% } else { %>
                                <span class="text-danger fw-bold"><i class="bi bi-exclamation-triangle-fill"></i> Stock Bajo</span>
                            <% } %>
                        </td>
                    </tr>
                    <% 
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="5" class="text-center py-4 text-muted italic">No hay insumos registrados en el almacén.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <%@include file="layout/footer.jsp" %>
</body>
</html>