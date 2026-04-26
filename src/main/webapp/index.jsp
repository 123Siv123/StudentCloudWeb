<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%><!DOCTYPE html>

<html>
<head>
    <title>Add Student | StudentCloud</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700&display=swap">
    <link rel="stylesheet" href="css/app.css">
</head>

<body>
<% request.setAttribute("_nav", "add"); %>
<%@ include file="partials/appHeader.jspf" %>

<%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
  <div class="alert alert-success">
    <div>Student added successfully!</div>
  </div>
<%
    } else if ("duplicate".equals(msg)) {
%>
  <div class="alert alert-danger">
    <div>Student ID already exists!</div>
  </div>
<%
    } else if ("error".equals(msg)) {
%>
  <div class="alert alert-danger">
    <div>Error adding student!</div>
  </div>
<%
    }
%>

<div class="page-header">
  <div class="page-header__left">
    <div class="page-title">Enroll New Student</div>
    <div class="page-subtitle">Create a new student profile in the database</div>
  </div>
  <div class="page-header__actions">
    <a class="btn btn-secondary" href="viewStudents?_nav=students">View Students</a>
  </div>
</div>

<div class="form-shell">
  <div class="form-shell__note">
    <div class="note">
      <div class="note__icon"><span class="ms" aria-hidden="true">info</span></div>
      <div class="note__body">
        <div class="note__title">Notice</div>
        <div class="note__text">Student ID will be validated against the registry upon submission. Ensure the email is unique.</div>
      </div>
    </div>
  </div>

  <form class="form-shell__form" action="addStudent" method="post">
    <div class="form-grid cols-2">
      <div class="form-group">
        <div class="form-label">Student ID <span class="required">*</span></div>
        <div class="field-icon">
          <span class="ms" aria-hidden="true">badge</span>
          <input class="form-control" type="number" name="id" required placeholder="e.g. 1001">
        </div>
        <div class="help-text">Unique institutional identifier.</div>
      </div>

      <div class="form-group">
        <div class="form-label">Full name <span class="required">*</span></div>
        <div class="field-icon">
          <span class="ms" aria-hidden="true">person</span>
          <input class="form-control" type="text" name="name" required placeholder="Enter student's name">
        </div>
        <div class="help-text">As it appears on official documents.</div>
      </div>

      <div class="form-group">
        <div class="form-label">Department <span class="required">*</span></div>
        <div class="field-icon">
          <span class="ms" aria-hidden="true">account_balance</span>
          <input class="form-control" type="text" name="dept" required placeholder="e.g. AI">
        </div>
        <div class="help-text">Primary academic division.</div>
      </div>

      <div class="form-group">
        <div class="form-label">Email address <span class="required">*</span></div>
        <div class="field-icon">
          <span class="ms" aria-hidden="true">mail</span>
          <input class="form-control" type="email" name="email" required placeholder="student@university.edu">
        </div>
        <div class="help-text">Primary communication channel.</div>
      </div>
    </div>

    <div class="form-actions form-actions--split">
      <a class="btn btn-secondary" href="welcome.jsp?_nav=home">Cancel</a>
      <button class="btn btn-primary" type="submit">
        <span class="ms" aria-hidden="true">person_add</span>
        Add Student
      </button>
    </div>
  </form>
</div>

<%@ include file="partials/appFooter.jspf" %>

</body>
</html>
