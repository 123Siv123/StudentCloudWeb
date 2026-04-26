<%
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@ page import="java.util.List" %>
<%@ page import="studentcloud.model.Student" %>
<%@ page import="java.util.Set" %>
<%@ page import="studentcloud.web.Html" %>
<%
    String q = (request.getAttribute("q") == null) ? "" : String.valueOf(request.getAttribute("q"));
    String dept = (request.getAttribute("dept") == null) ? "" : String.valueOf(request.getAttribute("dept"));
    int curPage = (request.getAttribute("page") == null) ? 1 : ((Integer) request.getAttribute("page")).intValue();
    int totalPages = (request.getAttribute("totalPages") == null) ? 1 : ((Integer) request.getAttribute("totalPages")).intValue();
    int total = (request.getAttribute("total") == null) ? 0 : ((Integer) request.getAttribute("total")).intValue();

    @SuppressWarnings("unchecked")
    Set<String> roles = (Set<String>) session.getAttribute("roles");
    boolean isAdmin = roles != null && roles.contains("ADMIN");
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Students | StudentCloud</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700&display=swap">
    <link rel="stylesheet" href="css/app.css">
</head>

<body>
<% request.setAttribute("_nav", "students"); %>
<%@ include file="partials/appHeader.jspf" %>

<div class="page-header">
  <div class="page-header__left">
    <div class="page-title">Students</div>
    <div class="page-subtitle">Search, browse, and manage student records</div>
  </div>
  <div class="page-header__actions">
    <a class="btn btn-primary" href="index.jsp?_nav=add">
      <span class="ms" aria-hidden="true">add</span>
      Add Student
    </a>
  </div>
</div>

<div class="table-shell">
  <div class="table-shell__filters">
    <form class="table-filters" action="viewStudents" method="get">
      <input type="hidden" name="_nav" value="students">
      <div class="table-search">
        <span class="ms table-search__icon" aria-hidden="true">search</span>
        <input class="table-search__input" type="text" name="q" value="<%= Html.escape(q) %>" placeholder="Filter by name or email...">
      </div>
      <div class="table-select">
        <input class="table-select__input" type="text" name="dept" value="<%= Html.escape(dept) %>" placeholder="Department">
      </div>
      <button class="btn btn-secondary" type="submit">
        <span class="ms" aria-hidden="true">filter_list</span>
        Apply
      </button>
      <a class="btn btn-secondary" href="viewStudents?_nav=students">Reset</a>
    </form>
  </div>

  <div class="table-shell__meta">
    <div class="table-meta">
      <span>Showing</span>
      <strong><%= total %></strong>
      <span>students</span>
      <span class="dot" aria-hidden="true"></span>
      <span>Page</span>
      <strong><%= curPage %></strong>
      <span>/</span>
      <strong><%= totalPages %></strong>
    </div>
    <div class="table-pager">
      <% if (curPage > 1) { %>
        <a class="icon-pill" href="viewStudents?_nav=students&q=<%= java.net.URLEncoder.encode(q, "UTF-8") %>&dept=<%= java.net.URLEncoder.encode(dept, "UTF-8") %>&page=1" title="First">
          <span class="ms" aria-hidden="true">first_page</span>
        </a>
        <a class="icon-pill" href="viewStudents?_nav=students&q=<%= java.net.URLEncoder.encode(q, "UTF-8") %>&dept=<%= java.net.URLEncoder.encode(dept, "UTF-8") %>&page=<%= (curPage - 1) %>" title="Previous">
          <span class="ms" aria-hidden="true">chevron_left</span>
        </a>
      <% } else { %>
        <span class="icon-pill disabled" title="First"><span class="ms" aria-hidden="true">first_page</span></span>
        <span class="icon-pill disabled" title="Previous"><span class="ms" aria-hidden="true">chevron_left</span></span>
      <% } %>

      <% if (curPage < totalPages) { %>
        <a class="icon-pill" href="viewStudents?_nav=students&q=<%= java.net.URLEncoder.encode(q, "UTF-8") %>&dept=<%= java.net.URLEncoder.encode(dept, "UTF-8") %>&page=<%= (curPage + 1) %>" title="Next">
          <span class="ms" aria-hidden="true">chevron_right</span>
        </a>
        <a class="icon-pill" href="viewStudents?_nav=students&q=<%= java.net.URLEncoder.encode(q, "UTF-8") %>&dept=<%= java.net.URLEncoder.encode(dept, "UTF-8") %>&page=<%= totalPages %>" title="Last">
          <span class="ms" aria-hidden="true">last_page</span>
        </a>
      <% } else { %>
        <span class="icon-pill disabled" title="Next"><span class="ms" aria-hidden="true">chevron_right</span></span>
        <span class="icon-pill disabled" title="Last"><span class="ms" aria-hidden="true">last_page</span></span>
      <% } %>
    </div>
  </div>

  <div class="table-shell__table">
      <table class="data-table data-table--dense">
        <thead>
          <tr>
            <th data-sort="id">ID</th>
            <th data-sort="name">Name</th>
            <th data-sort="department">Department</th>
            <th data-sort="email">Email</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>

        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            if (students == null) {
                out.println("<tr><td colspan='5'>Open this page via <b>/viewStudents</b></td></tr>");
            } else if (students.isEmpty()) {
                out.println("<tr><td colspan='5'>No students found</td></tr>");
            } else {
                for (Student s : students) {
        %>
        <tr class="student-row">
            <td><%= s.getId() %></td>
            <td><%= Html.escape(s.getName()) %></td>
            <td><%= Html.escape(s.getDepartment()) %></td>
            <td><%= Html.escape(s.getEmail()) %></td>
            <td>
              <div class="row-actions">
                <a class="icon-action" href="student?id=<%= s.getId() %>" title="View">
                  <span class="ms" aria-hidden="true">visibility</span>
                </a>
                <a class="icon-action" href="editStudent?id=<%= s.getId() %>" title="Edit">
                  <span class="ms" aria-hidden="true">edit</span>
                </a>
                <% if (isAdmin) { %>
                  <form action="deleteStudent" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= s.getId() %>">
                    <input type="hidden" name="csrfToken" value="<%= String.valueOf(session.getAttribute("csrfToken")) %>">
                    <button class="icon-action icon-action--danger" type="submit" title="Delete" onclick="return confirm('Soft delete this student?');">
                      <span class="ms" aria-hidden="true">delete</span>
                    </button>
                  </form>
                <% } %>
              </div>
            </td>
        </tr>
        <%
                }
            }
        %>
        </tbody>
      </table>
  </div>
</div>

<%@ include file="partials/appFooter.jspf" %>
</body>
</html>