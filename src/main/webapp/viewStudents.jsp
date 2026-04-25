<%@ page import="java.sql.*" %>
<%@ page import="studentcloud.app.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Students | StudentCloud</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #8e2de2, #4a00e0);
            padding: 40px;
        }

        h1 {
            text-align: center;
            color: white;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            max-width: 900px;
            margin: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #8e2de2;
            color: white;
            padding: 12px;
            text-align: center;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f3e9ff;
            transition: 0.3s;
        }

        .back {
            text-align: center;
            margin-top: 25px;
        }

        .back a {
            text-decoration: none;
            background: linear-gradient(135deg, #8e2de2, #4a00e0);
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: bold;
            transition: 0.3s;
        }

        .back a:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }
        /* 📱 MOBILE RESPONSIVE */
@media (max-width: 768px) {

    /* NAVBAR */
    .navbar {
        flex-direction: column;
        height: auto;
        padding: 10px;
    }

    .nav-links {
        margin-top: 10px;
    }

    .nav-links a {
        margin: 10px;
        font-size: 18px;
        display: inline-block;
    }

    /* WELCOME BOX */
    .welcome-box {
        width: 90%;
        padding: 30px 20px;
    }

    h1 {
        font-size: 28px;
    }

    p {
        font-size: 16px;
    }

    /* BUTTONS */
    a.button, button {
        width: 100%;
        padding: 14px;
        font-size: 18px;
    }

    /* FORMS */
    input, select {
        width: 100%;
        font-size: 16px;
    }

    /* STUDENT CARDS */
    .student-card {
        width: 100%;
        margin-bottom: 15px;
    }

    /* TABLE → SCROLL */
    table {
        display: block;
        overflow-x: auto;
        white-space: nowrap;
    }
}
        
    </style>
</head>

<body>
<%
    String msg = request.getParameter("msg");
    if ("deleted".equals(msg)) {
%>
    <div class="alert success">
        Student deleted successfully!
    </div>
<%
    } else if ("error".equals(msg)) {
%>
    <div class="alert error">
        Error deleting student
    </div>
<%
    }
%>


<h1>Student List</h1>

<div class="card">
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Department</th>
            <th>Email</th>
        </tr>

        <%
            try {
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM students");

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("department") %></td>
            <td><%= rs.getString("email") %></td>
            <td>
        <a href="deleteStudent?id=<%= rs.getInt("id") %>"
           onclick="return confirm('Delete this student?');"
           style="color:red; font-weight:bold;">
           Delete
        </a>
    </td>
        </tr>
        <%
                }
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='4'>Error loading students</td></tr>");
            }
        %>
    </table>
</div>

<div class="back">
    <a href="welcome.jsp">Back to Welcome</a>
</div>

</body>
</html>
