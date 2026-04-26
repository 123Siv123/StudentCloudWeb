<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@ page import="java.util.List" %>
<%@ page import="studentcloud.model.Student" %>
<%!
    private static String escapeHtml(String s) {
        if (s == null) return "";
        StringBuilder out = new StringBuilder(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '&': out.append("&amp;"); break;
                case '<': out.append("&lt;"); break;
                case '>': out.append("&gt;"); break;
                case '"': out.append("&quot;"); break;
                case '\'': out.append("&#x27;"); break;
                default: out.append(c);
            }
        }
        return out.toString();
    }
%>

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
            List<Student> students = (List<Student>) request.getAttribute("students");
            if (students == null) {
                out.println("<tr><td colspan='5'>Open this page via <b>/viewStudents</b></td></tr>");
            } else if (students.isEmpty()) {
                out.println("<tr><td colspan='5'>No students found</td></tr>");
            } else {
                for (Student s : students) {
        %>
        <tr class="student-row">
            <td><%= s.getId() %></td>
            <td><%= escapeHtml(s.getName()) %></td>
            <td><%= escapeHtml(s.getDepartment()) %></td>
            <td><%= escapeHtml(s.getEmail()) %></td>
            <td>
                <form action="deleteStudent" method="post" style="display:inline;"
                      onsubmit="return confirm('Delete this student?');">
                    <input type="hidden" name="id" value="<%= s.getId() %>">
                    <input type="hidden" name="csrfToken" value="<%= String.valueOf(session.getAttribute("csrfToken")) %>">
                    <button type="submit" style="background:none;border:none;color:red;font-weight:bold;cursor:pointer;">
                        Delete
                    </button>
                </form>
            </td>
        </tr>
        <%
                }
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