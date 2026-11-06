<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String ctx = request.getContextPath();
   String err = (String) session.getAttribute("fpError"); session.removeAttribute("fpError"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password | MU Campus Scheduler</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/forgot_password/f_css/forgotPassword.css">
</head>
<body>
<div class="layout"><div class="main">
    <header class="topbar"><span class="topbar-title">MU Campus Scheduler</span></header>
    <div class="page-content auth-wrap">
<%
    if (session.getAttribute("fpVerified") == null) { response.sendRedirect(ctx + "/forgotPassword.jsp"); return; }
%>
        <section class="auth-card green">
            <div class="auth-icon"><i class="fa-solid fa-key"></i></div>
            <h1>Set New Password</h1>
            <p class="sub">Choose a new password (minimum 6 characters).</p>
            <% if (err != null) { %><div class="alert error"><%= err %></div><% } %>
            <form id="resetForm" action="<%= ctx %>/forgotPasswordServlet" method="post">
                <input type="hidden" name="action" value="resetPassword">
                <div class="field">
                    <label for="newPassword">New Password</label>
                    <input type="password" id="newPassword" name="newPassword" required autofocus>
                </div>
                <div class="field">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                </div>
                <div class="match-msg" id="matchMsg"></div>
                <button type="submit" class="btn" id="saveBtn" disabled>Change Password</button>
            </form>
        </section>
    </div>
</div></div>
<script src="<%= ctx %>/forgot_password/f_js/forgotPassword.js"></script>
</body>
</html>
