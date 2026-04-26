package studentcloud.web;

import java.io.IOException;
import java.util.UUID;
import java.util.logging.Level;
import java.util.logging.Logger;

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

@WebFilter("/*")
public class RequestLoggingFilter implements Filter {

    private static final Logger LOG = Logger.getLogger(RequestLoggingFilter.class.getName());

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

        String requestId = UUID.randomUUID().toString();
        long startNs = System.nanoTime();

        try {
            chain.doFilter(request, response);
        } finally {
            long ms = (System.nanoTime() - startNs) / 1_000_000L;
            HttpSession session = req.getSession(false);
            String user = session == null ? null : String.valueOf(session.getAttribute("user"));
            if ("null".equals(user)) user = null;

            String msg = "requestId=" + requestId
                    + " method=" + req.getMethod()
                    + " path=" + req.getRequestURI()
                    + " status=" + res.getStatus()
                    + " durationMs=" + ms
                    + (user == null ? "" : " user=" + user);

            LOG.log(Level.INFO, msg);
        }
    }

    @Override
    public void destroy() {
        // no-op
    }
}

