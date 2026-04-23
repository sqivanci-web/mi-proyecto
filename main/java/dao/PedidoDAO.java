package dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import conexion.MysqlConexion;
import models.Pedido;

public class PedidoDAO {
    // Para que el cliente guarde su compra
    public int registrarPedido(Pedido p) throws SQLException, ClassNotFoundException {
        Connection con = MysqlConexion.getConexion();
        String sql = "INSERT INTO pedido (id_usu, total_ped, estado_ped) VALUES (?, ?, ?)";
        PreparedStatement pstmt = con.prepareStatement(sql);
        pstmt.setInt(1, p.getIdUsuario());
        pstmt.setDouble(2, p.getTotal());
        pstmt.setString(3, "Pagado");
        return pstmt.executeUpdate();
    }

    // Para que el ADMIN y CAJERO vean todo
    public List<Pedido> listarTodos() throws SQLException, ClassNotFoundException {
        List<Pedido> lista = new ArrayList<>();
        Connection con = MysqlConexion.getConexion();
        String sql = "SELECT p.*, u.nom_usu FROM pedido p INNER JOIN usuario u ON p.id_usu = u.id_usu ORDER BY p.fecha_ped DESC";
        PreparedStatement pstmt = con.prepareStatement(sql);
        ResultSet rs = pstmt.executeQuery();
        while(rs.next()){
            Pedido p = new Pedido();
            p.setIdPedido(rs.getInt("id_ped"));
            p.setNombreCliente(rs.getString("nom_usu"));
            p.setTotal(rs.getDouble("total_ped"));
            p.setFecha(rs.getTimestamp("fecha_ped"));
            p.setEstado(rs.getString("estado_ped"));
            lista.add(p);
        }
        return lista;
    }
    
 // Este método es el que soluciona el error en usuario.jsp
    public List<Pedido> listarPorUsuario(int idUsuario) {
        List<Pedido> lista = new ArrayList<>();
        String sql = "SELECT * FROM pedido WHERE id_usu = ? ORDER BY fecha_ped DESC";
        
        // Declaramos las variables aquí mismo para que no marquen error
        try (Connection con = MysqlConexion.getConexion(); 
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Pedido p = new Pedido();
                    p.setIdPedido(rs.getInt("id_ped"));
                    p.setTotal(rs.getDouble("total_ped"));
                    p.setFecha(rs.getTimestamp("fecha_ped"));
                    p.setEstado(rs.getString("estado_ped"));
                    lista.add(p);
                }
            }
        } catch (Exception e) {
            System.err.println("Error en listarPorUsuario: " + e.getMessage());
        }
        return lista;
    }
}