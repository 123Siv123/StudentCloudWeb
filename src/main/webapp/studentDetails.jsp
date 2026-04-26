<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@ page import="studentcloud.model.Student" %>
<%@ page import="studentcloud.web.Html" %>
<%
    Student s = (Student) request.getAttribute("student");
    if (s == null) {
        response.sendRedirect("viewStudents");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Details | StudentCloud</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700&display=swap">
    <link rel="stylesheet" href="css/app.css">
</head>
<body>
<% request.setAttribute("_nav", "students"); %>
<%@ include file="partials/appHeader.jspf" %>

<div class="page-header">
  <div class="page-header__left">
    <div class="breadcrumbs">
      <a href="viewStudents?_nav=students">Students</a>
      <span class="ms" aria-hidden="true">chevron_right</span>
      <span>Profile Details</span>
    </div>
    <div class="page-title">Student Profile</div>
  </div>
  <div class="page-header__actions">
    <a class="btn btn-secondary" href="viewStudents?_nav=students">
      <span class="ms" aria-hidden="true">arrow_back</span>
      Back to List
    </a>
    <a class="btn btn-primary" href="editStudent?id=<%= s.getId() %>">
      <span class="ms" aria-hidden="true">edit</span>
      Edit Record
    </a>
  </div>
</div>

<div class="profile-grid">
  <div class="profile-card profile-card--wide">
    <div class="profile-avatar" aria-hidden="true">
      <div class="profile-avatar__img"><span class="ms" aria-hidden="true">person</span></div>
      <div class="profile-avatar__badge">Enrolled</div>
    </div>
    <div class="profile-main">
      <div class="profile-field profile-field--full">
        <div class="profile-label">Full Name</div>
        <div class="profile-value profile-value--h2"><%= Html.escape(s.getName()) %></div>
      </div>

      <div class="profile-field">
        <div class="profile-label">Student ID</div>
        <div class="profile-value"><%= s.getId() %></div>
      </div>
      <div class="profile-field">
        <div class="profile-label">Department</div>
        <div class="profile-value"><%= Html.escape(s.getDepartment()) %></div>
      </div>
      <div class="profile-field">
        <div class="profile-label">University Email</div>
        <div class="profile-value"><%= Html.escape(s.getEmail()) %></div>
      </div>
      <div class="profile-field">
        <div class="profile-label">Record</div>
        <div class="profile-value">Active</div>
      </div>
    </div>
  </div>

  <div class="profile-stats">
    <div class="stat-card">
      <div class="stat-top">
        <div class="stat-label">Cumulative GPA</div>
        <span class="ms" aria-hidden="true">school</span>
      </div>
      <div class="stat-value">—</div>
      <div class="stat-sub">Not tracked</div>
    </div>
    <div class="stat-card">
      <div class="stat-top">
        <div class="stat-label">Attendance</div>
        <span class="ms" aria-hidden="true">event_available</span>
      </div>
      <div class="stat-value">—</div>
      <div class="stat-sub">Not tracked</div>
    </div>
  </div>
</div>

<%@ include file="partials/appFooter.jspf" %>
</body>
</html>

