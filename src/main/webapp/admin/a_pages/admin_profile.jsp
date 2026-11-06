<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%  
        String ctx=request.getContextPath(); 
        String activePage = "admin_profile";
        String profileAdminName=(String) request.getAttribute("name"); 
        String adminId=(String) request.getAttribute("adminid"); 
        String adminEmail=(String) request.getAttribute("email");
        String pass =(String) request.getAttribute("pass");
        String errorMessage=(String) request.getAttribute("errorMessage"); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <title>MU Campus Scheduler - Admin Profile</title>
            <link rel="stylesheet" href="<%= ctx %>/admin/a_css/admin_profile.css">
            <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
            <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

            <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
            <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
        </head>

        <body>

            <div class="page-shell">


                <%@ include file="/admin/a_pages/sidebar.jsp" %>

                    <div class="main-area">


                        <%@ include file="/admin/a_pages/dropdown.jsp" %>


                            <section class="welcome">
                                <h1>Admin Profile</h1>
                                <p>Your administrator account details.</p>
                            </section>

                            <main class="profile-wrap">

                                <% if (errorMessage !=null) { %>
                                    <div class="error-box">
                                        <%= errorMessage %>
                                    </div>
                                    <% } else { %>

                                        <div class="profile-head">
                                            <div class="avatar-big">&#128100;</div>
                                            <div>
                                                <h2>
                                                    <%= profileAdminName %>
                                                </h2>
                                                <span class="role-pill">Administrator</span>
                                            </div>
                                        </div>

                                        <div class="field-row">
                                            <div class="field-left">
                                                <span class="field-label">Name</span>
                                                <span class="field-value">
                                                    <%= profileAdminName %>
                                                </span>
                                            </div>
                                        </div>

                                        <div class="field-row">
                                            <div class="field-left">
                                                <span class="field-label">Admin ID</span>
                                                <span class="field-value">
                                                    <%= adminId %>
                                                </span>
                                            </div>
                                            <div class="field-right">
                                                <span class="tag">
                                                    <%= adminId %>
                                                </span>
                                            </div>
                                        </div>

                                        <div class="field-row">
                                            <div class="field-left">
                                                <span class="field-label">Email</span>
                                                <span class="field-value">
                                                    <%= adminEmail %>
                                                </span>
                                            </div>
                                        </div>

                                        <div class="field-row">
                                            <div class="field-left">
                                                <span class="field-label">Password</span>
                                                <span
                                                    class="field-value"><%= pass %></span>
                                            </div>
                                        </div>

                                        <% } %>

                                            <div class="action-row">
                                                <a href="javascript:history.back()" class="btn-secondary">&#8592;
                                                    Back</a>
                                            </div>

                            </main>
                    </div>
            </div>

        </body>

        </html>