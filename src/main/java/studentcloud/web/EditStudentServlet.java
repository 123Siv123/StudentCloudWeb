package studentcloud.web;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import studentcloud.model.Student;
import studentcloud.service.StudentService;
import studentcloud.service.StudentValidator;

@WebServlet("/editStudent")
public class EditStudentServlet extends HttpServlet {

    private final StudentService service = new StudentService();
    private final StudentValidator validator = new StudentValidator();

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
        req.getRequestDispatcher("/editStudent.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (Exception e) {
            res.sendRedirect("viewStudents?msg=invalid");
            return;
        }

        String name = req.getParameter("name");
        String dept = req.getParameter("dept");
        String email = req.getParameter("email");

        List<String> errors = validator.validate(name, dept, email);
        if (!errors.isEmpty()) {
            req.setAttribute("errors", errors);
            req.setAttribute("student", new Student(id, name, dept, email));
            req.getRequestDispatcher("/editStudent.jsp").forward(req, res);
            return;
        }

        service.updateStudent(new Student(id, name, dept, email));
        res.sendRedirect("viewStudents?msg=updated");
    }
}

