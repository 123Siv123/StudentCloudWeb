<!DOCTYPE html>
<html>
<head>
    <title>Login | StudentCloud</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700&display=swap">
    <link rel="stylesheet" href="css/app.css">
</head>
<body>
<div class="login-shell">
  <div class="login-card">
    <div class="login-card__top">
      <div class="login-title">Sign in</div>
      <div class="login-subtitle">Access the StudentCloud portal</div>
    </div>

    <div class="login-card__body">
      <% if("error".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-danger">
          Invalid username or password
        </div>
      <% } %>

      <form action="login" method="post">
        <div style="margin-bottom:12px;">
          <div class="form-label">Username</div>
          <div class="field-icon">
            <span class="ms" aria-hidden="true">person</span>
            <input class="form-control" type="text" name="username" placeholder="admin" required>
          </div>
        </div>
        <div style="margin-bottom:16px;">
          <div class="form-label">Password</div>
          <div class="field-icon">
            <span class="ms" aria-hidden="true">lock</span>
            <input class="form-control" type="password" name="password" placeholder="••••••••" required>
          </div>
        </div>
        <button class="btn btn-primary" type="submit" style="width:100%;height:44px;">
          Sign In
          <span class="ms" aria-hidden="true">login</span>
        </button>
      </form>
    </div>
  </div>
</div>

</body>
</html>