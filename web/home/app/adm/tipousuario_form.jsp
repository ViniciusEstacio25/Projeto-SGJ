<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.TipoUsuario"%>
<%@page import="model.TipoUsuarioDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cadastro Tipo de Usuário - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            String action = "new";
            TipoUsuario tpUs = null;
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                tpUs = new TipoUsuarioDAO().getUnique(Integer.parseInt(idParam));
                if (tpUs != null) {
                    action = "update";
                }
            }
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <h1><%= tpUs != null ? "Alterar Tipo de Usuário" : "Novo Tipo de Usuário" %></h1>

                <form action="${pageContext.request.contextPath}/home?task=tipousuario&action=<%= action %>" method="post">
                    <div class="form-group">
                        <label for="id">ID:</label>
                        <input type="text" pattern="[0-9]+" title="Apenas dígitos numéricos" id="id" name="id" value="<%= tpUs != null ? tpUs.getId() : "" %>" required <%= tpUs != null ? "readonly" : "" %>>
                    </div>

                    <div class="checkbox-row">
                        <input type="checkbox" id="modulo_administrativo" name="modulo_administrativo" value="S" <%= (tpUs != null && "S".equals(tpUs.getModuloAdministrativo())) ? "checked" : "" %>>
                        <label for="modulo_administrativo">Módulo Administrativo (Usuários, Tipos, Gêneros, Plataformas)</label>
                    </div>

                    <div class="checkbox-row">
                        <input type="checkbox" id="modulo_catalogo" name="modulo_catalogo" value="S" <%= (tpUs != null && "S".equals(tpUs.getModuloCatalogo())) ? "checked" : "" %>>
                        <label for="modulo_catalogo">Módulo Catálogo (Gerenciamento de Jogos)</label>
                    </div>

                    <div class="actions-bar">
                        <input type="submit" value="Salvar">
                        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/tipousuario.jsp">Cancelar</a>
                    </div>
                </form>
            </div>
        </main>
    </body>
</html>
