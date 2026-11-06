<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String pname=(String) session.getAttribute("name");
%>
<head>
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<div class="profile-menu">

    <button class="profile-trigger" type="button" aria-haspopup="true" aria-expanded="false">
        <span class="avatar"><i class="fa-regular fa-user" aria-hidden="true"></i></span>
        <span class="pname"><%= pname %></span>
        <span class="caret"><i class="fa-solid fa-chevron-down" aria-hidden="true"></i></span>
    </button>

    <div class="profile-list" role="menu" aria-label="Account menu">
        <a href="<%= ctx %>/professor/p_pages/professor_dashboard.jsp" role="menuitem">
            <span class="ico"><i class="fa-solid fa-house" aria-hidden="true"></i></span>Dashboard
        </a>
        <a href="<%= ctx %>/professor_profile" role="menuitem">
            <span class="ico"><i class="fa-regular fa-user" aria-hidden="true"></i></span>Profile
        </a>
        <a href="<%= ctx %>/terms_conditions.jsp" role="menuitem">
            <span class="ico"><i class="fa-solid fa-file-lines" aria-hidden="true"></i></span>Terms &amp; conditions
        </a>
        <div class="menu-divider"></div>
        <a href="<%= ctx %>/logout_servlet" class="logout" role="menuitem">
            <span class="ico"><i class="fa-solid fa-right-from-bracket" aria-hidden="true"></i></span>Log out
        </a>
    </div>

</div>
