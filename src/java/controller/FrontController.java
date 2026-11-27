package controller;

import framework.log.ExceptionLogTrack;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.regex.Pattern;
import model.Genero;
import model.GeneroDAO;
import model.Jogo;
import model.JogoDAO;
import model.Plataforma;
import model.PlataformaDAO;
import model.TipoUsuario;
import model.TipoUsuarioDAO;
import model.Usuario;
import model.UsuarioDAO;

public class FrontController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String task = req.getParameter("task");

        try {
            if (task == null) {
                doDefault(req, resp);
                return;
            }

            switch (task) {
                case "login":
                    doDefault(req, resp);
                    break;
                case "logout":
                    doGetLogout(req, resp);
                    break;
                case "tipousuario":
                    if (requireAccess(req, resp, true, false)) {
                        doGetTipoUsuario(req, resp);
                    }
                    break;
                case "usuario":
                    if (requireAccess(req, resp, true, false)) {
                        doGetUsuario(req, resp);
                    }
                    break;
                case "genero":
                    if (requireAccess(req, resp, true, false)) {
                        doGetGenero(req, resp);
                    }
                    break;
                case "plataforma":
                    if (requireAccess(req, resp, true, false)) {
                        doGetPlataforma(req, resp);
                    }
                    break;
                case "jogo":
                    if (requireAccess(req, resp, false, true)) {
                        doGetJogo(req, resp);
                    }
                    break;
                default:
                    doDefault(req, resp);
            }
        } catch (Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String task = req.getParameter("task");

        try {
            if (task == null) {
                doDefault(req, resp);
                return;
            }

            switch (task) {
                case "login":
                    doPostLogin(req, resp);
                    break;
                case "tipousuario":
                    if (requireAccess(req, resp, true, false)) {
                        doPostTipoUsuario(req, resp);
                    }
                    break;
                case "usuario":
                    if (requireAccess(req, resp, true, false)) {
                        doPostUsuario(req, resp);
                    }
                    break;
                case "genero":
                    if (requireAccess(req, resp, true, false)) {
                        doPostGenero(req, resp);
                    }
                    break;
                case "plataforma":
                    if (requireAccess(req, resp, true, false)) {
                        doPostPlataforma(req, resp);
                    }
                    break;
                case "jogo":
                    if (requireAccess(req, resp, false, true)) {
                        doPostJogo(req, resp);
                    }
                    break;
                default:
                    doDefault(req, resp);
            }
        } catch (Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
            throw new ServletException(ex);
        }
    }

    private boolean requireAccess(HttpServletRequest req, HttpServletResponse resp, boolean adminRequired, boolean catalogoRequired) throws ServletException, IOException {
        HttpSession sessao = req.getSession(false);
        if (sessao == null || sessao.getAttribute("usuario_sessao") == null || sessao.getAttribute("tipo_usuario_sessao") == null) {
            req.setAttribute("msg", "Faça o login para continuar!");
            req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
            return false;
        }

        TipoUsuario tp = (TipoUsuario) sessao.getAttribute("tipo_usuario_sessao");
        if (adminRequired && !"S".equals(tp.getModuloAdministrativo())) {
            resp.sendError(403);
            return false;
        }
        if (catalogoRequired && !"S".equals(tp.getModuloCatalogo())) {
            resp.sendError(403);
            return false;
        }
        return true;
    }

    private void doDefault(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
    }

    private void doGetLogout(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession sessao = req.getSession(false);
        if (sessao != null) {
            sessao.removeAttribute("tipo_usuario_sessao");
            sessao.removeAttribute("usuario_sessao");
            sessao.invalidate();
        }
        req.setAttribute("msg", "Logout realizado com sucesso.");
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
    }

    private void doPostLogin(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String idParam = req.getParameter("id");
        String senha = req.getParameter("senha");

        if (idParam == null || !Pattern.matches("\\d+", idParam) || senha == null || senha.isEmpty()) {
            req.setAttribute("msg", "Informe um ID numérico e a senha.");
            req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
            return;
        }

        int id = Integer.parseInt(idParam);

        UsuarioDAO dao = new UsuarioDAO();
        Usuario us = dao.getUnique(id);

        Usuario usTry = new Usuario(id);
        usTry.setSenha(senha);

        Cookie cookieId = new Cookie("id", String.valueOf(id));
        cookieId.setMaxAge(60 * 10);
        cookieId.setHttpOnly(true);
        resp.addCookie(cookieId);

        if (us != null && us.getSenha().equals(usTry.getSenha())) {
            TipoUsuario usTp = new TipoUsuarioDAO().getUnique(us.getTipoUsuarioId());

            HttpSession sessao = req.getSession(false);
            if (sessao != null) {
                sessao.invalidate();
            }

            sessao = req.getSession(true);
            sessao.setMaxInactiveInterval(60 * 15);
            sessao.setAttribute("tipo_usuario_sessao", usTp);
            sessao.setAttribute("usuario_sessao", us);

            req.getRequestDispatcher("/home/app/menu.jsp").forward(req, resp);
        } else {
            req.setAttribute("msg", "ID e/ou senha incorreto(s)!");
            req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
        }
    }

    private void doGetTipoUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new TipoUsuarioDAO().delete(new TipoUsuario(id));
        }
        req.getRequestDispatcher("/home/app/adm/tipousuario.jsp").forward(req, resp);
    }

    private void doPostTipoUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        int id = Integer.parseInt(req.getParameter("id"));

        String moduloAdm = req.getParameter("modulo_administrativo");
        if (moduloAdm == null) moduloAdm = "N";

        String moduloCatalogo = req.getParameter("modulo_catalogo");
        if (moduloCatalogo == null) moduloCatalogo = "N";

        TipoUsuario tp = new TipoUsuario(id);
        tp.setModuloAdministrativo(moduloAdm);
        tp.setModuloCatalogo(moduloCatalogo);

        TipoUsuarioDAO dao = new TipoUsuarioDAO();
        if ("new".equals(action)) {
            dao.insert(tp);
        } else if ("update".equals(action)) {
            dao.update(tp);
        }

        req.getRequestDispatcher("/home/app/adm/tipousuario.jsp").forward(req, resp);
    }

    private void doGetUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new UsuarioDAO().delete(new Usuario(id));
        }
        req.getRequestDispatcher("/home/app/adm/usuario.jsp").forward(req, resp);
    }

    private void doPostUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        int id = Integer.parseInt(req.getParameter("id"));
        String nome = req.getParameter("nome");
        String email = req.getParameter("email");
        String senha = req.getParameter("senha");
        int tipoUsuarioId = Integer.parseInt(req.getParameter("tipo_usuario_id"));

        validateRegex(email, "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$", "E-mail inválido.");

        String nascimento = blankToNull(req.getParameter("nascimento"));
        String telefone = blankToNull(req.getParameter("telefone"));
        if (telefone != null) {
            validateRegex(telefone, "^\\(\\d{2}\\)\\s?\\d{4,5}-\\d{4}$", "Telefone deve seguir o padrão (DD) 99999-9999.");
        }

        String cep = blankToNull(req.getParameter("cep"));
        if (cep != null) {
            validateRegex(cep, "^\\d{5}-\\d{3}$", "CEP deve seguir o padrão 00000-000.");
        }

        String uf = blankToNull(req.getParameter("uf"));
        if (uf != null) {
            uf = uf.toUpperCase();
            validateRegex(uf, "^[A-Z]{2}$", "UF deve conter 2 letras maiúsculas.");
        }

        Usuario us = new Usuario(id);
        us.setNome(nome);
        us.setEmail(email);

        if (senha != null && Pattern.matches("^[0-9a-fA-F]{128}$", senha)) {
            us.setSenhaHash(senha);
        } else {
            us.setSenha(senha);
        }

        us.setTipoUsuarioId(tipoUsuarioId);
        us.setNascimento(nascimento);
        us.setTelefone(telefone);
        us.setCep(cep);
        us.setUf(uf);

        UsuarioDAO dao = new UsuarioDAO();
        if ("new".equals(action)) {
            dao.insert(us);
        } else if ("update".equals(action)) {
            dao.update(us);
        }

        req.getRequestDispatcher("/home/app/adm/usuario.jsp").forward(req, resp);
    }

    private void doGetGenero(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new GeneroDAO().delete(new Genero(id));
        }
        req.getRequestDispatcher("/home/app/adm/genero.jsp").forward(req, resp);
    }

    private void doPostGenero(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        int id = Integer.parseInt(req.getParameter("id"));
        String nome = req.getParameter("nome");
        String descricao = blankToNull(req.getParameter("descricao"));

        validateRegex(nome, "^[A-Za-zÀ-ÿ0-9\\s\\-]{2,45}$", "Nome do gênero inválido.");

        Genero g = new Genero(id);
        g.setNome(nome);
        g.setDescricao(descricao);

        GeneroDAO dao = new GeneroDAO();
        if ("new".equals(action)) {
            dao.insert(g);
        } else if ("update".equals(action)) {
            dao.update(g);
        }

        req.getRequestDispatcher("/home/app/adm/genero.jsp").forward(req, resp);
    }

    private void doGetPlataforma(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new PlataformaDAO().delete(new Plataforma(id));
        }
        req.getRequestDispatcher("/home/app/adm/plataforma.jsp").forward(req, resp);
    }

    private void doPostPlataforma(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        int id = Integer.parseInt(req.getParameter("id"));
        String nome = req.getParameter("nome");
        String fabricante = req.getParameter("fabricante");
        String sigla = req.getParameter("sigla");

        if (sigla != null) {
            sigla = sigla.toUpperCase();
        }
        validateRegex(sigla, "^[A-Z0-9]{2,10}$", "Sigla deve ter de 2 a 10 caracteres alfanuméricos maiúsculos.");

        Plataforma p = new Plataforma(id);
        p.setNome(nome);
        p.setFabricante(fabricante);
        p.setSigla(sigla);

        PlataformaDAO dao = new PlataformaDAO();
        if ("new".equals(action)) {
            dao.insert(p);
        } else if ("update".equals(action)) {
            dao.update(p);
        }

        req.getRequestDispatcher("/home/app/adm/plataforma.jsp").forward(req, resp);
    }

    private void doGetJogo(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new JogoDAO().delete(new Jogo(id));
        }
        req.getRequestDispatcher("/home/app/catalogo/jogo.jsp").forward(req, resp);
    }

    private void doPostJogo(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");
        int id = Integer.parseInt(req.getParameter("id"));
        String titulo = req.getParameter("titulo");
        String codigoSku = req.getParameter("codigo_sku");
        int anoLancamento = Integer.parseInt(req.getParameter("ano_lancamento"));
        double preco = Double.parseDouble(req.getParameter("preco"));
        String classificacao = req.getParameter("classificacao");
        String status = req.getParameter("status");
        int generoId = Integer.parseInt(req.getParameter("genero_id"));
        int plataformaId = Integer.parseInt(req.getParameter("plataforma_id"));
        int usuarioId = Integer.parseInt(req.getParameter("usuario_id"));

        if (codigoSku != null) {
            codigoSku = codigoSku.toUpperCase();
        }
        validateRegex(codigoSku, "^[A-Z]{3}-\\d{4}$", "SKU deve seguir o padrão AAA-0000.");
        validateRegex(String.valueOf(anoLancamento), "^(19[7-9]\\d|20[0-3]\\d)$", "Ano deve estar entre 1970 e 2039.");
        validateRegex(classificacao, "^(L|10|12|14|16|18)$", "Classificação inválida.");

        Jogo j = new Jogo(id);
        j.setTitulo(titulo);
        j.setCodigoSku(codigoSku);
        j.setAnoLancamento(anoLancamento);
        j.setPreco(preco);
        j.setClassificacao(classificacao);
        j.setStatus(status);
        j.setGeneroId(generoId);
        j.setPlataformaId(plataformaId);
        j.setUsuarioId(usuarioId);

        JogoDAO dao = new JogoDAO();
        if ("new".equals(action)) {
            dao.insert(j);
        } else if ("update".equals(action)) {
            dao.update(j);
        }

        req.getRequestDispatcher("/home/app/catalogo/jogo.jsp").forward(req, resp);
    }

    private String blankToNull(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        return value.trim();
    }

    private void validateRegex(String value, String regex, String errorMessage) {
        if (value == null || !Pattern.matches(regex, value)) {
            throw new IllegalArgumentException(errorMessage);
        }
    }
}
