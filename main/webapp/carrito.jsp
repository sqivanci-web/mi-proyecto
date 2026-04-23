<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Plato"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Tu Carrito de Menús | Gourmet</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>
    
    <div class="container my-5 shadow-sm p-4 bg-white rounded">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold m-0">Tu Carrito de Menús</h2>
            <a href="menu.jsp" class="btn btn-outline-secondary btn-sm px-3 rounded-2 shadow-sm text-decoration-none">
                <i class="bi bi-arrow-left"></i> Volver al Catálogo
            </a>
        </div>

        <%
            List<Plato> carritoActual = (List<Plato>) session.getAttribute("carrito");
            double subtotalGeneral = 0;
            
            if (carritoActual == null || carritoActual.isEmpty()) {
        %>
            <div class="text-center py-5">
                <i class="bi bi-cart-x fa-3x text-muted mb-3" style="font-size: 3rem;"></i>
                <p class="lead">El carrito está vacío. ¡Explora nuestro menú!</p>
            </div>
        <%
            } else {
        %>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead class="table-light">
                        <tr class="small fw-bold text-secondary">
                            <th>MENÚ</th>
                            <th class="text-center">CANTIDAD</th>
                            <th class="text-end">SUBTOTAL</th>
                            <th class="text-center">ACCIÓN</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Plato p : carritoActual) {
                            	subtotalGeneral += (p.getPrecio() * p.getCantidad());
                                
                                // LOGICA DE ICONOS POR CATEGORIA
                                String icono = "bi-egg-fried"; 
                                String color = "text-primary";
                                String cat = (p.getCategoria() != null) ? p.getCategoria().toLowerCase() : "";

                                if(cat.contains("entrada")) { icono = "bi-star-fill"; color = "text-dark"; }
                                else if(cat.contains("segundo")) { icono = "bi-fire"; color = "text-danger"; }
                                else if(cat.contains("postre")) { icono = "bi-cake2"; color = "text-warning"; }
                                else if(cat.contains("bebida")) { icono = "bi-water"; color = "text-info"; }
                        %>
                        <tr>
                            <td>
                                <div class="d-flex align-items-center">
                                    <div class="bg-light rounded p-2 me-3 d-flex align-items-center justify-content-center" style="width: 50px; height: 50px;">
                                        <i class="bi <%= icono %> <%= color %> fs-3"></i>
                                    </div>
                                    <div>
                                        <div class="fw-bold text-dark"><%= p.getNombre() %></div>
                                        <small class="text-muted">S/ <%= String.format("%.2f", p.getPrecio()) %> | <span class="text-uppercase"><%= p.getCategoria() %></span></small>
                                    </div>
                                </div>
                            </td>
                            <td class="text-center">
                                <div class="btn-group border rounded-pill bg-light">
                                    <a href="CarritoController?accion=disminuir&id=<%= p.getIdPlato() %>" class="btn btn-sm btn-light px-2 text-muted border-0"><i class="bi bi-dash-lg"></i></a>
                                    <span class="px-3 fw-bold my-auto small"><%= p.getCantidad() %></span>
                                    <a href="CarritoController?accion=agregar&id=<%= p.getIdPlato() %>&donde=carrito" class="btn btn-sm btn-light"><i class="bi bi-plus-lg"></i></a>
                                </div>
                            </td>
                            <td class="text-end fw-bold text-dark">
                                S/ <%= String.format("%.2f", p.getPrecio() * p.getCantidad()) %>
                            </td>
                            <td class="text-center">
                                <a href="CarritoController?accion=eliminar&id=<%= p.getIdPlato() %>" class="btn btn-link text-danger p-0">
                                    <i class="bi bi-trash3 fs-5"></i>
                                </a>
                            </td>
                        </tr>
                        <%
                            } // Fin del for
                        %>
                    </tbody>
                </table>

                <div class="row mt-4 justify-content-end">
                    <div class="col-md-4 text-end">
                        <h4 class="mb-3">Total: <span class="text-primary fw-bold">S/ <%= String.format("%.2f", subtotalGeneral) %></span></h4>
                        <a href="boleta.jsp" class="col-md-4 text-end btn btn-success w-100 py-3 fw-bold shadow-sm text-uppercase">Finalizar el Pedido <i class="bi bi-check-circle ms-1"></i></a>
         
                    </div>
                </div>
            </div>
        <%
            } 
        %>
    </div>
    <%@include file="layout/footer.jsp" %>
</body>
</html>