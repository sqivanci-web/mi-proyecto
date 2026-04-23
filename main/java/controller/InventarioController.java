package controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// ESTAS SON LAS IMPORTACIONES QUE FALTABAN:
import models.Inventario;
import dao.InventarioDAO;

@WebServlet("/InventarioController")
public class InventarioController extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        try {
            // 1. Capturar datos
        	
            String nombre = request.getParameter("txtNom");
            double stock = Double.parseDouble(request.getParameter("txtStock"));
            String unidad = request.getParameter("txtUni");

            // 2. Llenar el modelo
            
            Inventario i = new Inventario();
            i.setNombre(nombre);
            i.setStock(stock);
            i.setUnidadMedida(unidad);

            // 3. Ejecutar acción
            
            InventarioDAO dao = new InventarioDAO();
            
            if(dao.registrarInsumo(i) > 0) {
                
                response.sendRedirect("inventario.jsp?msj=ok");
            } else {
                response.sendRedirect("inventario.jsp?err=1");
            }
            
        } catch (NumberFormatException e) {
        	
            // Por si alguien mete letras en el stock
        	
            response.sendRedirect("inventario.jsp?err=formato");
        }
    }
}