<%@page pageEncoding="UTF-8"%>
<%@page import="model.Usuario"%>
<%@page import="model.TipoUsuario"%>
<%@page import="framework.util.HtmlUtils"%>
<%
    String nomeUsuarioSessao = "";
    if (session != null && session.getAttribute("usuario_sessao") != null) {
        Usuario usuarioSessao = (Usuario) session.getAttribute("usuario_sessao");
        nomeUsuarioSessao = usuarioSessao.getId() + " - " + usuarioSessao.getNome();
    }

    TipoUsuario tipoUsuarioSessao = null;
    if (session != null && session.getAttribute("tipo_usuario_sessao") != null) {
        tipoUsuarioSessao = (TipoUsuario) session.getAttribute("tipo_usuario_sessao");
    }
%>
<header class="navbar">
    <div class="navbar-brand">SGJ &bull; Gerenciamento de Jogos</div>
    <ul class="navbar-menu">
        <li><a href="${pageContext.request.contextPath}/home/app/menu.jsp">Home</a></li>

        <% if (tipoUsuarioSessao != null && "S".equals(tipoUsuarioSessao.getModuloAdministrativo())) { %>
            <li><a href="${pageContext.request.contextPath}/home/app/adm/tipousuario.jsp">Tipos Usuário</a></li>
            <li><a href="${pageContext.request.contextPath}/home/app/adm/usuario.jsp">Usuários</a></li>
            <li><a href="${pageContext.request.contextPath}/home/app/adm/genero.jsp">Gêneros</a></li>
            <li><a href="${pageContext.request.contextPath}/home/app/adm/plataforma.jsp">Plataformas</a></li>
        <% } %>

        <% if (tipoUsuarioSessao != null && "S".equals(tipoUsuarioSessao.getModuloCatalogo())) { %>
            <li><a href="${pageContext.request.contextPath}/home/app/catalogo/jogo.jsp">Jogos</a></li>
        <% } %>

        <li class="navbar-logout">
            <a href="${pageContext.request.contextPath}/home?task=logout"><%= HtmlUtils.escape(nomeUsuarioSessao) %> &bull; Logout</a>
        </li>
    </ul>
</header>
