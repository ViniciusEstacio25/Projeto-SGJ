<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Erro 403 - Acesso Negado</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <div class="login-wrapper">
            <div class="card login-card">
                <h1>Erro 403</h1>
                <p class="subtitle">Você não possui permissão para acessar este módulo.</p>
                <div class="actions-bar">
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/menu.jsp">Voltar ao Menu</a>
                    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home?task=logout">Trocar Usuário</a>
                </div>
            </div>
        </div>
    </body>
</html>
