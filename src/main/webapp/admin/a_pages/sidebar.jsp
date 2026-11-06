<%--
    sidebar.jsp — include on every page.
    Requires a String variable "activePage" set beforehand, e.g.:
        <% String activePage = "register_student"; %>
        <%@ include file="/common/sidebar.jsp" %>
--%>
<%
    if (activePage == null) { activePage = ""; }
    String ctx2    = request.getContextPath();
%>
<button class="sidebar-toggle-btn" id="sidebarToggleBtn" aria-label="Toggle sidebar">
    <i class="fa-solid fa-bars"></i>
</button>

<div class="sidebar-backdrop" id="sidebarBackdrop"></div>

<aside class="sidebar" id="sidebar">
    <div class="sidebar-brand">
        <div class="logo-circle"><i class="fa-solid fa-building-columns"></i></div>
        <div class="brand-name">MU Campus Scheduler</div>
    </div>

    <ul class="sidebar-nav">
        <li>
            <a href="<%= ctx2 %>/admin/a_pages/admin_d.jsp" class="<%= activePage.equals("dashboard") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-house"></i></span> Dashboard
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/admin/a_pages/register_student.jsp" class="<%= activePage.equals("register_student") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-user-plus"></i></span> Register New Student
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/admin/a_pages/register_professor.jsp" class="<%= activePage.equals("register_professor") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-user"></i></span> Register New Professor
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/reserve_class" class="<%= activePage.equals("reserve_class") ? "active" : "" %>">
                <span class="icon"><i class="fa-regular fa-calendar-check"></i></span> Reserve Class
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/view_class" class="<%= activePage.equals("view_class") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-clipboard-list"></i></span> View Class
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/faculty" class="<%= activePage.equals("cabin_location") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-location-dot"></i></span> Add or Change Cabin Location
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/admin_auditorium" class="<%= activePage.equals("admin_auditorium") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-building-columns"></i></span> Confirm Auditorium
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/admin/a_pages/change_professor_details.jsp" class="<%= activePage.equals("change_professor") ? "active" : "" %>">
                <span class="icon"><i class="fa-regular fa-clock"></i></span> Change Professor Details
            </a>
        </li>
        <li>
            <a href="<%= ctx2 %>/admin/a_pages/change_student_details.jsp" class="<%= activePage.equals("change_student") ? "active" : "" %>">
                <span class="icon"><i class="fa-solid fa-id-card"></i></span> Change Student Details
            </a>
        </li>
    </ul>

    <hr class="sidebar-divider">

    <ul class="sidebar-footer">
        <li>
            <a href="/mucampusscheduler/pages/logout.jsp">
                <span class="icon"><i class="fa-solid fa-right-from-bracket"></i></span> Logout
            </a>
        </li>
    </ul>
</aside>
