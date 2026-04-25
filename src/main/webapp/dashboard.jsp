<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="studentcloud.app.DBConnection" %>

<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <title>Dashboard | StudentCloud</title>

    <style>
        body {
            margin:0;
            font-family: Arial;
            background: linear-gradient(135deg,#8e2de2,#4a00e0);
            color:white;
            padding:40px;
        }

        h1 {
            text-align:center;
            margin-bottom:30px;
        }

        .cards {
            display:flex;
            justify-content:center;
            gap:20px;
            flex-wrap:wrap;
        }

        .card {
            background:white;
            color:#4a00e0;
            padding:25px;
            border-radius:15px;
            width:220px;
            text-align:center;
            box-shadow:0 10px 30px rgba(0,0,0,0.3);
        }

        .card h2 {
            margin:10px 0;
        }

        .btns {
            text-align:center;
            margin-top:30px;
        }

        .btns a {
            text-decoration:none;
            background:white;
            color:#4a00e0;
            padding:12px 25px;
            margin:10px;
            border-radius:25px;
            font-weight:bold;
        }

        .logout {
            position:absolute;
            top:20px;
            right:30px;
            background:white;
            color:#4a00e0;
            padding:10px 20px;
            border-radius:20px;
            text-decoration:none;
            font-weight:bold;
        }
    </style>
</head>

<body>

<a href="logout" class="logout">Logout</a>

<h1>📊 Dashboard</h1>

<div class="cards">

<%
    int total = 0;
    int aids = 0;
    int ai = 0;
    int ds = 0;

    try {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();

        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM students");
        if(rs1.next()) total = rs1.getInt(1);

        ResultSet rs2 = st.executeQuery("SELECT department, COUNT(*) FROM students GROUP BY department");
        while(rs2.next()){
            String dept = rs2.getString(1).toLowerCase();
            int count = rs2.getInt(2);

            if(dept.contains("aids")) aids = count;
            else if(dept.contains("ai")) ai = count;
            else if(dept.contains("ds")) ds = count;
        }

        con.close();
    } catch(Exception e){
        out.println("<p>Error loading data</p>");
    }
%>

    <div class="card">
        <h3>Total Students</h3>
        <h2><%= total %></h2>
    </div>

    <div class="card">
        <h3>AIDS</h3>
        <h2><%= aids %></h2>
    </div>

    <div class="card">
        <h3>AI</h3>
        <h2><%= ai %></h2>
    </div>

    <div class="card">
        <h3>DS</h3>
        <h2><%= ds %></h2>
    </div>

</div>

<div class="btns">
    <a href="index.jsp">➕ Add Student</a>
    <a href="viewStudents.jsp">📋 View Students</a>
</div>

</body>
</html>