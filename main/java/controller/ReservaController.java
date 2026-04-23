package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import dao.ReservaDAO;
import models.Reserva;
import models.Usuario;

@WebServlet("/ReservaController")
public class ReservaController extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession sesion = request.getSession();
        Usuario user = (Usuario) sesion.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Reserva r = new Reserva();
        r.setIdUsuario(user.getIdUsuario());
        r.setFecha(request.getParameter("txtFecha"));
        r.setHora(request.getParameter("txtHora"));
        r.setPersonas(Integer.parseInt(request.getParameter("txtPersonas")));

        ReservaDAO dao = new ReservaDAO();
        if (dao.registrarReserva(r) > 0) {
            response.sendRedirect("index.jsp?msj=reserva_ok");
        } else {
            response.sendRedirect("reservas.jsp?err=1");
        }
    }
}