package conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class MysqlConexion {
    // Deja SOLO este método
    public static Connection getConexion() { 
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/restaurante_gourmet";
            String usr = "root"; 
            String psw = ""; 
            con = DriverManager.getConnection(url, usr, psw);
            System.out.println("SISTEMA: ¡Conexión Exitosa!");
        } catch (Exception e) {
            System.out.println("SISTEMA ERROR EN CONEXION: " + e.getMessage());
        }
        return con;
    }
}