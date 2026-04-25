<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%><!DOCTYPE html>

<html>
<head>
    <title>Add Student | StudentCloud</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #8e2de2, #4a00e0);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background: white;
            width: 420px;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            text-align: center;
            position: relative;
        }

        h2 {
            color: #4a00e0;
            margin-bottom: 20px;
        }

        .input-group {
            margin-bottom: 15px;
            text-align: left;
        }

        .input-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        .input-group input {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .btn {
            width: 100%;
            background: linear-gradient(135deg, #8e2de2, #4a00e0);
            color: white;
            border: none;
            padding: 14px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 30px;
            cursor: pointer;
            margin-top: 10px;
        }

        /* ✅ MESSAGE BOX */
        .msg {
            margin-bottom: 15px;
            font-weight: bold;
            padding: 12px;
            border-radius: 8px;
        }

        .success {
            color: #1b5e20;
            background: #c8e6c9;
        }

        .error {
            color: #b71c1c;
            background: #ffcdd2;
        }

        /* TOP RIGHT BUTTON */
        .top-right {
            position: absolute;
            top: -60px;
            right: 0;
        }

        .view-btn {
            text-decoration: none;
            background: white;
            color: #4a00e0;
            padding: 10px 22px;
            border-radius: 25px;
            font-weight: bold;
            box-shadow: 0 6px 15px rgba(0,0,0,0.25);
        }

        .back {
            margin-top: 15px;
        }

        .back a {
            text-decoration: none;
            color: #4a00e0;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="card">

    <!-- VIEW STUDENTS BUTTON -->
    <div class="top-right">
        <a href="viewStudents.jsp" class="view-btn">View Students</a>
    </div>

    <!-- ✅ MESSAGE HANDLING (ONLY ONCE) -->
    <%
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
    %>
        <div class="msg success">Student added successfully!</div>
    <%
        } else if ("duplicate".equals(msg)) {
    %>
        <div class="msg error">Student ID already exists!</div>
    <%
        } else if ("error".equals(msg)) {
    %>
        <div class="msg error">Error adding student!</div>
    <%
        }
    %>

    <h2>Add Student</h2>

    <form action="addStudent" method="post">

        <div class="input-group">
            <label>Student ID</label>
            <input type="number" name="id" required>
        </div>

        <div class="input-group">
            <label>Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="input-group">
            <label>Department</label>
            <input type="text" name="dept" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <button class="btn" type="submit">Add Student</button>
    </form>

    <div class="back">
        <a href="welcome.jsp">Back to Welcome</a>
    </div>

</div>

</body>
</html>
