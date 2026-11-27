<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Genero"%>
<%@page import="model.GeneroDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cadastro de Gênero - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            String action = "new";
            Genero g = null;
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                g = new GeneroDAO().getUnique(Integer.parseInt(idParam));
                if (g != null) {
                    action = "update";
                }
            }
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <h1><%= g != null ? "Alterar Gênero" : "Novo Gênero" %></h1>

                <form action="${pageContext.request.contextPath}/home?task=genero&action=<%= action %>" method="post">
                    <div class="form-group">
                        <label for="id">ID:</label>
                        <input type="text" pattern="[0-9]+" title="Informe apenas números" id="id" name="id" value="<%= g != null ? g.getId() : "" %>" required <%= g != null ? "readonly" : "" %>>
                    </div>

                    <div class="form-group">
                        <label for="nome">Nome:</label>
                        <input type="text" pattern="[A-Za-zÀ-ÿ0-9\s\-]{2,45}" title="De 2 a 45 caracteres (letras, números, espaços ou hífen)" id="nome" name="nome" value="<%= g != null ? HtmlUtils.escape(g.getNome()) : "" %>"required>
                    </div>

                    <div class="form-group">
                        <label for="descricao">Descrição:</label>
                        <textarea id="descricao" name="descricao" rows="3" maxlength="150"><%= (g != null && g.getDescricao() != null) ? HtmlUtils.escape(g.getDescricao()) : "" %></textarea>
                    </div>

                    <div class="actions-bar">
                        <input type="submit" value="Salvar">
                        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/genero.jsp">Cancelar</a>
                    </div>
                </form>
            </div>
        </main>
    </body>
</html>
