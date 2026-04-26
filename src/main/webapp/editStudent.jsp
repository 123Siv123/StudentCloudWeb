<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@ page import="java.util.List" %>
<%@ page import="studentcloud.model.Student" %>
<%@ page import="studentcloud.web.Html" %>
<%
    Student s = (Student) request.getAttribute("student");
    if (s == null) {
        response.sendRedirect("viewStudents");
        return;
    }
    List<String> errors = (List<String>) request.getAttribute("errors");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student | StudentCloud</title>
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
      <span>Edit Student</span>
    </div>
    <div class="page-title">Edit Student Profile</div>
    <div class="page-subtitle">Modify enrollment details and department association</div>
  </div>
  <div class="page-header__actions">
    <a class="btn btn-secondary" href="student?id=<%= s.getId() %>">
      <span class="ms" aria-hidden="true">arrow_back</span>
      Back
    </a>
  </div>
</div>

<div class="edit-grid">
  <div class="edit-card">
    <% if (errors != null && !errors.isEmpty()) { %>
      <div class="alert alert-danger" style="margin-bottom:14px;">
        <div style="font-weight:800;margin-bottom:6px;">Fix the following</div>
        <% for (String e : errors) { %>
          <div><%= Html.escape(e) %></div>
        <% } %>
      </div>
    <% } %>

    <form action="editStudent" method="post">
      <input type="hidden" name="id" value="<%= s.getId() %>">

      <div class="form-grid cols-2">
        <div class="form-group">
          <div class="form-label">Student ID</div>
          <input class="form-control" type="text" value="<%= s.getId() %>" disabled>
        </div>
        <div class="form-group">
          <div class="form-label">Status</div>
          <input class="form-control" type="text" value="Active" disabled>
        </div>

        <div class="form-group" style="grid-column:1 / -1;">
          <div class="form-label">Full name <span class="required">*</span></div>
          <div class="field-icon">
            <span class="ms" aria-hidden="true">person</span>
            <input class="form-control" type="text" name="name" value="<%= Html.escape(s.getName()) %>" required>
          </div>
        </div>

        <div class="form-group">
          <div class="form-label">Email <span class="required">*</span></div>
          <div class="field-icon">
            <span class="ms" aria-hidden="true">mail</span>
            <input class="form-control" type="email" name="email" value="<%= Html.escape(s.getEmail()) %>" required>
          </div>
        </div>

        <div class="form-group">
          <div class="form-label">Department <span class="required">*</span></div>
          <div class="field-icon">
            <span class="ms" aria-hidden="true">account_balance</span>
            <input class="form-control" type="text" name="dept" value="<%= Html.escape(s.getDepartment()) %>" required>
          </div>
        </div>
      </div>

      <div class="form-actions form-actions--split">
        <a class="btn btn-secondary" href="viewStudents?_nav=students">Cancel</a>
        <button class="btn btn-primary" type="submit">
          <span class="ms" aria-hidden="true">save</span>
          Save Changes
        </button>
      </div>
    </form>
  </div>

  <div class="edit-side">
    <div class="side-card">
      <div class="side-avatar" aria-hidden="true"><span class="ms">person</span></div>
      <div class="side-name"><%= Html.escape(s.getName()) %></div>
      <div class="side-sub">Record ID: <span class="mono"><%= s.getId() %></span></div>
      <div class="side-metrics">
        <div class="side-metric">
          <div class="side-metric__label">Department</div>
          <div class="side-metric__value"><%= Html.escape(s.getDepartment()) %></div>
        </div>
        <div class="side-metric">
          <div class="side-metric__label">Email</div>
          <div class="side-metric__value"><%= Html.escape(s.getEmail()) %></div>
        </div>
      </div>
    </div>
  </div>
</div>

<%@ include file="partials/appFooter.jspf" %>
</body>
</html>

