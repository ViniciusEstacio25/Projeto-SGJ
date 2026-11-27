<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Menu - Sistema de Gerenciamento de Jogos</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <h1>Painel Principal</h1>
                <p class="subtitle">Bem-vindo ao Sistema de Gerenciamento de Jogos, <strong><%= HtmlUtils.escape(nomeUsuarioSessao) %></strong>.</p>

                <div class="dashboard-grid">
                    <% if (tipoUsuarioSessao != null && "S".equals(tipoUsuarioSessao.getModuloAdministrativo())) { %>
                        <a class="dashboard-tile" href="${pageContext.request.contextPath}/home/app/adm/usuario.jsp">
                            <h3>Usuários</h3>
                            <p>Gerenciar contas, perfis de acesso e senhas SHA-512.</p>
                        </a>
                        <a class="dashboard-tile" href="${pageContext.request.contextPath}/home/app/adm/genero.jsp">
                            <h3>Gêneros</h3>
                            <p>Cadastrar e manter categorias e gêneros dos jogos.</p>
                        </a>
                        <a class="dashboard-tile" href="${pageContext.request.contextPath}/home/app/adm/plataforma.jsp">
                            <h3>Plataformas</h3>
                            <p>Gerenciar consoles, PC e fabricantes cadastrados.</p>
                        </a>
                        <a class="dashboard-tile" href="${pageContext.request.contextPath}/home/app/adm/tipousuario.jsp">
                            <h3>Tipos de Usuário</h3>
                            <p>Configurar permissões dos módulos do sistema.</p>
                        </a>
                    <% } %>

                    <% if (tipoUsuarioSessao != null && "S".equals(tipoUsuarioSessao.getModuloCatalogo())) { %>
                        <a class="dashboard-tile" href="${pageContext.request.contextPath}/home/app/catalogo/jogo.jsp">
                            <h3>Catálogo de Jogos</h3>
                            <p>Gerenciar títulos, códigos SKU, preços e status.</p>
                        </a>
                    <% } %>

                    <% if (tipoUsuarioSessao != null
                            && !"S".equals(tipoUsuarioSessao.getModuloAdministrativo())
                            && !"S".equals(tipoUsuarioSessao.getModuloCatalogo())) { %>
                        <div class="alert">Seu perfil atual não possui módulos administrativos ou de catálogo liberados.</div>
                    <% } %>
                </div>
            </div>
        </main>
    </body>
</html>
