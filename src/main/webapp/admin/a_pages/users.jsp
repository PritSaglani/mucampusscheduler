<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String ctx = request.getContextPath();

    // Read the counts directly as Strings (servlet must set them as Strings)
    String totalAdmin     = String.valueOf(request.getAttribute("admin"));
    String totalStudent   = String.valueOf(request.getAttribute("student"));
    String totalProfessor = String.valueOf(request.getAttribute("professor"));

    // Show 0 if the servlet did not set a value
    if (totalAdmin == null)     totalAdmin = "0";
    if (totalStudent == null)   totalStudent = "0";
    if (totalProfessor == null) totalProfessor = "0";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>MU Campus Scheduler - Users</title>

  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

  <!-- Shared shell first, then page-specific styles -->
  <link rel="stylesheet" href="<%= ctx %>/base.css">
  <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
  <link rel="stylesheet" href="<%= ctx %>/admin/a_css/users.css">

  <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
</head>
<body>

<div class="layout">


  <div class="main">

    <%@ include file="/admin/a_pages/dropdown.jsp" %>

    <div class="page-content">

      <h1 class="welcome-title">Users</h1>
      <p class="welcome-subtitle">A quick count of everyone registered on the campus system.</p>
      <hr class="divider">

      <div class="user-stats">

        <div class="stat-card stat-admin">
          <div class="stat-icon"><i class="fa-solid fa-user-shield"></i></div>
          <h2 class="stat-title">Total Admins</h2>
          <p class="stat-count"><%= totalAdmin %></p>
          <p class="stat-desc">Administrators managing the campus system.</p>
        </div>

        <div class="stat-card stat-student">
          <div class="stat-icon"><i class="fa-solid fa-user-graduate"></i></div>
          <h2 class="stat-title">Total Students</h2>
          <p class="stat-count"><%= totalStudent %></p>
          <p class="stat-desc">Students registered on the campus system.</p>
        </div>

        <div class="stat-card stat-professor">
          <div class="stat-icon"><i class="fa-solid fa-chalkboard-user"></i></div>
          <h2 class="stat-title">Total Professors</h2>
          <p class="stat-count"><%= totalProfessor %></p>
          <p class="stat-desc">Professors available for classes and sessions.</p>
        </div>

      </div>

    </div>
  </div>
</div>

</body>
</html>
