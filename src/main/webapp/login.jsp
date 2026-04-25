<!DOCTYPE html>
<html>
<head>
    <title>Login | StudentCloud</title>
    <style>
        body {
            margin:0;
            font-family: Arial;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background: linear-gradient(135deg,#8e2de2,#4a00e0);
        }

        .login-box {
            background:white;
            padding:30px;
            border-radius:12px;
            width:300px;
            text-align:center;
        }

        input {
            width:100%;
            padding:10px;
            margin:10px 0;
            border-radius:8px;
            border:1px solid #ccc;
        }

        button {
            width:100%;
            padding:12px;
            border:none;
            border-radius:25px;
            background:#4a00e0;
            color:white;
            font-weight:bold;
            cursor:pointer;
        }

        .error {
            color:red;
            margin-bottom:10px;
        }
    </style>
</head>
<body>

<div class="login-box">

    <h2>Login</h2>

    <% if("error".equals(request.getParameter("msg"))) { %>
        <div class="error">Invalid Username or Password</div>
    <% } %>

    <form action="login" method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

</div>

</body>
</html>