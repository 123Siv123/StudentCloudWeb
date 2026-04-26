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

@WebServlet("/viewStudents")
public class ViewStudentsServlet extends HttpServlet {

    private final StudentService service = new StudentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String q = trimOrNull(req.getParameter("q"));
        String dept = trimOrNull(req.getParameter("dept"));

        int page = parseIntOrDefault(req.getParameter("page"), 1);
        int pageSize = clamp(parseIntOrDefault(req.getParameter("pageSize"), 10), 5, 50);
        int offset = Math.max(0, (page - 1) * pageSize);

        String sort = trimOrNull(req.getParameter("sort"));
        String dir = trimOrNull(req.getParameter("dir"));
        boolean asc = !"desc".equalsIgnoreCase(dir);

        int total = service.countStudents(q, dept);
        int totalPages = (int) Math.ceil(total / (double) pageSize);
        if (totalPages < 1) totalPages = 1;
        if (page > totalPages) {
            page = totalPages;
            offset = Math.max(0, (page - 1) * pageSize);
        }

        List<Student> students = service.listStudents(q, dept, pageSize, offset, sort, asc);
        req.setAttribute("students", students);
        req.setAttribute("q", q == null ? "" : q);
        req.setAttribute("dept", dept == null ? "" : dept);
        req.setAttribute("page", page);
        req.setAttribute("pageSize", pageSize);
        req.setAttribute("total", total);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("sort", sort == null ? "id" : sort);
        req.setAttribute("dir", asc ? "asc" : "desc");
        req.getRequestDispatcher("/viewStudents.jsp").forward(req, res);
    }

    private static String trimOrNull(String s) {
        if (s == null) return null;
        String t = s.trim();
        return t.isEmpty() ? null : t;
    }

    private static int parseIntOrDefault(String s, int dflt) {
        try {
            return Integer.parseInt(s);
        } catch (Exception e) {
            return dflt;
        }
    }

    private static int clamp(int v, int min, int max) {
        return Math.max(min, Math.min(max, v));
    }
}

