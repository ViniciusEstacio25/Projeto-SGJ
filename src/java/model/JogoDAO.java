package model;

import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class JogoDAO extends DataAccessObject<Jogo> {

    @Override
    public void insert(Jogo t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "INSERT INTO jogo (id, titulo, codigo_sku, ano_lancamento, preco, classificacao, status, genero_id, plataforma_id, usuario_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setInt(1, t.getId());
            ps.setString(2, t.getTitulo());
            ps.setString(3, t.getCodigoSku());
            ps.setInt(4, t.getAnoLancamento());
            ps.setDouble(5, t.getPreco());
            ps.setString(6, t.getClassificacao());
            ps.setString(7, t.getStatus());
            ps.setInt(8, t.getGeneroId());
            ps.setInt(9, t.getPlataformaId());
            ps.setInt(10, t.getUsuarioId());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void update(Jogo t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "UPDATE jogo SET titulo = ?, codigo_sku = ?, ano_lancamento = ?, preco = ?, classificacao = ?, status = ?, genero_id = ?, plataforma_id = ?, usuario_id = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(dml)) {
            ps.setString(1, t.getTitulo());
            ps.setString(2, t.getCodigoSku());
            ps.setInt(3, t.getAnoLancamento());
            ps.setDouble(4, t.getPreco());
            ps.setString(5, t.getClassificacao());
            ps.setString(6, t.getStatus());
            ps.setInt(7, t.getGeneroId());
            ps.setInt(8, t.getPlataformaId());
            ps.setInt(9, t.getUsuarioId());
            ps.setInt(10, t.getId());
            if ("true".equals(AppConfig.getInstance().getConfig("settings", "verbose"))) {
                System.out.println(ps);
            }
            ps.execute();
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void delete(Jogo t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dml = "DELETE FROM jogo WHERE id = ?";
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
    public Jogo getUnique(Object... values) throws Exception {
        Jogo resultado = null;
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, titulo, codigo_sku, ano_lancamento, preco, classificacao, status, genero_id, plataforma_id, usuario_id FROM jogo WHERE id = ?";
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
    public ArrayList<Jogo> getAll() throws Exception {
        ArrayList<Jogo> resultado = new ArrayList<>();
        Connection connection = DataBaseConnections.getInstance().getConnection();
        String dql = "SELECT id, titulo, codigo_sku, ano_lancamento, preco, classificacao, status, genero_id, plataforma_id, usuario_id FROM jogo ORDER BY id";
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

    private Jogo mapRow(ResultSet rs) throws Exception {
        Jogo j = new Jogo(((Number) rs.getObject(1)).intValue());
        j.setTitulo((String) rs.getObject(2));
        j.setCodigoSku((String) rs.getObject(3));
        j.setAnoLancamento(((Number) rs.getObject(4)).intValue());
        if (rs.getObject(5) != null) {
            j.setPreco(((Number) rs.getObject(5)).doubleValue());
        }
        j.setClassificacao((String) rs.getObject(6));
        j.setStatus((String) rs.getObject(7));
        j.setGeneroId(((Number) rs.getObject(8)).intValue());
        j.setPlataformaId(((Number) rs.getObject(9)).intValue());
        j.setUsuarioId(((Number) rs.getObject(10)).intValue());
        return j;
    }
}
