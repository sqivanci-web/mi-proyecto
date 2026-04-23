<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Usuario, models.Pedido, dao.UsuarioDAO, dao.PedidoDAO, java.util.List"%>
<%
    // 1. VALIDACIÓN DE SESIÓN
    Usuario u = (Usuario) session.getAttribute("usuarioLogueado");
    if(u == null) { response.sendRedirect("login.jsp"); return; }
    
    String rol = u.getRol(); 
    
    // 2. CARGA DE DATOS CENTRALIZADA
    List<Usuario> listaUsuarios = null;
    List<Pedido> listaVentas = null; // Para Admin/Cajero
    List<Pedido> pedidosCliente = null; // Para el Historial del Cliente

    try {
        PedidoDAO pdao = new PedidoDAO();
        if(rol.equals("ADMIN") || rol.equals("CAJERO")) {
            listaUsuarios = new UsuarioDAO().listarUsuarios();
            listaVentas = pdao.listarTodos();
        } else if(rol.equals("CLIENTE")) {
            // CONEXIÓN: Cargamos los pedidos reales de este cliente desde MySQL
            pedidosCliente = pdao.listarPorUsuario(u.getIdUsuario());
        }
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Gourmet | Panel de <%= rol %></title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>
    
    <div class="container py-4">
        <div class="row">
            <div class="col-lg-3">
                <div class="card border-0 shadow-sm p-4 text-center mb-4 rounded-4 bg-white">
                    <div class="mb-3">
                        <img src="img/user_default.png" class="rounded-circle img-thumbnail" width="100">
                    </div>
                    <h5 class="fw-bold mb-0"><%= u.getNombre() %></h5>
                    <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-2 small mt-2">
                        Perfil <%= rol %>
                    </span>
                    <hr class="my-4 text-light">
                    <div class="text-start">
                        <p class="small text-muted mb-1 text-uppercase fw-bold">DNI</p>
                        <p class="small mb-3"><%= u.getDni() %></p>
                        <p class="small text-muted mb-1 text-uppercase fw-bold">Dirección</p>
                        <p class="small mb-0"><%= u.getDireccion() %></p>
                    </div>
                    <a href="editar_perfil.jsp" class="btn btn-dark w-100 mt-4 rounded-pill fw-bold">EDITAR DATOS</a>
                </div>
            </div>

            <div class="col-lg-9">
                
                <% if(rol.equals("ADMIN") || rol.equals("CAJERO")) { %>
                    <div class="card border-0 shadow-sm p-4 rounded-4 bg-white mb-4">
                        <h5 class="fw-bold mb-4">Panel de Control de Ventas</h5>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-light">
                                    <tr class="small">
                                        <th>ID</th>
                                        <th>Cliente</th>
                                        <th>Total</th>
                                        <th>Estado</th>
                                        <th>Acción</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if(listaVentas != null) { for(Pedido v : listaVentas) { %>
                                    <tr>
                                        <td>#<%= v.getIdPedido() %></td>
                                        <td><%= v.getNombreCliente() %></td>
                                        <td class="fw-bold text-success">S/ <%= v.getTotal() %></td>
                                        <td><span class="badge bg-warning"><%= v.getEstado() %></span></td>
                                        <td><button class="btn btn-sm btn-outline-dark">Detalle</button></td>
                                    </tr>
                                    <% } } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                <% } else { %>
                    
                    <div class="row g-4">
                        <div class="col-md-6">
                            <div class="card border-0 shadow-sm p-4 rounded-4 h-100 bg-white">
                                <h6 class="fw-bold text-uppercase text-secondary small mb-4">Carrito / Pedido Actual</h6>
                                <% 
                                    List<models.Plato> car = (List<models.Plato>) session.getAttribute("carrito");
                                    if(car != null && !car.isEmpty()) { 
                                %>
                                    <p class="text-muted small">Tienes productos pendientes de pago.</p>
                                    <a href="boleta.jsp" class="btn btn-warning text-white w-100 py-3 rounded-pill fw-bold mt-auto">FINALIZAR PAGO</a>
                                <% } else { %>
                                    <div class="py-5 text-center">
                                        <i class="bi bi-cart-x display-1 text-light"></i>
                                        <p class="mt-2 text-muted small">No tienes productos en el carrito.</p>
                                    </div>
                                <% } %>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="card border-0 shadow-sm p-4 rounded-4 h-100 bg-white">
                                <h6 class="fw-bold text-uppercase text-secondary small mb-4">Mis Compras (Historial)</h6>
                                
                                <% if(pedidosCliente != null && !pedidosCliente.isEmpty()) { %>
                                    <div class="table-responsive">
                                        <table class="table table-borderless align-middle">
                                            <tbody>
                                                <% for(Pedido p : pedidosCliente) { %>
                                                <tr class="border-bottom">
                                                    <td>
                                                        <p class="mb-0 x-small text-muted"><%= p.getFecha() %></p>
                                                        <span class="fw-bold small">Pedido #00<%= p.getIdPedido() %></span>
                                                    </td>
                                                    <td class="text-end">
                                                        <span class="badge bg-light text-dark border x-small"><%= p.getEstado() %></span>
                                                        <p class="mb-0 fw-bold text-success small">S/ <%= p.getTotal() %></p>
                                                    </td>
                                                </tr>
                                                <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                <% } else { %>
                                    <div class="py-5 text-center">
                                        <i class="bi bi-bag-x display-1 text-light"></i>
                                        <p class="mt-2 text-muted small">Aún no has realizado ninguna compra.</p>
                                    </div>
                                <% } %>
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="card border-0 shadow-sm p-4 rounded-4 bg-white mt-2">
                                <h6 class="fw-bold text-uppercase text-secondary small mb-4">Mesas Reservadas</h6>
                                <div class="py-4 text-center">
                                    <i class="bi bi-calendar2-x text-light fs-1"></i>
                                    <p class="mt-2 text-muted small text-uppercase">Sin reservaciones</p>
                                </div>
                                <a href="reservas.jsp" class="btn btn-outline-primary w-100 py-2 rounded-pill fw-bold">NUEVA RESERVA</a>
                            </div>
                        </div>
                    </div>
                <% } %>

            </div>
        </div>
    </div>

    <%@include file="layout/footer.jsp" %>
</body>
</html>