package studentcloud.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import studentcloud.app.DBConnection;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String dept = req.getParameter("dept");
            String email = req.getParameter("email");

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO students VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);
            ps.setString(2, name);
            ps.setString(3, dept);
            ps.setString(4, email);

            ps.executeUpdate();

            res.sendRedirect("index.jsp?msg=success");

        } catch (SQLException e) {

            if (e.getMessage().contains("Duplicate")) {
                res.sendRedirect("index.jsp?msg=duplicate");
            } else {
                res.sendRedirect("index.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("index.jsp?msg=error");
        }
    }
}
