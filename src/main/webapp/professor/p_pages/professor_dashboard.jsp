<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String name=(String) session.getAttribute("name"); String userdd=(String) session.getAttribute("userid");
   String ctx    = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>MU Campus Scheduler - Professor Dashboard</title>

<!-- Shared shell: reset, body, .layout/.main/.page-content, welcome text, .divider -->
<link rel="stylesheet" href="<%= ctx %>/base.css">
<!-- This page's own topbar + card styles -->
<link rel="stylesheet" href="<%= ctx %>/professor/p_css/professor_dashboard.css">
<!-- Dropdown styles (same dropdown used across all dashboards) -->
<link rel="stylesheet" href="<%= ctx %>/professor/p_css/dropdown.css">

<script src="<%= ctx %>/professor/p_js/dropdown.js"></script>
</head>
<body>

<div class="layout">
    <div class="main">

        <header class="topbar">
            <div class="brand-title">MU CAMPUS SCHEDULER</div>

            <div class="topbar-right">
                <!-- Same dropdown.jsp used on every dashboard -->
                <%@ include file="/professor/p_pages/dropdown.jsp" %>
            </div>
        </header>

        <div class="page-content">

            <h1 class="welcome-title">Hello, <%= name %>!</h1>
            <p class="welcome-subtitle">What would you like to do today?</p>
            <hr class="divider">

            <main class="grid">

                <article class="card card-blue">
                    <div class="icon">&#128218;</div>
                    <h3>Reserve Class &amp; Lab</h3>
                    <p>Book a classroom or lab for a lecture, practical or session.</p>
                    <a href="<%= ctx %>/prof_reserve_class">Reserve Class &amp; Lab</a>
                </article>

                <article class="card card-purple">
                    <div class="icon">&#128203;</div>
                    <h3>View Class &amp; Lab</h3>
                    <p>See every class and lab you have reserved, with timings.</p>
                    <a href="<%= ctx %>/prof_view_class">View Class &amp; Lab</a>
                </article>

                <article class="card card-gold">
                    <div class="icon">&#128205;</div>
                    <h3>View Cabin Location</h3>
                    <p>Find a faculty member and see where their cabin is located.</p>
                    <a href="<%= ctx %>/prof_cabin">View Cabin Location</a>
                </article>

                <article class="card card-orange">
                    <div class="icon">&#127963;</div>
                    <h3>Reserve Auditorium</h3>
                    <p>Request the auditorium for seminars, events and guest lectures.</p>
                    <a href="<%= ctx %>/prof_auditorium">Reserve Auditorium</a>
                </article>

            </main>

        </div>
    </div>
</div>


</body>
</html>
