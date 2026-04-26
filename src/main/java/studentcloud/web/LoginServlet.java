package studentcloud.web;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import studentcloud.model.User;
import studentcloud.service.AuthService;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(LoginServlet.class.getName());
    private final AuthService authService = new AuthService();

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        User user = authService.authenticate(username, password);
        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user.getUsername());
            session.setAttribute("userId", user.getId());
            session.setAttribute("roles", user.getRoles());

            res.sendRedirect("welcome.jsp");

        } else {
            LOG.log(Level.INFO, "Failed login for username={0}", username);
            res.sendRedirect("login.jsp?msg=error");
        }
    }
}