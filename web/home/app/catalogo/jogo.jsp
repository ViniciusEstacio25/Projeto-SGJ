<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashMap"%>
<%@page import="model.Jogo"%>
<%@page import="model.JogoDAO"%>
<%@page import="model.Genero"%>
<%@page import="model.GeneroDAO"%>
<%@page import="model.Plataforma"%>
<%@page import="model.PlataformaDAO"%>
<%@page import="model.Usuario"%>
<%@page import="model.UsuarioDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Jogos - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            ArrayList<Jogo> lista = new JogoDAO().getAll();
            HashMap<Integer, String> generosMap = new HashMap<>();
            for (Genero g : new GeneroDAO().getAll()) {
                generosMap.put(g.getId(), g.getNome());
            }
            HashMap<Integer, String> plataformasMap = new HashMap<>();
            for (Plataforma p : new PlataformaDAO().getAll()) {
                plataformasMap.put(p.getId(), p.getSigla() + " - " + p.getNome());
            }
            HashMap<Integer, String> usuariosMap = new HashMap<>();
            for (Usuario u : new UsuarioDAO().getAll()) {
                usuariosMap.put(u.getId(), u.getNome());
            }
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <div class="table-header">
                    <h1>Catálogo de Jogos</h1>
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/catalogo/jogo_form.jsp">Adicionar</a>
                </div>

                <div class="table-responsive">
                    <table>
                        <tr>
                            <th>ID</th>
                            <th>Título</th>
                            <th>SKU</th>
                            <th>Ano</th>
                            <th>Preço (R$)</th>
                            <th>Classif.</th>
                            <th>Status</th>
                            <th>Gênero</th>
                            <th>Plataforma</th>
                            <th>Responsável</th>
                            <th>Ações</th>
                        </tr>
                        <% for (Jogo j : lista) { %>
                            <tr>
                                <td><%= j.getId() %></td>
                                <td><strong><%= HtmlUtils.escape(j.getTitulo()) %></strong></td>
                                <td><span class="badge"><%= HtmlUtils.escape(j.getCodigoSku()) %></span></td>
                                <td><%= j.getAnoLancamento() %></td>
                                <td><%= String.format(java.util.Locale.US, "%.2f", j.getPreco()) %></td>
                                <td><%= HtmlUtils.escape(j.getClassificacao()) %></td>
                                <td><%= HtmlUtils.escape(j.getStatus()) %></td>
                                <td><%= HtmlUtils.escape(generosMap.getOrDefault(j.getGeneroId(), String.valueOf(j.getGeneroId()))) %></td>
                                <td><%= HtmlUtils.escape(plataformasMap.getOrDefault(j.getPlataformaId(), String.valueOf(j.getPlataformaId()))) %></td>
                                <td><%= HtmlUtils.escape(usuariosMap.getOrDefault(j.getUsuarioId(), String.valueOf(j.getUsuarioId()))) %></td>
                                <td>
                                    <a class="btn btn-sm btn-secondary" href="${pageContext.request.contextPath}/home/app/catalogo/jogo_form.jsp?id=<%= j.getId() %>">Alterar</a>
                                    <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/home?task=jogo&action=delete&id=<%= j.getId() %>" onclick="return confirm('Deseja realmente excluir o jogo <%= j.getId() %>?');">Excluir</a>
                                </td>
                            </tr>
                        <% } %>
                    </table>
                </div>
            </div>
        </main>
    </body>
</html>
