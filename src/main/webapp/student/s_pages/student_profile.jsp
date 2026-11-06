<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String ctx    = request.getContextPath();
    // All values are set as request attributes by the servlet that
    // forwards to this page (e.g. request.setAttribute("firstName", ...)).
    String firstName        = (String) request.getAttribute("firstName");
    String middleName       = (String) request.getAttribute("middleName");
    String lastName         = (String) request.getAttribute("lastName");
    String gender            = (String) request.getAttribute("gender");
    String dob                = (String) request.getAttribute("dob");
    String bloodGroup         = (String) request.getAttribute("bloodGroup");
    String enrollNo           = (String) request.getAttribute("enrollNo");
    String grNo               = (String) request.getAttribute("grNo");
    String stream             = (String) request.getAttribute("stream");
    String studentClass       = (String) request.getAttribute("studentClass");
    String batch               = (String) request.getAttribute("batch");
    String mobileNo             = (String) request.getAttribute("mobileNo");
    String personalMail         = (String) request.getAttribute("personalMail");
    String universityMail       = (String) request.getAttribute("universityMail");
    String country               = (String) request.getAttribute("country");
    String state                 = (String) request.getAttribute("state");
    String city                   = (String) request.getAttribute("city");
    String fatherNumber           = (String) request.getAttribute("fatherNumber");
    String fatherOccupation       = (String) request.getAttribute("fatherOccupation");
    String motherName             = (String) request.getAttribute("motherName");
    String password = (String) request.getAttribute("password");

    String fullName = firstName + " " + middleName + " " + lastName;
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>MU Campus Scheduler - Student Profile</title>

<!-- Shared shell: reset, body, .layout/.main/.page-content, welcome text, .divider -->
<link rel="stylesheet" href="<%= ctx %>/base.css">
<!-- This page's own topbar + profile styles -->
<link rel="stylesheet" href="<%= ctx %>/student/s_css/student_profile.css">
<!-- Same dropdown used across all dashboards -->
<link rel="stylesheet" href="<%= ctx %>/student/s_css/dropdown.css">

<script src="<%= ctx %>/student/s_js/dropdown.js"></script>
</head>
<body>

<div class="layout">
    <div class="main">

        <header class="topbar">
            <div class="brand-title">MU CAMPUS SCHEDULER</div>

            <div class="topbar-right">
                <%@ include file="/student/s_pages/dropdown.jsp" %>
            </div>
        </header>

        <div class="page-content">

            <h1 class="welcome-title">Student Profile</h1>
            <p class="welcome-subtitle">Your personal, academic and contact details.</p>
            <hr class="divider">

            <main class="profile-wrap">

                <div class="profile-head">
                    <div class="avatar-big">&#128100;</div>
                    <div>
                        <h2><%= fullName %></h2>
                        <span class="role-pill">Student</span>
                    </div>
                </div>

                <section class="info-section">
                    <h3 class="section-title">Personal Details</h3>
                    <div class="field-grid">
                        <div class="field"><span class="field-label">First Name</span><span class="field-value"><%= firstName %></span></div>
                        <div class="field"><span class="field-label">Middle Name</span><span class="field-value"><%= middleName %></span></div>
                        <div class="field"><span class="field-label">Last Name</span><span class="field-value"><%= lastName %></span></div>
                        <div class="field"><span class="field-label">Gender</span><span class="field-value"><%= gender %></span></div>
                        <div class="field"><span class="field-label">Date of Birth</span><span class="field-value"><%= dob %></span></div>
                        <div class="field"><span class="field-label">Blood Group</span><span class="field-value"><%= bloodGroup %></span></div>
                    </div>
                </section>

                <section class="info-section">
                    <h3 class="section-title">Academic Details</h3>
                    <div class="field-grid">
                        <div class="field"><span class="field-label">Enrollment No.</span><span class="field-value"><%= enrollNo %></span></div>
                        <div class="field"><span class="field-label">GR No.</span><span class="field-value"><%= grNo %></span></div>
                        <div class="field"><span class="field-label">Stream</span><span class="field-value"><%= stream %></span></div>
                        <div class="field"><span class="field-label">Class</span><span class="field-value"><%= studentClass %></span></div>
                        <div class="field"><span class="field-label">Batch</span><span class="field-value"><%= batch %></span></div>
                    </div>
                </section>

                <section class="info-section">
                    <h3 class="section-title">Contact Details</h3>
                    <div class="field-grid">
                        <div class="field"><span class="field-label">Mobile Number</span><span class="field-value"><%= mobileNo %></span></div>
                        <div class="field"><span class="field-label">Personal Email</span><span class="field-value"><%= personalMail %></span></div>
                        <div class="field"><span class="field-label">University Email</span><span class="field-value"><%= universityMail %></span></div>
                        <div class="field"><span class="field-label">Country</span><span class="field-value"><%= country %></span></div>
                        <div class="field"><span class="field-label">State</span><span class="field-value"><%= state %></span></div>
                        <div class="field"><span class="field-label">City</span><span class="field-value"><%= city %></span></div>
                    </div>
                </section>

                <section class="info-section">
                    <h3 class="section-title">Family Details</h3>
                    <div class="field-grid">
                        <div class="field"><span class="field-label">Father's Number</span><span class="field-value"><%= fatherNumber %></span></div>
                        <div class="field"><span class="field-label">Father's Occupation</span><span class="field-value"><%= fatherOccupation %></span></div>
                        <div class="field"><span class="field-label">Mother's Name</span><span class="field-value"><%= motherName %></span></div>
                    </div>
                </section>

                <section class="info-section">
                    <h3 class="section-title">Account</h3>
                    <div class="field-grid">
                        <div class="field"><span class="field-label">Password</span><span class="field-value"><%= password %></span></div>
                    </div>
                </section>

                <div class="action-row">
                    <a href="javascript:history.back()" class="btn-secondary">&#8592; Back</a>
                </div>

            </main>

        </div>
    </div>
</div>


</body>
</html>
