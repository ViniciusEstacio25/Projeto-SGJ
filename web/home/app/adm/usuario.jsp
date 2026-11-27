<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Usuario"%>
<%@page import="model.UsuarioDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Usuários - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            ArrayList<Usuario> lista = new UsuarioDAO().getAll();
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <div class="table-header">
                    <h1>Usuários</h1>
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/adm/usuario_form.jsp">Adicionar</a>
                </div>

                <div class="table-responsive">
                    <table>
                        <tr>
                            <th>ID</th>
                            <th>Nome</th>
                            <th>E-mail</th>
                            <th>Perfil ID</th>
                            <th>Nascimento</th>
                            <th>Telefone</th>
                            <th>CEP</th>
                            <th>UF</th>
                            <th>Ações</th>
                        </tr>
                        <% for (Usuario us : lista) { %>
                            <tr>
                                <td><%= us.getId() %></td>
                                <td><%= HtmlUtils.escape(us.getNome()) %></td>
                                <td><%= HtmlUtils.escape(us.getEmail()) %></td>
                                <td><span class="badge"><%= us.getTipoUsuarioId() %></span></td>
                                <td><%= us.getNascimento() != null ? HtmlUtils.escape(us.getNascimento()) : "-" %></td>
                                <td><%= us.getTelefone() != null ? HtmlUtils.escape(us.getTelefone()) : "-" %></td>
                                <td><%= us.getCep() != null ? HtmlUtils.escape(us.getCep()) : "-" %></td>
                                <td><%= us.getUf() != null ? HtmlUtils.escape(us.getUf()) : "-" %></td>
                                <td>
                                    <a class="btn btn-sm btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/usuario_form.jsp?id=<%= us.getId() %>">Alterar</a>
                                    <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/home?task=usuario&action=delete&id=<%= us.getId() %>" onclick="return confirm('Deseja realmente excluir o usuário <%= us.getId() %>?');">Excluir</a>
                                </td>
                            </tr>
                        <% } %>
                    </table>
                </div>
            </div>
        </main>
    </body>
</html>
