<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.lang.Integer" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <title>Dashboard | StudentCloud</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700&display=swap">
    <link rel="stylesheet" href="css/app.css">
</head>

<body>
<% request.setAttribute("_nav", "dashboard"); %>
<%@ include file="partials/appHeader.jspf" %>

<%
    int total = (request.getAttribute("total") == null) ? 0 : ((Integer) request.getAttribute("total")).intValue();
    int aids = (request.getAttribute("aids") == null) ? 0 : ((Integer) request.getAttribute("aids")).intValue();
    int ai = (request.getAttribute("ai") == null) ? 0 : ((Integer) request.getAttribute("ai")).intValue();
    int ds = (request.getAttribute("ds") == null) ? 0 : ((Integer) request.getAttribute("ds")).intValue();
%>

<div class="page-header">
  <div class="page-header__left">
    <div class="page-title">Dashboard</div>
    <div class="page-subtitle">High-level student metrics</div>
  </div>
  <div class="page-header__actions">
    <a class="btn btn-secondary" href="index.jsp?_nav=add">Add Student</a>
    <a class="btn btn-primary" href="viewStudents?_nav=students">View Students</a>
  </div>
</div>

<div class="bento-grid">
  <div class="bento-card bento-card--wide">
    <div class="bento-card__top">
      <div class="bento-kicker">Total Enrollment</div>
      <div class="bento-chip bento-chip--success">
        <span class="ms" aria-hidden="true">trending_up</span>
        +12.5%
      </div>
    </div>
    <div class="bento-value"><%= total %></div>
    <div class="sparkline" aria-hidden="true">
      <div class="sparkbar" style="height:40%"></div>
      <div class="sparkbar" style="height:60%"></div>
      <div class="sparkbar" style="height:55%"></div>
      <div class="sparkbar" style="height:80%"></div>
      <div class="sparkbar" style="height:70%"></div>
      <div class="sparkbar sparkbar--accent" style="height:95%"></div>
      <div class="sparkbar sparkbar--accent" style="height:90%"></div>
    </div>
  </div>

  <div class="bento-card">
    <div class="bento-icon bento-icon--blue"><span class="ms" aria-hidden="true">psychology</span></div>
    <div class="bento-kicker">AIDS</div>
    <div class="bento-value bento-value--sm"><%= aids %></div>
    <div class="bento-sub">Artificial Intelligence &amp; Data Science</div>
  </div>

  <div class="bento-card">
    <div class="bento-icon bento-icon--indigo"><span class="ms" aria-hidden="true">smart_toy</span></div>
    <div class="bento-kicker">AI</div>
    <div class="bento-value bento-value--sm"><%= ai %></div>
    <div class="bento-sub">Artificial Intelligence Core</div>
  </div>

  <div class="bento-card">
    <div class="bento-icon bento-icon--teal"><span class="ms" aria-hidden="true">database</span></div>
    <div class="bento-kicker">DS</div>
    <div class="bento-value bento-value--sm"><%= ds %></div>
    <div class="bento-sub">Data Science &amp; Analytics</div>
  </div>
</div>

<%@ include file="partials/appFooter.jspf" %>

</body>
</html>