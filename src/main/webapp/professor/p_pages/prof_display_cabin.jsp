<%@ page contentType="text/html; charset=UTF-8" language="java" import="java.util.List" %>
<%
    String ctx = request.getContextPath();

    // Change this to your real servlet endpoint
    String searchUrl = ctx + "/prof_cabin";

    List<String> names     = (List<String>) request.getAttribute("facultyNames");
    List<String> locations = (List<String>) request.getAttribute("locations");

    // If the page is opened directly, go through the servlet to load data
    if (names == null || locations == null) {
        response.sendRedirect(searchUrl);
        return;
    }

    String searchTerm = (String) request.getAttribute("searchTerm");
    if (searchTerm == null) searchTerm = "";
    boolean searching = !searchTerm.trim().isEmpty();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cabin Locations | MU Campus Scheduler</title>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<!-- Shared shell: reset, body, .layout/.main/.page-content, welcome text, .divider -->
<link rel="stylesheet" href="<%= ctx %>/base.css">
<!-- This page's own card styles (view-only variant) -->
<link rel="stylesheet" href="<%= ctx %>/professor/p_css/prof_cabin_display.css">
<!-- Same dropdown used across the student pages -->
<link rel="stylesheet" href="<%= ctx %>/professor/p_css/dropdown.css">

<script src="<%= ctx %>/professor/p_js/dropdown.js"></script>
</head>
<body>

<div class="layout">
    <div class="main">

        <header class="topbar">
            <div class="brand-title">MU CAMPUS SCHEDULER</div>

            <div class="topbar-right">
                 <%@ include file="/professor/p_pages/dropdown.jsp" %>
            </div>
        </header>

        <div class="page-content">

            <div class="cabin-head">
                <div>
                    <h1 class="welcome-title">Cabin Locations</h1>
                    <p class="welcome-subtitle">Find a faculty member and see where their cabin is.</p>
                </div>
            </div>
            <hr class="divider">

            <!-- Search -->
            <form class="cabin-search" action="<%= searchUrl %>" method="get">
                <i class="fa-solid fa-magnifying-glass"></i>
                <input type="search" name="facultyName" value="<%= searchTerm %>"
                       placeholder="Search faculty name" autocomplete="off">
                <button type="submit" class="cabin-btn cabin-btn-dark">Search</button>
                <% if (searching) { %>
                    <a class="cabin-clear" href="<%= searchUrl %>">Show all</a>
                <% } %>
            </form>

            <p class="cabin-count">
                <% if (searching) { %>
                    <%= names.size() %> result(s) for &ldquo;<%= searchTerm %>&rdquo;
                <% } else { %>
                    <%= names.size() %> faculty
                <% } %>
            </p>

            <% if (names.isEmpty()) { %>
                <div class="cabin-empty">
                    <% if (searching) { %>
                        <p class="cabin-empty-title">No faculty found</p>
                        <p>Check the spelling, or <a href="<%= searchUrl %>">show the full list</a>.</p>
                    <% } else { %>
                        <p class="cabin-empty-title">No cabin locations added yet</p>
                        <p>Check back later once the admin has added them.</p>
                    <% } %>
                </div>
            <% } else { %>

            <ul class="cabin-list">
                <% for (int i = 0; i < names.size(); i++) {
                       String name = names.get(i);
                       String loc  = locations.get(i);
                       boolean hasLoc = loc != null && !loc.trim().isEmpty(); //to check whether location is entered or not
                %>
                <li class="cabin-row">
                    <span class="cabin-name"><%= name %></span>

                    <span class="cabin-plate <%= hasLoc ? "" : "cabin-plate-empty" %>">
                        <%= hasLoc ? loc : "Not assigned" %>
                    </span>
                </li>
                <% } %>
            </ul>

            <% } %>
        </div>
    </div>
</div>

</body>
</html>
