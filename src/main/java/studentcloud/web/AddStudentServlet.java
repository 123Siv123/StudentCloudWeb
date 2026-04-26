package studentcloud.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import studentcloud.app.DBConnection;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(AddStudentServlet.class.getName());

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                res.sendRedirect("login.jsp");
                return;
            }

            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String dept = req.getParameter("dept");
            String email = req.getParameter("email");

            String sql = "INSERT INTO students (id, name, department, email) VALUES (?, ?, ?, ?)";
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, id);
                ps.setString(2, name);
                ps.setString(3, dept);
                ps.setString(4, email);
                ps.executeUpdate();
            }

            res.sendRedirect("index.jsp?msg=success");

        } catch (SQLException e) {

            if (e.getMessage().contains("Duplicate")) {
                res.sendRedirect("index.jsp?msg=duplicate");
            } else {
                LOG.log(Level.WARNING, "SQL error adding student", e);
                res.sendRedirect("index.jsp?msg=error");
            }

        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error adding student", e);
            res.sendRedirect("index.jsp?msg=error");
        }
    }
}
