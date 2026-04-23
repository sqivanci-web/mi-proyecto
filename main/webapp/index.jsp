<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Gourmet | Sabor Real</title>
    <%@include file="layout/head.jsp" %>
</head>
<body>
    <%@include file="layout/header.jsp" %>

    <div id="heroCarousel" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1350&q=80" class="d-block w-100" style="height: 500px; object-fit: cover; filter: brightness(0.6);">
                <div class="carousel-caption">
                    <h1 class="display-4 fw-bold">Sabores Únicos</h1>
                    <p>La mejor experiencia gastronómica de la ciudad.</p>
                    <a href="menu.jsp" class="btn btn-primary btn-lg rounded-pill">Ver Menú</a>
                </div>
            </div>
            
            <div class="carousel-item">
            <img src="https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=1350&q=80" class="d-block w-100" style="height: 500px; object-fit: cover; filter: brightness(0.6);">
            <div class="carousel-caption">
                <h1 class="display-4 fw-bold">Calidad Real</h1>
                <p>El mejor lugar para disfrutar en familia</p>
                <a href="reservas.jsp" class="btn btn-primary btn-lg rounded-pill">Reservar Mesa</a>
            </div>
        </div>
    </div>

    <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Anterior</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Siguiente</span>
    </button>
</div>
        
   
    
 <section id="nosotros" class="py-5 bg-white">
    <div id="caruselNosotros" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-inner">
            
            <div class="carousel-item active">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col-md-6 px-lg-5">
                            <h2 class="fw-bold display-5 mb-3">Nuestra Historia</h2>
                            <p class="lead text-muted">Desde Piura para el mundo, seleccionamos los mejores ingredientes locales para crear una experiencia gastronómica que honra nuestras raíces con un toque moderno.</p>
                        </div>
                        <div class="col-md-6">
                            <img src="https://images.unsplash.com/photo-1600565193348-f74bd3c7ccdf?q=80&w=800&auto=format&fit=crop"
                                 class="img-fluid rounded-4 shadow" alt="Cocinando con pasión">
                        </div>
                    </div>
                </div>
            </div>

            <div class="carousel-item">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col-md-6 order-last order-md-first">
                            <img src="https://images.unsplash.com/photo-1544025162-d76694265947?q=80&w=800&auto=format&fit=crop"
                                 class="img-fluid rounded-4 shadow" alt="Plato Gourmet">
                        </div>
                        <div class="col-md-6 px-lg-5">
                            <h2 class="fw-bold display-5 mb-3">Nuestra Pasión</h2>
                            <p class="lead text-muted">Cada detalle cuenta. En nuestro restaurante, la cocina es un arte donde la presentación y el sabor se fusionan para sorprender tus sentidos en cada bocado.</p>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <button class="carousel-control-prev" type="button" data-bs-target="#caruselNosotros" data-bs-slide="prev">
            <span class="carousel-control-prev-icon bg-dark rounded-circle" aria-hidden="true"></span>
            <span class="visually-hidden">Anterior</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#caruselNosotros" data-bs-slide="next">
            <span class="carousel-control-next-icon bg-dark rounded-circle" aria-hidden="true"></span>
            <span class="visually-hidden">Siguiente</span>
        </button>
    </div>
</section>

    <section id="contacto" class="py-5 bg-light">
        <div class="container">
        <div class="bg-white p-4 p-md-5 shadow-lg rounded-4">
            <div class="row g-4">
                <div class="col-md-4">
                    <h3 class="fw-bold border-bottom border-primary pb-2">Atención</h3>
                    <p class="mt-3"><strong>Lunes - Viernes:</strong> 9am - 10pm</p>
                    <p><strong>Sábados - Domingos:</strong> 10am - 11pm</p>
                    <hr>
                    <p><i class="bi bi-geo-alt"></i>  Av. Peru 123, Lima, Perú</p>
                    <p><i class="bi bi-telephone"></i> +51 987 654 321</p>
                </div>

                <div class="col-md-4">
                    <h3 class="fw-bold border-bottom border-primary pb-2">Escríbenos</h3>
                    <form action="ContactoController" method="post" class="mt-3">
                        <input type="text" name="txtNom" class="form-control mb-2" placeholder="Nombre" required>
                        <input type="email" name="txtEmail" class="form-control mb-2" placeholder="Correo" required>
                        <textarea name="txtMsj" class="form-control mb-2" rows="3" placeholder="Mensaje" required></textarea>
                        <button type="submit" class="btn btn-dark w-100">Enviar</button>
                    </form>
                </div>

                <div class="col-md-4">
                    <div class="ratio ratio-4x3 shadow-sm rounded">
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3967.3!2d-80.6!3d-5.2!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zNcKwMTInMDAuMCJTIDgwwrAzNicwMC4wIlc!5e0!3m2!1ses!2spe!4v1" allowfullscreen="" loading="lazy"></iframe>
                    </div>
                </div>
            </div>
        </div>
      </div>  
      
    </section>
     <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <%@include file="layout/footer.jsp" %>
</body>
</html>