<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Usuario"%>
<%@page import="models.Plato"%>
<%@page import="java.util.List"%>
<%
    List<Plato> lista = (List<Plato>) request.getAttribute("listaPlatos");
    if (lista == null) {
        response.sendRedirect("PlatoController");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Nuestra Carta | Gourmet</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>

    <div class="container py-5">
        
        <div class="text-center mb-5">
            <h1 class="display-4 fw-bold mb-3">
                <i class="bi bi-egg-fried me-2 text-warning"></i>
                Nuestra Carta
                <i class="bi bi-cup-straw ms-2 text-danger"></i>
            </h1>
            <p class="fst-italic text-muted border-top border-bottom d-inline-block px-4 py-1">
                Sabor tradicional en cada bocado
            </p>
            
            <div class="mt-4 text-center">
                <div class="btn-group shadow-sm">
                    <button onclick="filtrar('todos')" class="btn btn-outline-dark px-4">Ver Todo</button>
                    <button onclick="filtrar('entradas')" class="btn btn-dark px-4">Entradas</button>
                    <button onclick="filtrar('segundos')" class="btn btn-danger px-4">Segundos</button>
                    <button onclick="filtrar('postres')" class="btn btn-warning px-4">Postres</button>
                    <button onclick="filtrar('bebidas')" class="btn btn-info text-white px-4">Bebidas</button>
                </div>
            </div>
        </div> <div class="categoria-bloque" id="cat-entradas">
            <h2 class="p-3 bg-white shadow-sm rounded border-start border-dark border-5 mb-4 fw-bold text-dark">
                <i class="bi bi-star-fill me-2"></i> ENTRADAS
            </h2>
            <div class="row g-4 mb-5">
                <% for(Plato p : lista) { 
                    if(p.getCategoria().equalsIgnoreCase("Entradas")) {
                        request.setAttribute("p", p); %>
                        <jsp:include page="layout/platoCard.jsp" />
                <% } } %>
            </div>
        </div>

        <div class="categoria-bloque" id="cat-segundos">
            <h2 class="p-3 bg-white shadow-sm rounded border-start border-danger border-5 mb-4 fw-bold text-danger">
                <i class="bi bi-fire me-2"></i> SEGUNDOS
            </h2>
            <div class="row g-4 mb-5">
                <% for(Plato p : lista) { 
                    if(p.getCategoria().equalsIgnoreCase("Segundos")) {
                        request.setAttribute("p", p); %>
                        <jsp:include page="layout/platoCard.jsp" />
                <% } } %>
            </div>
        </div>

        <div class="categoria-bloque" id="cat-postres">
            <h2 class="p-3 bg-white shadow-sm rounded border-start border-warning border-5 mb-4 fw-bold text-warning">
                <i class="bi bi-cake2 me-2"></i> POSTRES
            </h2>
            <div class="row g-4 mb-5">
                <% for(Plato p : lista) { 
                    if(p.getCategoria().equalsIgnoreCase("Postres")) {
                        request.setAttribute("p", p); %>
                        <jsp:include page="layout/platoCard.jsp" />
                <% } } %>
            </div>
        </div>

        <div class="categoria-bloque" id="cat-bebidas">
            <h2 class="p-3 bg-white shadow-sm rounded border-start border-info border-5 mb-4 fw-bold text-info">
                <i class="bi bi-water me-2"></i> BEBIDAS
            </h2>
            <div class="row g-4 mb-5">
                <% for(Plato p : lista) { 
                    if(p.getCategoria().equalsIgnoreCase("Bebidas")) {
                        request.setAttribute("p", p); %>
                        <jsp:include page="layout/platoCard.jsp" />
                <% } } %>
            </div>
        </div>

    </div> <script>
    function filtrar(categoria) {
        const bloques = document.querySelectorAll('.categoria-bloque');
        bloques.forEach(bloque => {
            if (categoria === 'todos') {
                bloque.style.display = 'block';
            } else {
                if (bloque.id === 'cat-' + categoria) {
                    bloque.style.display = 'block';
                } else {
                    bloque.style.display = 'none';
                }
            }
        });
    }
    </script>

    <%@include file="layout/footer.jsp" %>
</body>
</html>