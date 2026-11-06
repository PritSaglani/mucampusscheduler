<%--
    dropdown.jsp — topbar with admin avatar + dropdown menu.
    Include on every page. Optional "pageTitle" String variable
    can be set beforehand to change the topbar heading:
        <% String pageTitle = "Register New Student"; %>
        <%@ include file="/common/dropdown.jsp" %>
--%>
<%
    String adminName = (String) session.getAttribute("name");
    String ct = request.getContextPath();
%>
<header class="topbar">
    <div class="topbar-left">
        <!-- left zone intentionally empty; toggle button lives outside the topbar -->
    </div>

    <div class="topbar-center">
        <span class="topbar-title">MU Campus Scheduler</span>
    </div>

    <div class="topbar-right">
        <div class="admin-info" id="adminInfo">
            <div class="admin-avatar"><i class="fa-regular fa-user"></i></div>
            <div class="admin-text">
                <span class="admin-name"><%= adminName %></span>
            </div>
            <span class="chevron" id="adminChevron"><i class="fa-solid fa-chevron-down"></i></span>

            <!-- Admin dropdown menu -->
            <div class="admin-dropdown" id="adminDropdown">
                <a href="<%= ct %>/admin_profile" class="admin-dropdown-item">
                    <span class="icon"><i class="fa-regular fa-user"></i></span> Profile
                </a>
                <a href="<%= ct %>/users" class="admin-dropdown-item">
                    <span class="icon"><i class="fa-solid fa-users"></i></span> Users
                </a>
                <a href="<%= ct %>/terms_conditions.jsp" class="admin-dropdown-item">
                    <span class="icon"><i class="fa-solid fa-file-contract"></i></span> Terms and Conditions
                </a>
                <hr class="admin-dropdown-divider">
                <a href="<%= ct %>/logout_servlet" class="admin-dropdown-item">
                    <span class="icon"><i class="fa-solid fa-right-from-bracket"></i></span> Logout
                </a>
            </div>
        </div>
    </div>
</header>
