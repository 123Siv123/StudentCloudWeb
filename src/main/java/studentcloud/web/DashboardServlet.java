package studentcloud.web;

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import studentcloud.service.StudentService;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final StudentService service = new StudentService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int total = service.countAllStudents();
        Map<String, Integer> byDept = service.countByDepartment();

        int aids = getCount(byDept, "aids");
        int ai = getCount(byDept, "ai");
        int ds = getCount(byDept, "ds");

        req.setAttribute("total", total);
        req.setAttribute("aids", aids);
        req.setAttribute("ai", ai);
        req.setAttribute("ds", ds);

        req.getRequestDispatcher("/dashboard.jsp").forward(req, res);
    }

    private static int getCount(Map<String, Integer> map, String key) {
        if (map == null) return 0;
        Integer v = map.get(key);
        return v == null ? 0 : v;
    }
}

