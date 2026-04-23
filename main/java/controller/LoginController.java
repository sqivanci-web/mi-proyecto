package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.UsuarioDAO;
import models.Usuario;
import java.util.List;
import models.Plato;


@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String correo = request.getParameter("txtCorreo");
        String clave = request.getParameter("txtClave");
        UsuarioDAO uDao = new UsuarioDAO();

        try {
            Usuario user = uDao.validarLogin(correo, clave);
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("usuarioLogueado", user);

                // ¿Tiene algo en el carrito para comprar?
                List<Plato> carrito = (List<Plato>) session.getAttribute("carrito");
                if (carrito != null && !carrito.isEmpty()) {
                    response.sendRedirect("boleta.jsp"); // ¡A la boleta directo!
                } else {
                    response.sendRedirect("index.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=1");
            }
        } catch (Exception e) {
            response.sendRedirect("login.jsp?error=server");
        }
    }
}