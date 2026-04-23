package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import conexion.MysqlConexion;
import models.Inventario;
import java.sql.Connection;

public class InventarioDAO {
    
    public int registrarInsumo(Inventario i) {
        int filas = 0;
        String sql = "INSERT INTO inventario (nom_insumo, stock_actual, uni_medida) VALUES (?, ?, ?)";
        try (Connection con = MysqlConexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, i.getNombre());
            ps.setDouble(2, i.getStock());
            ps.setString(3, i.getUnidadMedida());
            filas = ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return filas;
    }

    public List<Inventario> listarTodo() {
        List<Inventario> lista = new ArrayList<>();
        String sql = "SELECT * FROM inventario";
        try (Connection con = MysqlConexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Inventario i = new Inventario();
                i.setIdInsumo(rs.getInt("id_insumo"));
                i.setNombre(rs.getString("nom_insumo"));
                i.setStock(rs.getDouble("stock_actual"));
                i.setUnidadMedida(rs.getString("uni_medida"));
                lista.add(i);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }
}