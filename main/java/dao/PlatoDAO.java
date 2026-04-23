package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import conexion.MysqlConexion;
import models.Plato;
import models.Catalogo;

public class PlatoDAO {
    
    public List<Plato> listarTodos() {
        List<Plato> lista = new ArrayList<>();
        String sql = "SELECT * FROM plato";
        try (Connection cn = MysqlConexion.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Plato p = new Plato();
                p.setIdPlato(rs.getInt("id_pla"));
                p.setNombre(rs.getString("nom_pla"));
                p.setPrecio(rs.getDouble("pre_pla"));
                p.setImagen(rs.getString("img_pla")); 
                p.setCategoria(rs.getString("cat_pla"));
                p.setStock(rs.getInt("stock_pla"));
                lista.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    // ESTA ES LA PALABRA QUE BUSCA EL CARRITO
    public Plato buscarPorId(int id) {
        Plato p = null;
        String sql = "SELECT * FROM plato WHERE id_pla = ?";
        try (Connection cn = MysqlConexion.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    p = new Plato();
                    p.setIdPlato(rs.getInt("id_pla"));
                    p.setNombre(rs.getString("nom_pla"));
                    p.setPrecio(rs.getDouble("pre_pla"));
                    p.setImagen(Catalogo.getUrl(rs.getString("img_pla"))); 
                    p.setCategoria(rs.getString("cat_pla"));
                    p.setStock(rs.getInt("stock_pla"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return p;
    }

    public int registrarPlato(Plato p) {
        String sql = "INSERT INTO plato (nom_pla, pre_pla, img_pla, cat_pla, stock_pla) VALUES (?, ?, ?, ?, ?)";
        try (Connection cn = MysqlConexion.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, p.getNombre());
            ps.setDouble(2, p.getPrecio());
            ps.setString(3, p.getImagen());
            ps.setString(4, p.getCategoria());
            ps.setInt(5, p.getStock());
            return ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); return 0; }
    }
}