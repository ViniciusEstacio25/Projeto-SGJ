<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<%@page import="framework.util.HtmlUtils"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Erro Interno - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <div class="login-wrapper">
            <div class="card login-card">
                <h1>Ocorreu um erro</h1>
                <p class="subtitle">Não foi possível concluir a operação solicitada.</p>
                <div class="alert alert-error">
                    <%
                        String detalhe = "Erro inesperado ao processar a requisição.";
                        if (exception != null && exception.getMessage() != null && !exception.getMessage().isBlank()) {
                            detalhe = exception.getMessage();
                        }
                    %>
                    <strong>Detalhes:</strong> <%= HtmlUtils.escape(detalhe) %>
                </div>
                <div class="actions-bar">
                    <a class="btn" href="${pageContext.request.contextPath}/home/app/menu.jsp">Voltar ao Menu</a>
                    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home">Login</a>
                </div>
            </div>
        </div>
    </body>
</html>
