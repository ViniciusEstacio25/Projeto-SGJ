package controller;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import model.TipoUsuario;

public class FiltroAdm implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        Filter.super.init(filterConfig);
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession sessao = httpRequest.getSession(false);

        if (sessao == null || sessao.getAttribute("tipo_usuario_sessao") == null) {
            httpResponse.sendError(403);
            return;
        }

        TipoUsuario tp = (TipoUsuario) sessao.getAttribute("tipo_usuario_sessao");
        if ("S".equals(tp.getModuloAdministrativo())) {
            chain.doFilter(request, response);
        } else {
            httpResponse.sendError(403);
        }
    }

    @Override
    public void destroy() {
        Filter.super.destroy();
    }
}
