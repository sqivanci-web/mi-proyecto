package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.UsuarioDAO;
import models.Usuario;

@WebServlet("/RegistroController")
public class RegistroController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nombre = request.getParameter("txtNombre");
        String correo = request.getParameter("txtCorreo");
        String clave = request.getParameter("txtClave");
        String dni = request.getParameter("txtDni");
        String telf = request.getParameter("txtTelefono");
        String dir = request.getParameter("txtDireccion");

        Usuario nuevo = new Usuario();
        nuevo.setNombre(nombre);
        nuevo.setCorreo(correo);
        nuevo.setClave(clave);
        nuevo.setDni(dni);
        nuevo.setTelefono(telf);
        nuevo.setDireccion(dir);
        nuevo.setRol("CLIENTE");

        UsuarioDAO uDao = new UsuarioDAO();
        try {
            int resultado = uDao.registrarCliente(nuevo);
            if (resultado > 0) {
                // CREAR SESIÓN INMEDIATA
                jakarta.servlet.http.HttpSession session = request.getSession();
                session.setAttribute("usuarioLogueado", nuevo);
                response.sendRedirect("index.jsp?reg=success");
            } else {
                response.sendRedirect("registro.jsp?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("registro.jsp?error=server");
        }
    }
}