package studentcloud.web;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import studentcloud.service.StudentService;

@WebServlet("/restoreStudent")
public class RestoreStudentServlet extends HttpServlet {

    private final StudentService service = new StudentService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String sessionToken = (String) session.getAttribute("csrfToken");
        String requestToken = req.getParameter("csrfToken");
        if (sessionToken == null || requestToken == null || !sessionToken.equals(requestToken)) {
            res.sendRedirect("viewStudents?msg=csrf");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (Exception e) {
            res.sendRedirect("viewStudents?msg=invalid");
            return;
        }

        Integer actorUserId = null;
        Object userIdObj = session.getAttribute("userId");
        if (userIdObj instanceof Integer) actorUserId = (Integer) userIdObj;
        else if (userIdObj != null) {
            try { actorUserId = Integer.parseInt(String.valueOf(userIdObj)); } catch (Exception ignored) {}
        }

        service.restoreStudent(id, actorUserId);
        res.sendRedirect("viewStudents?msg=restored");
    }
}

