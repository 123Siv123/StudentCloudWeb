package studentcloud.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import studentcloud.app.DBConnection;

@WebServlet("/health")
public class HealthServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.setContentType("application/json");
        res.setCharacterEncoding("UTF-8");

        String mode = req.getParameter("mode"); // live | ready | null
        boolean checkDb = (mode == null || mode.isBlank() || "ready".equalsIgnoreCase(mode));

        boolean dbOk = true;
        if (checkDb) {
            dbOk = false;
            try (Connection con = DBConnection.getConnection()) {
                dbOk = (con != null && !con.isClosed());
            } catch (Exception ignored) {
                dbOk = false;
            }
        }

        boolean ok = checkDb ? dbOk : true;
        res.setStatus(ok ? 200 : 503);
        try (PrintWriter out = res.getWriter()) {
            out.print("{\"status\":\"" + (ok ? "UP" : "DOWN") + "\",\"mode\":\"" + (checkDb ? "ready" : "live") + "\",\"db\":" + (dbOk ? "true" : "false") + "}");
        }
    }
}

