package studentcloud.web;

import java.io.IOException;
import java.security.SecureRandom;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.Set;

@WebFilter("/*")
public class AuthFilter implements Filter {

    private static final SecureRandom RNG = new SecureRandom();

    @Override
    public void init(FilterConfig filterConfig) {
        // no-op
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        if (!(request instanceof HttpServletRequest) || !(response instanceof HttpServletResponse)) {
            chain.doFilter(request, response);
            return;
        }

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getRequestURI();
        String ctx = req.getContextPath();
        String relative = (ctx != null && !ctx.isEmpty() && path.startsWith(ctx)) ? path.substring(ctx.length()) : path;

        if (isPublic(relative)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        boolean loggedIn = session != null && session.getAttribute("user") != null;
        if (!loggedIn) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        ensureCsrf(session);
        req.setAttribute("csrfToken", session.getAttribute("csrfToken"));

        if (!isAuthorized(relative, session)) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // no-op
    }

    private static boolean isPublic(String relativePath) {
        if (relativePath == null) return true;
        if (relativePath.equals("/") || relativePath.isBlank()) return true;

        return relativePath.equals("/login.jsp")
                || relativePath.equals("/login")
                || relativePath.equals("/health")
                || relativePath.startsWith("/images/")
                || relativePath.startsWith("/css/")
                || relativePath.startsWith("/js/")
                || relativePath.endsWith(".png")
                || relativePath.endsWith(".jpg")
                || relativePath.endsWith(".jpeg")
                || relativePath.endsWith(".gif")
                || relativePath.endsWith(".webp")
                || relativePath.endsWith(".ico")
                || relativePath.endsWith(".css")
                || relativePath.endsWith(".js")
                || relativePath.endsWith(".map");
    }

    private static boolean isAuthorized(String relativePath, HttpSession session) {
        if (relativePath == null) return true;

        // Admin-only endpoints (delete/restore/admin APIs)
        if (relativePath.equals("/deleteStudent")
                || relativePath.startsWith("/api/")
                || relativePath.equals("/restoreStudent")) {
            return hasRole(session, "ADMIN");
        }

        return true;
    }

    @SuppressWarnings("unchecked")
    private static boolean hasRole(HttpSession session, String role) {
        Object rolesObj = session.getAttribute("roles");
        if (rolesObj instanceof Set) {
            return ((Set<String>) rolesObj).contains(role);
        }
        return false;
    }

    private static void ensureCsrf(HttpSession session) {
        Object existing = session.getAttribute("csrfToken");
        if (existing instanceof String && !((String) existing).isBlank()) {
            return;
        }
        session.setAttribute("csrfToken", randomToken());
    }

    private static String randomToken() {
        byte[] bytes = new byte[24];
        RNG.nextBytes(bytes);
        return toHex(bytes);
    }

    private static String toHex(byte[] bytes) {
        StringBuilder sb = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) {
            sb.append(Character.forDigit((b >> 4) & 0xF, 16));
            sb.append(Character.forDigit(b & 0xF, 16));
        }
        return sb.toString();
    }
}

