package model;

import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class TipoUsuarioDAO extends DataAccessObject<TipoUsuario> {

    @Override
    public void insert(TipoUsuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "INSERT INTO tipo_usuario (id, modulo_administrativo, modulo_catalogo) VALUES (?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setInt(1, t.getId());
            ps.setString(2, t.getModuloAdministrativo());
            ps.setString(3, t.getModuloCatalogo());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void update(TipoUsuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "UPDATE tipo_usuario SET modulo_administrativo = ?, modulo_catalogo = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setString(1, t.getModuloAdministrativo());
            ps.setString(2, t.getModuloCatalogo());
            ps.setInt(3, t.getId());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void delete(TipoUsuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "DELETE FROM tipo_usuario WHERE id = ?";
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
    public TipoUsuario getUnique(Object... values) throws Exception {
        TipoUsuario resultado = null;
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, modulo_administrativo, modulo_catalogo FROM tipo_usuario WHERE id = ?";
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
    public ArrayList<TipoUsuario> getAll() throws Exception {
        ArrayList<TipoUsuario> resultado = new ArrayList<>();
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, modulo_administrativo, modulo_catalogo FROM tipo_usuario ORDER BY id";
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

    private TipoUsuario mapRow(ResultSet rs) throws Exception {
        TipoUsuario tp = new TipoUsuario(((Number) rs.getObject(1)).intValue());
        tp.setModuloAdministrativo((String) rs.getObject(2));
        tp.setModuloCatalogo((String) rs.getObject(3));
        return tp;
    }
}
