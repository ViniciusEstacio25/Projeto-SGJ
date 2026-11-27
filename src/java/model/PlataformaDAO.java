package model;

import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class PlataformaDAO extends DataAccessObject<Plataforma> {

    @Override
    public void insert(Plataforma t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "INSERT INTO plataforma (id, nome, fabricante, sigla) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setInt(1, t.getId());
            ps.setString(2, t.getNome());
            ps.setString(3, t.getFabricante());
            ps.setString(4, t.getSigla());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void update(Plataforma t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "UPDATE plataforma SET nome = ?, fabricante = ?, sigla = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setString(1, t.getNome());
            ps.setString(2, t.getFabricante());
            ps.setString(3, t.getSigla());
            ps.setInt(4, t.getId());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void delete(Plataforma t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "DELETE FROM plataforma WHERE id = ?";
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
    public Plataforma getUnique(Object... values) throws Exception {
        Plataforma resultado = null;
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, nome, fabricante, sigla FROM plataforma WHERE id = ?";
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
    public ArrayList<Plataforma> getAll() throws Exception {
        ArrayList<Plataforma> resultado = new ArrayList<>();
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, nome, fabricante, sigla FROM plataforma ORDER BY id";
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

    private Plataforma mapRow(ResultSet rs) throws Exception {
        Plataforma p = new Plataforma(((Number) rs.getObject(1)).intValue());
        p.setNome((String) rs.getObject(2));
        p.setFabricante((String) rs.getObject(3));
        p.setSigla((String) rs.getObject(4));
        return p;
    }
}
