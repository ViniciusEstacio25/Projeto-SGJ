<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.TipoUsuario"%>
<%@page import="model.TipoUsuarioDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tipos de Usuário - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            ArrayList<TipoUsuario> lista = new TipoUsuarioDAO().getAll();
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <div class="table-header">
                    <h1>Tipos de Usuário</h1>
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/adm/tipousuario_form.jsp">Adicionar</a>
                </div>

                <div class="table-responsive">
                    <table>
                        <tr>
                            <th>ID</th>
                            <th>Módulo Administrativo</th>
                            <th>Módulo Catálogo</th>
                            <th>Ações</th>
                        </tr>
                        <% for (TipoUsuario tp : lista) { %>
                            <tr>
                                <td><%= tp.getId() %></td>
                                <td><span class="badge"><%= HtmlUtils.escape(tp.getModuloAdministrativo()) %></span></td>
                                <td><span class="badge"><%= HtmlUtils.escape(tp.getModuloCatalogo()) %></span></td>
                                <td>
                                    <a class="btn btn-sm btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/tipousuario_form.jsp?id=<%= tp.getId() %>">Alterar</a>
                                    <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/home?task=tipousuario&action=delete&id=<%= tp.getId() %>" onclick="return confirm('Deseja realmente excluir Tipo Usuário <%= tp.getId() %>?');">Excluir</a>
                                </td>
                            </tr>
                        <% } %>
                    </table>
                </div>
            </div>
        </main>
    </body>
</html>
