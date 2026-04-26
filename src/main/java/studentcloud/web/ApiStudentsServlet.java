package studentcloud.web;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import studentcloud.model.Student;
import studentcloud.service.StudentService;
import studentcloud.service.StudentValidator;

@WebServlet("/api/students/*")
public class ApiStudentsServlet extends HttpServlet {

    private static final Gson GSON = new Gson();
    private final StudentService service = new StudentService();
    private final StudentValidator validator = new StudentValidator();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String pathInfo = req.getPathInfo(); // null or "/{id}"
        res.setContentType("application/json");
        res.setCharacterEncoding("UTF-8");

        if (pathInfo == null || "/".equals(pathInfo)) {
            String q = trimOrNull(req.getParameter("q"));
            String dept = trimOrNull(req.getParameter("dept"));
            int page = parseIntOrDefault(req.getParameter("page"), 1);
            int pageSize = clamp(parseIntOrDefault(req.getParameter("pageSize"), 10), 5, 50);
            int offset = Math.max(0, (page - 1) * pageSize);
            String sort = trimOrNull(req.getParameter("sort"));
            String dir = trimOrNull(req.getParameter("dir"));
            boolean asc = !"desc".equalsIgnoreCase(dir);

            int total = service.countStudents(q, dept);
            List<Student> students = service.listStudents(q, dept, pageSize, offset, sort, asc);

            Map<String, Object> payload = new HashMap<>();
            payload.put("page", page);
            payload.put("pageSize", pageSize);
            payload.put("total", total);
            payload.put("students", students);

            res.getWriter().print(GSON.toJson(payload));
            return;
        }

        Integer id = parsePathId(pathInfo);
        if (id == null) {
            res.setStatus(400);
            res.getWriter().print("{\"error\":\"invalid_id\"}");
            return;
        }

        Student s = service.getStudentById(id);
        if (s == null) {
            res.setStatus(404);
            res.getWriter().print("{\"error\":\"not_found\"}");
            return;
        }
        res.getWriter().print(GSON.toJson(s));
    }

    @Override
    protected void doPut(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.setContentType("application/json");
        res.setCharacterEncoding("UTF-8");

        Integer id = parsePathId(req.getPathInfo());
        if (id == null) {
            res.setStatus(400);
            res.getWriter().print("{\"error\":\"invalid_id\"}");
            return;
        }

        Map<?, ?> body = readJsonObject(req);
        String name = bodyString(body, "name");
        String dept = bodyString(body, "department");
        String email = bodyString(body, "email");

        List<String> errors = validator.validate(name, dept, email);
        if (!errors.isEmpty()) {
            res.setStatus(400);
            res.getWriter().print(GSON.toJson(Map.of("error", "validation", "details", errors)));
            return;
        }

        service.updateStudent(new Student(id, name, dept, email));
        res.getWriter().print("{\"ok\":true}");
    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.setContentType("application/json");
        res.setCharacterEncoding("UTF-8");

        Integer id = parsePathId(req.getPathInfo());
        if (id == null) {
            res.setStatus(400);
            res.getWriter().print("{\"error\":\"invalid_id\"}");
            return;
        }

        Integer actorUserId = null;
        Object userIdObj = req.getSession(false) == null ? null : req.getSession(false).getAttribute("userId");
        if (userIdObj instanceof Integer) actorUserId = (Integer) userIdObj;
        else if (userIdObj != null) {
            try { actorUserId = Integer.parseInt(String.valueOf(userIdObj)); } catch (Exception ignored) {}
        }

        service.softDeleteStudent(id, actorUserId);
        res.getWriter().print("{\"ok\":true}");
    }

    private static Integer parsePathId(String pathInfo) {
        if (pathInfo == null) return null;
        String p = pathInfo.startsWith("/") ? pathInfo.substring(1) : pathInfo;
        if (p.isBlank()) return null;
        int slash = p.indexOf('/');
        if (slash >= 0) p = p.substring(0, slash);
        try {
            return Integer.valueOf(Integer.parseInt(p));
        } catch (Exception e) {
            return null;
        }
    }

    private static Map<?, ?> readJsonObject(HttpServletRequest req) throws IOException {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = req.getReader()) {
            String line;
            while ((line = br.readLine()) != null) sb.append(line);
        }
        Object obj = GSON.fromJson(sb.toString(), Object.class);
        if (obj instanceof Map) return (Map<?, ?>) obj;
        return Map.of();
    }

    private static String bodyString(Map<?, ?> body, String key) {
        if (body == null) return null;
        Object v = body.get(key);
        return v == null ? null : String.valueOf(v);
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

