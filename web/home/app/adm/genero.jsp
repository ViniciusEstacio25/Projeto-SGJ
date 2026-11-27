<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Genero"%>
<%@page import="model.GeneroDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gêneros - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            ArrayList<Genero> lista = new GeneroDAO().getAll();
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <div class="table-header">
                    <h1>Gêneros de Jogos</h1>
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/adm/genero_form.jsp">Adicionar</a>
                </div>

                <div class="table-responsive">
                    <table>
                        <tr>
                            <th>ID</th>
                            <th>Nome</th>
                            <th>Descrição</th>
                            <th>Ações</th>
                        </tr>
                        <% for (Genero g : lista) { %>
                            <tr>
                                <td><%= g.getId() %></td>
                                <td><%= HtmlUtils.escape(g.getNome()) %></td>
                                <td><%= g.getDescricao() != null ? HtmlUtils.escape(g.getDescricao()) : "-" %></td>
                                <td>
                                    <a class="btn btn-sm btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/genero_form.jsp?id=<%= g.getId() %>">Alterar</a>
                                    <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/home?task=genero&action=delete&id=<%= g.getId() %>" onclick="return confirm('Deseja realmente excluir o gênero <%= g.getId() %>?');">Excluir</a>
                                </td>
                            </tr>
                        <% } %>
                    </table>
                </div>
            </div>
        </main>
    </body>
</html>
