<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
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

        /* 🔍 SEARCH */
        #searchInput {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: 1px solid #ccc;
            margin-bottom: 20px;
            outline: none;
        }

        #searchInput:focus {
            border-color: #4a00e0;
            box-shadow: 0 0 8px rgba(74,0,224,0.4);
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
        }

        /* 📱 MOBILE */
        @media (max-width: 768px) {
            table {
                display: block;
                overflow-x: auto;
                white-space: nowrap;
            }
        }
    </style>
</head>

<body>

<h1>Student List</h1>

<div class="card">

    <!-- 🔍 SEARCH BAR -->
    <input type="text" id="searchInput" placeholder="Search by name or department..."
           onkeyup="filterStudents()">

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Department</th>
            <th>Email</th>
            <th>Action</th>
        </tr>

        <%
            try {
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM students");

                while (rs.next()) {
        %>
        <tr class="student-row">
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
                out.println("<tr><td colspan='5'>Error loading students</td></tr>");
            }
        %>
    </table>
</div>

<div class="back">
    <a href="welcome.jsp">Back to Welcome</a>
</div>

<!-- 🔥 SEARCH SCRIPT -->
<script>
function filterStudents() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let rows = document.getElementsByClassName("student-row");

    for (let i = 0; i < rows.length; i++) {
        let text = rows[i].innerText.toLowerCase();

        if (text.includes(input)) {
            rows[i].style.display = "";
        } else {
            rows[i].style.display = "none";
        }
    }
}
</script>


</body>
</html>