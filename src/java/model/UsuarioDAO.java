package model;

import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class UsuarioDAO extends DataAccessObject<Usuario> {

    @Override
    public void insert(Usuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "INSERT INTO usuario (id, nome, email, senha, tipo_usuario_id, nascimento, telefone, cep, uf) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setInt(1, t.getId());
            ps.setString(2, t.getNome());
            ps.setString(3, t.getEmail());
            ps.setString(4, t.getSenha());
            ps.setInt(5, t.getTipoUsuarioId());
            ps.setString(6, t.getNascimento());
            ps.setString(7, t.getTelefone());
            ps.setString(8, t.getCep());
            ps.setString(9, t.getUf());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void update(Usuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "UPDATE usuario SET nome = ?, email = ?, senha = ?, tipo_usuario_id = ?, nascimento = ?, telefone = ?, cep = ?, uf = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setString(1, t.getNome());
            ps.setString(2, t.getEmail());
            ps.setString(3, t.getSenha());
            ps.setInt(4, t.getTipoUsuarioId());
            ps.setString(5, t.getNascimento());
            ps.setString(6, t.getTelefone());
            ps.setString(7, t.getCep());
            ps.setString(8, t.getUf());
            ps.setInt(9, t.getId());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void delete(Usuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "DELETE FROM usuario WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setInt(1, t.getId());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public Usuario getUnique(Object... values) throws Exception {
        Usuario resultado = null;
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, nome, email, senha, tipo_usuario_id, nascimento, telefone, cep, uf FROM usuario WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(dql)) {
            ps.setInt(1, (int) values[0]);
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    resultado = mapRow(rs);
                }
            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        return resultado;
    }

    @Override
    public ArrayList<Usuario> getAll() throws Exception {
        ArrayList<Usuario> resultado = new ArrayList<>();
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, nome, email, senha, tipo_usuario_id, nascimento, telefone, cep, uf FROM usuario ORDER BY id";
        try (Statement st = connection.createStatement();
             ResultSet rs = st.executeQuery(dql)) {
            while (rs.next()) {
                resultado.add(mapRow(rs));
            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        return resultado;
    }

    private Usuario mapRow(ResultSet rs) throws Exception {
        Usuario usuario = new Usuario(((Number) rs.getObject(1)).intValue());
        usuario.setNome((String) rs.getObject(2));
        usuario.setEmail((String) rs.getObject(3));
        usuario.setSenhaHash((String) rs.getObject(4));
        usuario.setTipoUsuarioId(((Number) rs.getObject(5)).intValue());
        if (rs.getObject(6) != null) {
            usuario.setNascimento(rs.getObject(6).toString());
        }
        usuario.setTelefone((String) rs.getObject(7));
        usuario.setCep((String) rs.getObject(8));
        usuario.setUf((String) rs.getObject(9));
        return usuario;
    }
}
