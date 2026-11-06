<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String name=(String) session.getAttribute("name"); String userdd=(String) session.getAttribute("userid");
   String ctx    = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>MU Campus Scheduler - Student Dashboard</title>

<!-- Shared shell: reset, body, .layout/.main/.page-content, welcome text, .divider -->
<link rel="stylesheet" href="<%= ctx %>/base.css">
<!-- This page's own topbar + card styles -->
<link rel="stylesheet" href="<%= ctx %>/student/s_css/student_dashboard.css">
<!-- Dropdown styles (loaded after base.css so its variable fallbacks resolve) -->
<link rel="stylesheet" href="<%= ctx %>/student/s_css/dropdown.css">

<script src="<%= ctx %>/student/s_js/dropdown.js"></script>
</head>
<body>

<div class="layout">
    <div class="main">

        <header class="topbar">
            <div class="brand-title">MU CAMPUS SCHEDULER</div>

            <div class="topbar-right">
                <!-- Dropdown markup lives in dropdown.jsp -->
                <%@ include file="/student/s_pages/dropdown.jsp" %>
            </div>
        </header>

        <div class="page-content">

            <h1 class="welcome-title">Hello, <%= name %>!</h1>
            <p class="welcome-subtitle">What would you like to do today?</p>
            <hr class="divider">

            <main class="grid">

                <article class="card card-blue">
                    <div class="icon">&#128218;</div>
                    <h3>View Class</h3>
                    <p>Check your reserved classes and lab sessions with timings.</p>
                    <a href="<%= ctx %>/student_view_class">View Class</a>
                </article>

                <article class="card card-gold">
                    <div class="icon">&#128205;</div>
                    <h3>View Cabin Location</h3>
                    <p>Find a faculty member and see where their cabin is located.</p>
                    <a href="<%= ctx %>/student_cabin">View Cabin Location</a>
                </article>

            </main>

        </div>
    </div>
</div>


</body>
</html>
