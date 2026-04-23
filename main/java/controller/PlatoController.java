package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import dao.PlatoDAO;
import models.Plato;
import models.Catalogo;

@WebServlet("/PlatoController")
public class PlatoController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        PlatoDAO dao = new PlatoDAO();
        List<Plato> lista = dao.listarTodos();

        // CONEXIÓN MAESTRA CON EL CATÁLOGO
        for (Plato p : lista) {
            // Si en la BD guardaste "B1", aquí le ponemos la URL real de Unsplash
            String urlReal = Catalogo.getUrl(p.getImagen());
            p.setImagen(urlReal);
        }

        request.setAttribute("listaPlatos", lista);
        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Para el Admin: Registrar nuevo plato
        Plato p = new Plato();
        p.setNombre(request.getParameter("txtNom"));
        p.setPrecio(Double.parseDouble(request.getParameter("txtPre")));
        p.setImagen(request.getParameter("txtImg")); // Aquí recibe "1", "B1", etc.
        p.setCategoria(request.getParameter("txtCat"));
        p.setStock(Integer.parseInt(request.getParameter("txtStock")));

        if (new PlatoDAO().registrarPlato(p) > 0) {
            response.sendRedirect("gestionar_platos.jsp?msj=ok");
        } else {
            response.sendRedirect("gestionar_platos.jsp?err=1");
        }
    }
}