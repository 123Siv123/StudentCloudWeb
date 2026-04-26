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
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700&display=swap">
    <link rel="stylesheet" href="css/app.css">
</head>
<body>
<% request.setAttribute("_nav", "home"); %>
<%@ include file="partials/appHeader.jspf" %>

  <div class="welcome-hero">
    <div class="welcome-kicker">Institutional Overview</div>
    <div class="welcome-hero__title">Welcome back, <%= String.valueOf(session.getAttribute("user")) %>.</div>
    <div class="welcome-hero__sub">Open your console, manage the directory, or onboard new students.</div>
  </div>

  <div class="welcome-grid">
    <a class="welcome-card" href="dashboard?_nav=dashboard">
      <div class="welcome-card__icon"><span class="ms" aria-hidden="true">dashboard</span></div>
      <div class="welcome-card__title">Dashboard</div>
      <div class="welcome-card__sub">Access high-level metrics and reporting.</div>
      <div class="welcome-card__cta">OPEN CONSOLE <span class="ms" aria-hidden="true">arrow_forward</span></div>
    </a>

    <a class="welcome-card" href="viewStudents?_nav=students">
      <div class="welcome-card__icon"><span class="ms" aria-hidden="true">group</span></div>
      <div class="welcome-card__title">View Students</div>
      <div class="welcome-card__sub">Browse, filter, edit, and manage records.</div>
      <div class="welcome-card__cta">MANAGE DIRECTORY <span class="ms" aria-hidden="true">arrow_forward</span></div>
    </a>

    <a class="welcome-card welcome-card--primary" href="index.jsp?_nav=add">
      <div class="welcome-card__icon welcome-card__icon--primary"><span class="ms" aria-hidden="true">person_add</span></div>
      <div class="welcome-card__title">Add Student</div>
      <div class="welcome-card__sub">Create a new profile through the enrollment form.</div>
      <div class="welcome-card__cta">START ENROLLMENT <span class="ms" aria-hidden="true">add</span></div>
    </a>
  </div>

<%@ include file="partials/appFooter.jspf" %>
</body>
</html>
