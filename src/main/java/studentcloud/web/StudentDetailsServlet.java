package studentcloud.web;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import studentcloud.model.Student;
import studentcloud.service.StudentService;

@WebServlet("/student")
public class StudentDetailsServlet extends HttpServlet {

    private final StudentService service = new StudentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (Exception e) {
            res.sendRedirect("viewStudents?msg=invalid");
            return;
        }

        Student s = service.getStudentById(id);
        if (s == null) {
            res.sendRedirect("viewStudents?msg=notfound");
            return;
        }

        req.setAttribute("student", s);
        req.getRequestDispatcher("/studentDetails.jsp").forward(req, res);
    }
}

