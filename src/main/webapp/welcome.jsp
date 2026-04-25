<%@ page contentType="text/html;charset=UTF-8" %>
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
    <title>Welcome | StudentCloud</title>
    <link rel="manifest" href="manifest.json">
    

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            height: 100vh;
            padding-top: 80px;

            /* 🌈 NEW GRADIENT BACKGROUND */
            background: linear-gradient(135deg, #8e2de2, #4a00e0);

            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }

        .welcome-box {
            text-align: center;
            background: rgba(0, 0, 0, 0.35);
            padding: 50px;
            border-radius: 12px;
            width: 420px;
        }

        /* 🖼️ LOGO IMAGE */
        .logo {
            width: 120px;
            margin-bottom: 20px;
        }

        h1 {
            font-size: 40px;
            margin-bottom: 10px;
        }

        p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        a.button {
            text-decoration: none;
            background: #00e676;
            color: black;
            padding: 14px 30px;
            border-radius: 30px;
            font-size: 18px;
            font-weight: bold;
            transition: 0.3s;
            display: inline-block;
        }

        a.button:hover {
            background: #00c853;
            transform: scale(1.05);
        }
        /* NAVBAR */
.navbar {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 60px;
    background: linear-gradient(90deg, #5f2c82, #49a09d);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 30px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    z-index: 1000;
}

.logo-text {
    font-size: 22px;
    font-weight: bold;
    color: white;
}

.nav-links a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    font-size: 16px;
    transition: 0.3s;
}
.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 30px;
}

.nav-links {
    display: flex;
}

.nav-links a {
    margin-left: 20px;
    color: white;
    text-decoration: none;
    font-weight: bold;
}
.nav-links a:hover {
    color: #00e676;
}
   .navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 30px;
    flex-wrap: wrap; /* 🔥 IMPORTANT */
}

.nav-links a {
    margin: 10px;
    color: white;
    text-decoration: none;
    font-weight: bold;
}     
    </style>
</head>

<body>
<body>

<div class="nav-links">
    
</div>

<!-- YOUR EXISTING PAGE CONTENT BELOW -->


<div class="welcome-box">

    <!-- ✅ LOGO HERE -->
    <img src="images/logo.png" style="
    display:block;
    margin:0 auto 20px auto;
    width:100px;">

    <h1>Welcome to StudentCloud</h1>

    <p>Manage students easily using cloud-based technology</p>
   
<a href="dashboard.jsp" style="
display:inline-block;
background:white;
color:#4a00e0;
padding:12px 25px;
border-radius:25px;
font-weight:bold;
text-decoration:none;
margin:10px;">
📊 Dashboard
</a>
    <!-- BUTTON -->
    <a class="button" href="index.jsp">Add Student</a>
</div>


</body>
</html>
