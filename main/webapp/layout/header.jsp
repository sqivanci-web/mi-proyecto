<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Usuario"%>
<%@page import="models.Plato"%> 
<%@page import="java.util.List"%>

<%
    List<Plato> listaCarrito = (List<Plato>) session.getAttribute("carrito");
    int total = (listaCarrito != null) ? listaCarrito.size() : 0;
    Usuario user = (Usuario) session.getAttribute("usuarioLogueado");
%>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">🍽️ Gourmet</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link active" href="index.jsp">Inicio</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp#nosotros">Nosotros</a></li>
                <li class="nav-item"><a class="nav-link" href="menu.jsp">Menú</a></li>
                <li class="nav-item"><a class="nav-link" href="reservas.jsp">Reservas</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp#contacto">Contacto</a></li>
            </ul>
            
            <ul class="navbar-nav align-items-center">
                <li class="nav-item me-3">
                    <a href="CarritoController?accion=carrito" class="nav-link position-relative">
                        <i class="bi bi-cart3 h4 text-white"></i>
                        <% if(total > 0) { %>
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size: 0.65rem;">
                                <%= total %>
                            </span>
                        <% } %>
                    </a>
                </li>

                <% if(user != null) { %>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" id="dropdownUser" data-bs-toggle="dropdown">
                        <div class="bg-primary text-white rounded-circle d-inline-flex align-items-center justify-content-center me-2" style="width: 35px; height: 35px; font-weight: bold; border: 2px solid white;">
                            <%= user.getNombre().substring(0,1).toUpperCase() %>
                        </div>
                        <span><%= user.getNombre() %></span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow border-0">
                        <li><a class="dropdown-item" href="usuario.jsp"><i class="bi bi-pencil-square me-2 text-primary"></i> Mi Perfil </a></li>
                        <li><a class="dropdown-item" href="mis_pedidos.jsp"><i class="bi bi-bag-check me-2"></i> Mis Compras</a></li>
                        
                        <li><hr class="dropdown-divider"></li>

                        <%-- TUS VALIDACIONES ORIGINALES DE ROLES (NO SE TOCAN) --%>
                        <% if(user.getRol().equals("ADMIN")) { %>
                            <li><a class="dropdown-item fw-bold text-danger" href="admin_dashboard.jsp">💎 Panel Maestro</a></li>
                        <% } %>

                        <% if(user.getRol().equals("MOZO") || user.getRol().equals("ADMIN")) { %>
                            <li><a class="dropdown-item" href="pedidos.jsp">📋 Ver Pedidos</a></li>
                        <% } %>

                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="LogoutController"><i class="bi bi-box-arrow-right me-2"></i> Cerrar Sesión</a></li>
                    </ul>
                </li>
                <% } else { %>
                    <li class="nav-item">
                        <a class="btn btn-outline-primary rounded-pill px-4 text-white border-white" href="login.jsp">
                            <i class="bi bi-person-fill me-1"></i> Iniciar Sesión
                        </a>
                    </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>