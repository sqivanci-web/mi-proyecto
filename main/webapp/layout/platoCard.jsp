<div class="col-md-4 mb-4 item-plato" data-categoria="${p.categoria}">
    <div class="card h-100 shadow border-0 overflow-hidden card-gourmet" style="border-radius: 15px;">
        
        <div class="position-absolute top-0 start-0 m-3 z-index-2">
            <span class="badge bg-white text-dark shadow-sm rounded-pill px-3 py-2 border">
                <c:choose>
                    <c:when test="${p.categoria == 'Entrada'}"><i class="bi bi-egg-fried text-warning me-1"></i></c:when>
                    <c:when test="${p.categoria == 'Segundo'}"><i class="bi bi-utensils text-danger me-1"></i></c:when>
                    <c:when test="${p.categoria == 'Postre'}"><i class="bi bi-cake2 text-info me-1"></i></c:when>
                    <c:when test="${p.categoria == 'Bebida'}"><i class="bi bi-cup-straw text-primary me-1"></i></c:when>
                </c:choose>
                ${p.categoria}
            </span>
        </div>

        <div style="height: 200px; overflow: hidden; background-color: #f8f9fa;">
            <c:choose>
                <c:when test="${empty p.imagen}">
                    <div class="h-100 d-flex align-items-center justify-content-center text-muted">
                        <i class="bi bi-card-image h1"></i>
                    </div>
                </c:when>
                <c:otherwise>
                    <img src="assets/img/${p.imagen}" class="card-img-top h-100 w-100" 
                         style="object-fit: cover; transition: transform 0.4s;"
                         onmouseover="this.style.transform='scale(1.1)'"
                         onmouseout="this.style.transform='scale(1)'">
                </c:otherwise>
            </c:choose>
        </div>

        <div class="card-body d-flex flex-column">
            <h5 class="card-title fw-bold text-dark mb-1">${p.nombre}</h5>
            <p class="card-text text-muted small flex-grow-1 mb-3">${p.descripcion}</p>
            
            <div class="d-flex justify-content-between align-items-center mt-auto">
                <span class="h5 fw-bold text-primary mb-0">
                    <fmt:formatNumber value="${p.precio}" type="currency" currencySymbol="S/" />
                </span>
                <a href="CarritoController?accion=Agregar&id=${p.id_producto}" 
                   class="btn btn-dark btn-sm rounded-pill px-3 shadow-sm">
                    <i class="bi bi-cart-plus me-1"></i> Ordenar
                </a>
            </div>
        </div>
    </div>
</div>