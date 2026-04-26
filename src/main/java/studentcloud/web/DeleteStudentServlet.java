package studentcloud.web;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import studentcloud.service.StudentService;

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(DeleteStudentServlet.class.getName());
    private final StudentService service = new StudentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                res.sendRedirect("login.jsp");
                return;
            }

            String sessionToken = (String) session.getAttribute("csrfToken");
            String requestToken = req.getParameter("csrfToken");
            if (sessionToken == null || requestToken == null || !sessionToken.equals(requestToken)) {
                res.sendRedirect("viewStudents.jsp?msg=csrf");
                return;
            }

            int id = Integer.parseInt(req.getParameter("id"));

            Integer actorUserId = null;
            Object userIdObj = session.getAttribute("userId");
            if (userIdObj instanceof Integer) actorUserId = (Integer) userIdObj;
            else if (userIdObj != null) {
                try { actorUserId = Integer.parseInt(String.valueOf(userIdObj)); } catch (Exception ignored) {}
            }

            service.softDeleteStudent(id, actorUserId);

            res.sendRedirect("viewStudents.jsp?msg=deleted");

        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error deleting student", e);
            res.sendRedirect("viewStudents.jsp?msg=error");
        }
    }
}
