<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="framework.util.HtmlUtils"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - Sistema de Gerenciamento de Jogos</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            String id = "";
            Cookie[] cookies = request.getCookies();
            if (cookies != null) {
                for (Cookie cookie : cookies) {
                    if ("id".equals(cookie.getName())) {
                        id = cookie.getValue();
                    }
                }
            }
            String msg = (String) request.getAttribute("msg");
        %>
        <div class="login-wrapper">
            <div class="card login-card">
                <h1>SGJ — Acesso</h1>
                <p class="subtitle">Sistema de Gerenciamento de Jogos</p>

                <% if (msg != null) { %>
                    <div class="alert"><%= HtmlUtils.escape(msg) %></div>
                <% } %>

                <form action="${pageContext.request.contextPath}/home?task=login" method="post">
                    <div class="form-group">
                        <label for="id">ID do Usuário:</label>
                        <input type="text" pattern="[0-9]+" title="Informe apenas números" id="id" name="id" value="<%= HtmlUtils.escape(id) %>" placeholder="Ex.: 1" required>
                    </div>
                    <div class="form-group">
                        <label for="senha">Senha:</label>
                        <input type="password" id="senha" name="senha" value="" placeholder="Digite sua senha" required>
                    </div>
                    <div class="actions-bar">
                        <input type="submit" value="Entrar">
                    </div>
                </form>
            </div>
        </div>
    </body>
</html>
