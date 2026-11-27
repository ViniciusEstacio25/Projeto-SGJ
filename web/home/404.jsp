<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Erro 404 - Página Não Encontrada</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <div class="login-wrapper">
            <div class="card login-card">
                <h1>Erro 404</h1>
                <p class="subtitle">A página solicitada não existe ou não está mais disponível.</p>
                <div class="actions-bar">
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/menu.jsp">Ir para o Menu</a>
                    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home">Tela de Login</a>
                </div>
            </div>
        </div>
    </body>
</html>
