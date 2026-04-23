<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Reservar Mesa | Gourmet</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow border-0">
                    <div class="card-body p-5">
                        <h2 class="text-center fw-bold mb-4">Reserva tu Mesa</h2>
                        <p class="text-center text-muted mb-4">Asegura tu lugar con nosotros en pocos segundos.</p>
                        
                        <form action="ReservaController" method="post">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Fecha</label>
                                <input type="date" name="txtFecha" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Hora</label>
                                <input type="time" name="txtHora" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Cantidad de Personas</label>
                                <select name="txtPersonas" class="form-select" required>
                                    <option value="1">1 Persona</option>
                                    <option value="2">2 Personas</option>
                                    <option value="4">4 Personas</option>
                                    <option value="6">6 Personas</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary w-100 btn-lg rounded-pill mt-3">Confirmar Reserva</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%@include file="layout/footer.jsp" %>
</body>
</html>