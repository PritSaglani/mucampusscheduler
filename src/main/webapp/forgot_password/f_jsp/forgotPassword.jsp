<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String ctx = request.getContextPath();
    String err = (String) session.getAttribute("fpError"); session.removeAttribute("fpError");

    // Show the OTP pop-up while an OTP has been sent and the user is not yet verified
    boolean showModal = session.getAttribute("fpUserId") != null
            && session.getAttribute("fpExpiry") != null
            && session.getAttribute("fpVerified") == null;
    long remaining = 0; String masked = "";
    if (showModal) {
        remaining = Math.max(0, ((Long) session.getAttribute("fpExpiry") - System.currentTimeMillis()) / 1000);
        masked = (String) session.getAttribute("fpMasked");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password | MU Campus Scheduler</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/forgot_password/f_css/forgotPassword.css">
</head>
<body>
<div class="layout"><div class="main">
    <header class="topbar"><span class="topbar-title">MU Campus Scheduler</span></header>
    <div class="page-content auth-wrap">

        <!-- Step 1: enter ID -->
        <section class="auth-card blue">
            <div class="auth-icon"><i class="fa-solid fa-lock"></i></div>
            <h1>Forgot Password</h1>
            <p class="sub">Enter your ID. We'll email a 4-digit OTP to the address registered with your account.</p>
            <% if (err != null && !showModal) { %><div class="alert error"><%= err %></div><% } %>
            <form action="<%= ctx %>/forgotPasswordServlet" method="post">
                <input type="hidden" name="action" value="sendOtp">
                <div class="field">
                    <label for="userId">Your ID</label>
                    <input type="text" id="userId" name="userId" placeholder="Enrollment / Faculty / Admin ID" required <%= showModal ? "" : "autofocus" %>>
                </div>
                <button type="submit" class="btn">Send OTP</button>
            </form>
            <a class="back-link" href="<%= ctx %>/index.jsp"><i class="fa-solid fa-arrow-left"></i> Back to login</a>
        </section>

        <!-- Step 2: OTP pop-up -->
        <% if (showModal) { %>
        <div class="modal-overlay" id="otpModal">
            <section class="auth-card purple modal-card">
                <form class="modal-close-form" action="<%= ctx %>/forgotPasswordServlet" method="post">
                    <input type="hidden" name="action" value="cancel">
                    <button type="submit" class="modal-close" title="Close" aria-label="Close">&times;</button>
                </form>
                <div class="auth-icon"><i class="fa-solid fa-envelope-circle-check"></i></div>
                <h1>Enter OTP</h1>
                <p class="sub">We sent a 4-digit OTP to <b><%= masked %></b>.</p>
                <% if (err != null) { %><div class="alert error"><%= err %></div><% } %>
                <div class="timer" id="timer" data-remaining="<%= remaining %>"></div>
                <form action="<%= ctx %>/forgotPasswordServlet" method="post">
                    <input type="hidden" name="action" value="verifyOtp">
                    <div class="field">
                        <input type="text" id="otp" name="otp" class="otp-input" maxlength="4" inputmode="numeric" placeholder="----" autocomplete="one-time-code" required autofocus>
                    </div>
                    <button type="submit" class="btn" id="verifyBtn">Verify OTP</button>
                </form>
                <form action="<%= ctx %>/forgotPasswordServlet" method="post">
                    <input type="hidden" name="action" value="resend">
                    <button type="submit" class="btn-link">Resend OTP</button>
                </form>
            </section>
        </div>
        <% } %>

    </div>
</div></div>
<script src="<%= ctx %>/js/forgotPassword.js"></script>
</body>
</html>
