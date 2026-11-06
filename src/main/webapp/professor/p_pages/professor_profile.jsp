<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String ctx    = request.getContextPath();
    // All values are set as request attributes by the servlet that
    // forwards to this page (e.g. request.setAttribute("firstName", ...)).
    String firstName      = (String) request.getAttribute("firstName");
    String middleName     = (String) request.getAttribute("middleName");
    String lastName       = (String) request.getAttribute("lastName");
    String gender          = (String) request.getAttribute("gender");
    String dob              = (String) request.getAttribute("dob");
    String bloodGroup       = (String) request.getAttribute("bloodGroup");
    String facultyId         = (String) request.getAttribute("facultyId");
    String department         = (String) request.getAttribute("department");
    String facultyRole         = (String) request.getAttribute("facultyRole");
    String qualification         = (String) request.getAttribute("qualification");
    String experienceYear         = (String) request.getAttribute("experienceYear");
    String joiningDate            = (String) request.getAttribute("joiningDate");
    String location                = (String) request.getAttribute("location");
    String mobileNo                 = (String) request.getAttribute("mobileNo");
    String personalMail              = (String) request.getAttribute("personalMail");
    String universityMail            = (String) request.getAttribute("universityMail");
    String country                    = (String) request.getAttribute("country");
    String state                       = (String) request.getAttribute("state");
    String city                         = (String) request.getAttribute("city");
    String password = (String) request.getAttribute("password");

    String fullName = firstName + " " + middleName + " " + lastName;
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>MU Campus Scheduler - Professor Profile</title>

<!-- Shared shell: reset, body, .layout/.main/.page-content, welcome text, .divider -->
<link rel="stylesheet" href="<%= ctx %>/base.css">
<!-- This page's own topbar + profile styles -->
<link rel="stylesheet" href="<%= ctx %>/professor/p_css/professor_profile.css">
<!-- Same dropdown used across all dashboards -->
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

            <h1 class="welcome-title">Professor Profile</h1>
            <p class="welcome-subtitle">Your personal, professional and contact details.</p>
            <hr class="divider">

            <main class="profile-wrap">

                <div class="profile-head">
                    <div class="avatar-big">&#128100;</div>
                    <div>
                        <h2><%= fullName %></h2>
                        <span class="role-pill">Professor</span>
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
                    <h3 class="section-title">Professional Details</h3>
                    <div class="field-grid">
                        <div class="field"><span class="field-label">Faculty ID</span><span class="field-value"><%= facultyId %></span></div>
                        <div class="field"><span class="field-label">Department</span><span class="field-value"><%= department %></span></div>
                        <div class="field"><span class="field-label">Faculty Role</span><span class="field-value"><%= facultyRole %></span></div>
                        <div class="field"><span class="field-label">Qualification</span><span class="field-value"><%= qualification %></span></div>
                        <div class="field"><span class="field-label">Experience (Years)</span><span class="field-value"><%= experienceYear %></span></div>
                        <div class="field"><span class="field-label">Joining Date</span><span class="field-value"><%= joiningDate %></span></div>
                        <div class="field"><span class="field-label">Location</span><span class="field-value"><%= location %></span></div>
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
