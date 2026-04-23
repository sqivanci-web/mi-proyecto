package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import conexion.MysqlConexion;
import models.Usuario;

public class UsuarioDAO {

    public Usuario validarLogin(String correo, String clave) throws SQLException, ClassNotFoundException {
        Usuario user = null;
        Connection con = MysqlConexion.getConexion();
        // Nombres corregidos según tu SQL: cor_usu y pas_usu
        String sql = "SELECT * FROM usuario WHERE cor_usu = ? AND pas_usu = ?";
        PreparedStatement pstmt = con.prepareStatement(sql);
        pstmt.setString(1, correo);
        pstmt.setString(2, clave);
        ResultSet rs = pstmt.executeQuery();

        if (rs.next()) {
            user = new Usuario();
            user.setIdUsuario(rs.getInt("id_usu"));
            user.setNombre(rs.getString("nom_usu"));
            user.setCorreo(rs.getString("cor_usu"));
            user.setRol(rs.getString("rol_usu"));
            user.setDni(rs.getString("dni"));
            user.setTelefono(rs.getString("telefono"));
            user.setDireccion(rs.getString("direccion"));
        }
        return user;
    }

    public int registrarCliente(Usuario u) throws SQLException, ClassNotFoundException {
        Connection con = MysqlConexion.getConexion();
        // Usamos los nombres exactos de tu tabla: nom_usu, cor_usu, pas_usu, rol_usu
        String sql = "INSERT INTO usuario (nom_usu, cor_usu, pas_usu, rol_usu, dni, telefono, direccion) VALUES (?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement pstmt = con.prepareStatement(sql);
        
        pstmt.setString(1, u.getNombre());
        pstmt.setString(2, u.getCorreo());
        pstmt.setString(3, u.getClave());
        pstmt.setString(4, "CLIENTE"); 
        pstmt.setString(5, u.getDni());
        pstmt.setString(6, u.getTelefono());
        pstmt.setString(7, u.getDireccion());
        
        return pstmt.executeUpdate();
    }
    
    public List<Usuario> listarUsuarios() throws SQLException, ClassNotFoundException {
        List<Usuario> lista = new ArrayList<>();
        Connection con = MysqlConexion.getConexion();
        String sql = "SELECT * FROM usuario WHERE rol_usu != 'ADMIN'";
        PreparedStatement pstmt = con.prepareStatement(sql);
        ResultSet rs = pstmt.executeQuery();
        while(rs.next()){
            Usuario user = new Usuario();
            user.setIdUsuario(rs.getInt("id_usu"));
            user.setNombre(rs.getString("nom_usu"));	
            user.setCorreo(rs.getString("cor_usu"));
            user.setRol(rs.getString("rol_usu"));
            user.setDni(rs.getString("dni"));
            lista.add(user);
        }
        return lista;
    }
}