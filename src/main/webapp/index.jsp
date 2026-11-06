<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String ctx    = request.getContextPath();
    String error  = (String) request.getAttribute("error");
    String userId = (String) request.getAttribute("userId");
    if (userId == null) userId = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MU CAMPUS SCHEDULER</title>
    <link rel="stylesheet" href="<%= ctx %>/style.css">
</head>
<body>
    <div class="page">

        <aside class="brand-panel">
            <div class="brand-panel__pattern" aria-hidden="true"></div>
            <div class="brand-panel__content">
                <span class="brand-mark">MU</span>
                <h1 class="brand-title">Campus<br>Scheduler</h1>
                <p class="brand-tagline">Timetables, rooms and academic calendars — in one place.</p>
            </div>
            <div class="brand-panel__footer">
                <span>Marwadi&nbsp;University</span>
            </div>
        </aside>

        <main class="form-panel">
            <div class="login-card">
                <p class="login-eyebrow">Sign in</p>
                <h2 class="login-heading">Welcome back</h2>
                <p class="login-subtext">Use your enrollment number or employee code to continue.</p>

                <form action="<%= ctx %>/login_servlet" class="login-form" method="post" autocomplete="off">
                    <div class="field">
                        <label for="usr">Enrollment No / Emp Code</label>
                        <input type="number" id="usr" name="username"
                               placeholder="e.g. 210310123456"
                               value="<%= userId %>">
                    </div>

                    <div class="field">
                        <label for="pwd">Password</label>
                        <input type="password" id="pwd" name="password"
                               placeholder="Enter your password">
                    </div>

                    <% if (error != null) { %>
                        <p class="form-error"><%= error %></p>
                    <% } %>

                    <div class="field field--row">
                        <a href="<%= ctx %>/forgot_password/f_jsp/forgotPassword.jsp" class="forgot-link">Forgot or Change password</a>
                    </div>

                    <input type="submit" class="login-submit" value="Sign in">
                </form>

                <p class="login-help">Trouble signing in? Contact the <a href="#">IT Helpdesk</a>.</p>
            </div>
        </main>

    </div>
</body>
</html>