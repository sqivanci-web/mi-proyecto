package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.PedidoDAO;
import dao.PlatoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Plato;
import models.Usuario;

@WebServlet("/CarritoController")
public class CarritoController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");
        HttpSession session = request.getSession();
        
        // 1. Recuperamos o creamos el carrito en la sesión
        List<Plato> carrito = (List<Plato>) session.getAttribute("carrito");
        if (carrito == null) {
            carrito = new ArrayList<>();
        }

        // 2. Evaluamos la acción enviada desde el JSP
        if (accion == null) {
            response.sendRedirect("menu.jsp");
            return;
        }

        switch (accion) {
        case "agregar":
        case "add":
            agregarPlato(request, carrito);
            session.setAttribute("carrito", carrito);
            
            // ESTA ES LA SOLUCIÓN:
            // Lee un parámetro que nosotros mismos enviaremos desde el botón
            String donde = request.getParameter("donde");
            
            // Si 'donde' es igual a 'carrito', quédate en carrito.jsp, si no, ve a menu.jsp
            response.sendRedirect("carrito".equals(donde) ? "carrito.jsp" : "menu.jsp");
            break;

            case "disminuir":
                // Quita solo una unidad de ese plato
                disminuirPlato(request, carrito);
                session.setAttribute("carrito", carrito);
                response.sendRedirect("carrito.jsp");
                break;

            case "eliminar":
                // Quita todas las unidades de ese plato 
                eliminarPlato(request, carrito);
                session.setAttribute("carrito", carrito);
                response.sendRedirect("carrito.jsp");
                break;

            case "carrito":
            case "ver":
                // Solo nos dirige a la página del carrito
                request.getRequestDispatcher("carrito.jsp").forward(request, response);
                break;

            case "finalizar":
                // Lógica de Usuario: ¿Está logueado?
                Usuario user = (Usuario) session.getAttribute("usuarioLogueado");
                if (user == null) {
                    response.sendRedirect("login.jsp");
                } else {
                    response.sendRedirect("boleta.jsp");
                }
                break;

            default:
                response.sendRedirect("menu.jsp");
                break;
                
            case "pagar":
                // 1. Obtenemos usuario y carrito
                Usuario u = (Usuario) session.getAttribute("usuarioLogueado");
                List<Plato> listaCar = (List<Plato>) session.getAttribute("carrito");
                
                if (u != null && listaCar != null && !listaCar.isEmpty()) {
                    // 2. Calculamos el total nosotros mismos para evitar el Error 500
                    double totalCalculado = 0;
                    for (Plato p : listaCar) {
                        totalCalculado += p.getPrecio() * p.getCantidad();
                    }

                    // 3. Creamos el objeto Pedido para tu DAO
                    models.Pedido pNuevo = new models.Pedido();
                    pNuevo.setIdUsuario(u.getIdUsuario());
                    pNuevo.setTotal(totalCalculado);
                    // El estado "Pagado" ya lo pone tu DAO por defecto

                    // 4. Guardamos en la Base de Datos
                    PedidoDAO pdao = new PedidoDAO();
                    try {
                        pdao.registrarPedido(pNuevo);
                        
                        // 5. SI TODO SALIÓ BIEN: Limpiamos carrito y redirigimos
                        session.removeAttribute("carrito");
                        response.sendRedirect("boleta.jsp?estado=confirmado");
                    } catch (Exception e) {
                        System.err.println("ERROR AL GUARDAR: " + e.getMessage());
                        response.sendRedirect("boleta.jsp?error=db");
                    }
                } else {
                    // Si el carrito está vacío o no hay usuario, regresa al menú
                    response.sendRedirect("menu.jsp");
                }
                break;
     
        }
    }

 // REEMPLAZA TU MÉTODO agregarPlato POR ESTE
    private void agregarPlato(HttpServletRequest request, List<Plato> carrito) {
        int id = Integer.parseInt(request.getParameter("id"));
        
        // 1. Buscamos si el plato ya está en el carrito
        boolean existe = false;
        for (Plato p : carrito) {
            if (p.getIdPlato() == id) {
                // Si ya existe, solo aumentamos la cantidad
                p.setCantidad(p.getCantidad() + 1);
                existe = true;
                break;
            }
        }

        // 2. Si NO existe, lo buscamos en la DB y lo agregamos con cantidad 1
        if (!existe) {
            PlatoDAO dao = new PlatoDAO();
            Plato nuevo = dao.buscarPorId(id);
            if (nuevo != null) {
                nuevo.setCantidad(1); // Importante: inicializar en 1
                carrito.add(nuevo);
            }
        }
    }

    // REEMPLAZA TU MÉTODO disminuirPlato POR ESTE
    private void disminuirPlato(HttpServletRequest request, List<Plato> carrito) {
        int id = Integer.parseInt(request.getParameter("id"));
        for (Plato p : carrito) {
            if (p.getIdPlato() == id) {
                if (p.getCantidad() > 1) {
                    // Si tiene más de 1, solo restamos
                    p.setCantidad(p.getCantidad() - 1);
                } else {
                    // Si tiene 1 y le das a "-", opcionalmente puedes eliminarlo
                    carrito.remove(p);
                }
                break;
            }
        }
    }

    private void eliminarPlato(HttpServletRequest request, List<Plato> carrito) {
        int id = Integer.parseInt(request.getParameter("id"));
        // RemoveIf elimina todos los que coincidan con el ID
        carrito.removeIf(p -> p.getIdPlato() == id);
    }
}