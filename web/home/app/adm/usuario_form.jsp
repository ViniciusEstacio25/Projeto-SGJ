<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Usuario"%>
<%@page import="model.UsuarioDAO"%>
<%@page import="model.TipoUsuario"%>
<%@page import="model.TipoUsuarioDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cadastro de Usuário - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            String action = "new";
            Usuario us = null;
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                us = new UsuarioDAO().getUnique(Integer.parseInt(idParam));
                if (us != null) {
                    action = "update";
                }
            }
            ArrayList<TipoUsuario> tipos = new TipoUsuarioDAO().getAll();
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <h1><%= us != null ? "Alterar Usuário" : "Novo Usuário" %></h1>

                <form action="${pageContext.request.contextPath}/home?task=usuario&action=<%= action %>" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="id">ID:</label>
                            <input type="text" pattern="[0-9]+" title="Informe apenas números" id="id" name="id" value="<%= us != null ? us.getId() : "" %>" required <%= us != null ? "readonly" : "" %>>
                        </div>

                        <div class="form-group">
                            <label for="nome">Nome:</label>
                            <input type="text" pattern="[A-Za-zÀ-ÿ0-9\s]{2,60}" title="Entre 2 e 60 caracteres" id="nome" name="nome" value="<%= us != null ? HtmlUtils.escape(us.getNome()) : "" %>" required>
                        </div>

                        <div class="form-group">
                            <label for="email">E-mail:</label>
                            <input type="email" pattern="[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}" title="Informe um e-mail válido (ex.: nome@dominio.com)" id="email" name="email" value="<%= us != null ? HtmlUtils.escape(us.getEmail()) : "" %>"required>
                        </div>

                        <div class="form-group">
                            <label for="senha">Senha:</label>
                            <input type="password" id="senha" name="senha" value="<%= us != null ? HtmlUtils.escape(us.getSenha()) : "" %>" required>
                            <% if (us != null) { %>
                                <span class="hint">Mantenha como está para preservar a senha atual ou digite uma nova.</span>
                            <% } %>
                        </div>

                        <div class="form-group">
                            <label for="tipo_usuario_id">Perfil (Tipo Usuário):</label>
                            <select id="tipo_usuario_id" name="tipo_usuario_id" required>
                                <% for (TipoUsuario tp : tipos) { %>
                                    <option value="<%= tp.getId() %>" <%= (us != null && us.getTipoUsuarioId() == tp.getId()) ? "selected" : "" %>>
                                        ID <%= tp.getId() %> (Adm: <%= HtmlUtils.escape(tp.getModuloAdministrativo()) %> | Catálogo: <%= HtmlUtils.escape(tp.getModuloCatalogo()) %>)
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="nascimento">Nascimento:</label>
                            <input type="date" id="nascimento" name="nascimento" value="<%= (us != null && us.getNascimento() != null) ? HtmlUtils.escape(us.getNascimento()) : "" %>">
                        </div>

                        <div class="form-group">
                            <label for="telefone">Telefone:</label>
                            <input type="text" pattern="\([0-9]{2}\)\s?[0-9]{4,5}-[0-9]{4}" title="Formato esperado: (16) 99999-9999" id="telefone" name="telefone" value="<%= (us != null && us.getTelefone() != null) ? HtmlUtils.escape(us.getTelefone()) : "" %>" placeholder="(16) 99999-9999">
                        </div>

                        <div class="form-group">
                            <label for="cep">CEP:</label>
                            <input type="text" pattern="[0-9]{5}-[0-9]{3}" title="Formato esperado: 00000-000" id="cep" name="cep" value="<%= (us != null && us.getCep() != null) ? HtmlUtils.escape(us.getCep()) : "" %>" placeholder="00000-000">
                        </div>

                        <div class="form-group">
                            <label for="uf">UF:</label>
                            <input type="text" pattern="[A-Za-z]{2}" title="Sigla do estado com 2 letras (ex.: SP)" id="uf" name="uf" maxlength="2" value="<%= (us != null && us.getUf() != null) ? HtmlUtils.escape(us.getUf()) : "" %>" placeholder="SP">
                        </div>
                    </div>

                    <div class="actions-bar">
                        <input type="submit" value="Salvar">
                        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home/app/adm/usuario.jsp">Cancelar</a>
                    </div>
                </form>
            </div>
        </main>
    </body>
</html>
