<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.Usuario"%>
<%@page import="models.Plato"%>
<%@page import="java.util.List"%>
<%
    Usuario u = (Usuario) session.getAttribute("usuarioLogueado");
    List<Plato> car = (List<Plato>) session.getAttribute("carrito");
    double totalB = 0;
    if(u == null) { response.sendRedirect("login.jsp"); return; }
    String estado = request.getParameter("estado");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Boleta Gourmet | Comprobante</title>
    <%@include file="layout/head.jsp" %>
</head>
<body class="bg-light">
    <%@include file="layout/header.jsp" %>
    <div class="container py-5">
        <div class="card border-0 shadow-lg p-5">
            <div class="row mb-4 pb-3 border-bottom border-success">
                <div class="col-7">
                    <h1 class="fw-bold text-success mb-0">GOURMET S.A.C.</h1>
                    <p class="text-muted mb-0">Av. Gastronomía 456 - Piura, Perú</p>
                </div>
                <div class="col-5 text-end">
                    <div class="border p-3 rounded bg-light text-center">
                        <h5 class="mb-0 fw-bold">BOLETA ELECTRÓNICA</h5>
                        <p class="mb-0 text-danger fw-bold fs-5">B001 - 000<%= u.getIdUsuario() %></p>
                    </div>
                </div>
            </div>

            <div class="row mb-4">
                <div class="col-6">
                    <p class="mb-1"><strong>CLIENTE:</strong> <%= u.getNombre() %></p>
                    <p class="mb-1"><strong>DNI:</strong> <%= u.getDni() %></p>
                </div>
                <div class="col-6 text-end">
                    <p class="mb-1"><strong>FECHA:</strong> 21/04/2026</p>
                    <select class="form-select w-50 ms-auto d-print-none" id="selEntrega" onchange="calcularTotal()">
                        <option value="0">Recojo en Tienda (S/ 0.00)</option>
                        <option value="10">Delivery (+ S/ 10.00)</option>
                    </select>
                </div>
            </div>

            <table class="table table-hover mt-3">
                <thead class="table-dark">
                    <tr>
                        <th>Descripción</th>
                        <th class="text-center">Precio</th>
                        <th class="text-center">Cant.</th>
                        <th class="text-end">Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    <% if(car != null){ for(Plato p : car){ totalB += p.getPrecio()*p.getCantidad(); %>
                    <tr>
                        <td><%= p.getNombre() %></td>
                        <td class="text-center">S/ <%= p.getPrecio() %></td>
                        <td class="text-center"><%= p.getCantidad() %></td>
                        <td class="text-end">S/ <%= String.format("%.2f", p.getPrecio()*p.getCantidad()) %></td>
                    </tr>
                    <% } } %>
                </tbody>
            </table>

            <div class="row justify-content-end mt-4">
                <div class="col-md-4 text-end">
                    <h3 class="fw-bold text-success">TOTAL: S/ <span id="totalFinal"><%= String.format("%.2f", totalB) %></span></h3>
                </div>
            </div>

            <%-- SECCIÓN DE BOTONES (Se esconde al imprimir con d-print-none) --%>
            <div class="d-print-none mt-5 border-top pt-4">
                <% if(estado != null && estado.equals("confirmado")) { %>
                    <div class="alert alert-success w-100 text-center shadow-sm">
                        <h4 class="fw-bold">¡PAGO PROCESADO CON ÉXITO!</h4>
                        <p>Tu pedido está en camino.</p>
                        <div class="d-flex justify-content-center gap-2 mt-3">
                            <a href="menu.jsp" class="btn btn-success px-4">Seguir Comprando</a>
                            <a href="usuario.jsp" class="btn btn-dark px-4">Ir a mi Perfil</a>
                        </div>
                    </div>
                <% } else { %>
                    <div class="d-flex justify-content-between">
                        <button onclick="window.print()" class="btn btn-outline-dark px-4 py-2 fw-bold d-print-none">
                        <i class="bi bi-printer me-2"></i> GUARDAR E IMPRIMIR
                         </button>
                        <a href="CarritoController?accion=pagar" class="btn btn-success px-5 fw-bold shadow">
                            CONFIRMAR PAGO
                        </a>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <script>
        const totalBase = <%= totalB %>;
        function calcularTotal() {
            const extra = parseFloat(document.getElementById('selEntrega').value) || 0;
            document.getElementById('totalFinal').innerText = (totalBase + extra).toFixed(2);
        }
    </script>
    <%@include file="layout/footer.jsp" %>
</body>
</html>