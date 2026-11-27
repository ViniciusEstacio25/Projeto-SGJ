<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Plataforma"%>
<%@page import="model.PlataformaDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Plataformas - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            ArrayList<Plataforma> lista = new PlataformaDAO().getAll();
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <div class="table-header">
                    <h1>Plataformas</h1>
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/adm/plataforma_form.jsp">Adicionar</a>
                </div>

                <div class="table-responsive">
                    <table>
                        <tr>
                            <th>ID</th>
                            <th>Nome</th>
                            <th>Fabricante</th>
                            <th>Sigla</th>
                            <th>Ações</th>
                        </tr>
                        <% for (Plataforma p : lista) { %>
                            <tr>
                                <td><%= p.getId() %></td>
                                <td><%= HtmlUtils.escape(p.getNome()) %></td>
                                <td><%= HtmlUtils.escape(p.getFabricante()) %></td>
                                <td><span class="badge"><%= HtmlUtils.escape(p.getSigla()) %></span></td>
                                <td>
                                    <a class="btn btn-sm btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/plataforma_form.jsp?id=<%= p.getId() %>">Alterar</a>
                                    <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/home?task=plataforma&action=delete&id=<%= p.getId() %>" onclick="return confirm('Deseja realmente excluir a plataforma <%= p.getId() %>?');">Excluir</a>
                                </td>
                            </tr>
                        <% } %>
                    </table>
                </div>
            </div>
        </main>
    </body>
</html>
