package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import conexion.MysqlConexion;
import models.Reserva;

public class ReservaDAO {

    public int registrarReserva(Reserva r) {
        int filas = 0;
        
        String sql = "INSERT INTO reserva (id_usu, fec_res, hor_res, per_res, est_res) VALUES (?, ?, ?, ?, 'PENDIENTE')";
        
        try (Connection con = MysqlConexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, r.getIdUsuario());
            ps.setString(2, r.getFecha());
            ps.setString(3, r.getHora());
            ps.setInt(4, r.getPersonas());
            
            filas = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return filas;
    }
}