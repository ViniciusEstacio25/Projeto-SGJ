<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Jogo"%>
<%@page import="model.JogoDAO"%>
<%@page import="model.Genero"%>
<%@page import="model.GeneroDAO"%>
<%@page import="model.Plataforma"%>
<%@page import="model.PlataformaDAO"%>
<%@page import="model.Usuario"%>
<%@page import="model.UsuarioDAO"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cadastro de Jogo - SGJ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <body>
        <%
            String action = "new";
            Jogo j = null;
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                j = new JogoDAO().getUnique(Integer.parseInt(idParam));
                if (j != null) {
                    action = "update";
                }
            }
            ArrayList<Genero> generos = new GeneroDAO().getAll();
            ArrayList<Plataforma> plataformas = new PlataformaDAO().getAll();
            ArrayList<Usuario> usuarios = new UsuarioDAO().getAll();
        %>
        <%@include file="/home/app/modulos.jsp"%>

        <main class="container">
            <div class="card">
                <h1><%= j != null ? "Alterar Jogo" : "Novo Jogo" %></h1>

                <form action="${pageContext.request.contextPath}/home?task=jogo&action=<%= action %>" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="id">ID:</label>
                            <input type="text" pattern="[0-9]+" title="Informe apenas números" id="id" name="id" value="<%= j != null ? j.getId() : "" %>" required <%= j != null ? "readonly" : "" %>>
                        </div>

                        <div class="form-group">
                            <label for="titulo">Título:</label>
                            <input type="text" id="titulo" name="titulo" maxlength="100" value="<%= j != null ? HtmlUtils.escape(j.getTitulo()) : "" %>"required>
                        </div>

                        <div class="form-group">
                            <label for="codigo_sku">Código SKU:</label>
                            <input type="text" pattern="[A-Za-z]{3}-[0-9]{4}" title="Padrão: 3 letras, hífen e 4 números (ex.: JOG-0001)" id="codigo_sku" name="codigo_sku" value="<%= j != null ? HtmlUtils.escape(j.getCodigoSku()) : "" %>"required>
                        </div>

                        <div class="form-group">
                            <label for="ano_lancamento">Ano de Lançamento:</label>
                            <input type="text" pattern="(19[7-9][0-9]|20[0-3][0-9])" title="Informe um ano válido entre 1970 e 2039" id="ano_lancamento" name="ano_lancamento" value="<%= j != null ? j.getAnoLancamento() : "" %>"required>
                        </div>

                        <div class="form-group">
                            <label for="preco">Preço (R$):</label>
                            <input type="number" min="0.00" step="0.01" id="preco" name="preco" value="<%= j != null ? j.getPreco() : "" %>" placeholder="0.00" required>
                        </div>

                        <div class="form-group">
                            <label for="classificacao">Classificação Indicativa:</label>
                            <select id="classificacao" name="classificacao" required>
                                <option value="L" <%= (j != null && "L".equals(j.getClassificacao())) ? "selected" : "" %>>L (Livre)</option>
                                <option value="10" <%= (j != null && "10".equals(j.getClassificacao())) ? "selected" : "" %>>10 anos</option>
                                <option value="12" <%= (j != null && "12".equals(j.getClassificacao())) ? "selected" : "" %>>12 anos</option>
                                <option value="14" <%= (j != null && "14".equals(j.getClassificacao())) ? "selected" : "" %>>14 anos</option>
                                <option value="16" <%= (j != null && "16".equals(j.getClassificacao())) ? "selected" : "" %>>16 anos</option>
                                <option value="18" <%= (j != null && "18".equals(j.getClassificacao())) ? "selected" : "" %>>18 anos</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="status">Status:</label>
                            <select id="status" name="status" required>
                                <option value="Disponivel" <%= (j != null && "Disponivel".equals(j.getStatus())) ? "selected" : "" %>>Disponível</option>
                                <option value="Jogando" <%= (j != null && "Jogando".equals(j.getStatus())) ? "selected" : "" %>>Jogando</option>
                                <option value="Zerado" <%= (j != null && "Zerado".equals(j.getStatus())) ? "selected" : "" %>>Zerado</option>
                                <option value="Lista de Desejos" <%= (j != null && "Lista de Desejos".equals(j.getStatus())) ? "selected" : "" %>>Lista de Desejos</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="genero_id">Gênero:</label>
                            <select id="genero_id" name="genero_id" required>
                                <% for (Genero g : generos) { %>
                                    <option value="<%= g.getId() %>" <%= (j != null && j.getGeneroId() == g.getId()) ? "selected" : "" %>>
                                        <%= HtmlUtils.escape(g.getNome()) %>
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="plataforma_id">Plataforma:</label>
                            <select id="plataforma_id" name="plataforma_id" required>
                                <% for (Plataforma p : plataformas) { %>
                                    <option value="<%= p.getId() %>" <%= (j != null && j.getPlataformaId() == p.getId()) ? "selected" : "" %>>
                                        <%= HtmlUtils.escape(p.getSigla() + " - " + p.getNome()) %>
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="usuario_id">Usuário Responsável:</label>
                            <select id="usuario_id" name="usuario_id" required>
                                <% for (Usuario u : usuarios) { %>
                                    <option value="<%= u.getId() %>" <%= (j != null && j.getUsuarioId() == u.getId()) ? "selected" : "" %>>
                                        <%= u.getId() + " - " + HtmlUtils.escape(u.getNome()) %>
                                    </option>
                                <% } %>
                            </select>
                        </div>
                    </div>

                    <div class="actions-bar">
                        <input type="submit" value="Salvar">
                        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home/app/catalogo/jogo.jsp">Cancelar</a>
                    </div>
                </form>
            </div>
        </main>
    </body>
</html>
