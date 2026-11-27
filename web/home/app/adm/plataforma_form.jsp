<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Plataforma"%>
<%@page import="model.PlataformaDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cadastro de Plataforma - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            String action = "new";
            Plataforma p = null;
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                p = new PlataformaDAO().getUnique(Integer.parseInt(idParam));
                if (p != null) {
                    action = "update";
                }
            }
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <h1><%= p != null ? "Alterar Plataforma" : "Nova Plataforma" %></h1>

                <form action="${pageContext.request.contextPath}/home?task=plataforma&action=<%= action %>" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="id">ID:</label>
                            <input type="text" pattern="[0-9]+" title="Informe apenas números" id="id" name="id" value="<%= p != null ? p.getId() : "" %>" required <%= p != null ? "readonly" : "" %>>
                        </div>

                        <div class="form-group">
                            <label for="nome">Nome:</label>
                            <input type="text" id="nome" name="nome" maxlength="45" value="<%= p != null ? HtmlUtils.escape(p.getNome()) : "" %>"required>
                        </div>

                        <div class="form-group">
                            <label for="fabricante">Fabricante:</label>
                            <input type="text" id="fabricante" name="fabricante" maxlength="45" value="<%= p != null ? HtmlUtils.escape(p.getFabricante()) : "" %>"required>
                        </div>

                        <div class="form-group">
                            <label for="sigla">Sigla:</label>
                            <input type="text" pattern="[A-Za-z0-9]{2,10}" title="De 2 a 10 caracteres alfanuméricos (ex.: PS5, PC, NSW)" id="sigla" name="sigla" maxlength="10" value="<%= p != null ? HtmlUtils.escape(p.getSigla()) : "" %>"required>
                        </div>
                    </div>

                    <div class="actions-bar">
                        <input type="submit" value="Salvar">
                        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/plataforma.jsp">Cancelar</a>
                    </div>
                </form>
            </div>
        </main>
    </body>
</html>
