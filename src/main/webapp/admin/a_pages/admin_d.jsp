<% String name=(String) session.getAttribute("name"); String userdd=(String) session.getAttribute("userid");
   String activePage = "dashboard";
   String ctx    = request.getContextPath();
%>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>MU Campus Scheduler - Dashboard</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <!-- Font Awesome for icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
        <!-- Shared component styles -->
        <link rel="stylesheet" href="<%= ctx %>/base.css">
        <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
        <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
        <!-- Page-specific styles -->
        <link rel="stylesheet" href="<%= ctx %>/admin/a_css/admin_d.css">

        <!-- Shared component scripts -->
        <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
        <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
        
        
    </head>

    <body>

        
        

        

        <div class="layout">

         <%@ include file="/admin/a_pages/sidebar.jsp" %>

            
            <div class="main">

                <!-- Top bar -->
                <%@ include file="/admin/a_pages/dropdown.jsp" %>

                <!-- Page content -->
                <div class="page-content">
                    <h1 class="welcome-title">Welcome, <%= name %>!</h1>
                    <p class="welcome-subtitle">Manage and organize your campus efficiently.</p>
                    <hr class="divider">

                    <div class="card-grid">

                        <!-- Register New Student -->
                        <div class="card blue">
                            <div class="card-icon"><i class="fa-solid fa-user-plus"></i></div>
                            <div class="card-title">Register New Student</div>
                            <p class="card-desc">Add a new student to the campus system.</p>
                            <a href="<%= ctx %>/admin/a_pages/register_student.jsp" class="card-btn">Register Student <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- Register New Professor -->
                        <div class="card purple">
                            <div class="card-icon"><i class="fa-regular fa-user"></i></div>
                            <div class="card-title">Register New Professor</div>
                            <p class="card-desc">Add a new professor to the campus system.</p>
                            <a href="<%= ctx %>/admin/a_pages/register_professor.jsp" class="card-btn">Register Professor <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- Reserve Class -->
                        <div class="card green">
                            <div class="card-icon"><i class="fa-regular fa-calendar-check"></i></div>
                            <div class="card-title">Reserve Class</div>
                            <p class="card-desc">Reserve a class for lectures or sessions.</p>
                            <a href="<%= ctx %>/reserve_class" class="card-btn">Reserve Class <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- View Class -->
                        <div class="card orange">
                            <div class="card-icon"><i class="fa-solid fa-clipboard-list"></i></div>
                            <div class="card-title">View Class</div>
                            <p class="card-desc">View all reserved classes and their details.</p>
                            <a href="<%= ctx %>/view_class" class="card-btn">View Classes <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- Change Cabin Location -->
                        <div class="card teal">
                            <div class="card-icon"><i class="fa-solid fa-location-dot"></i></div>
                            <div class="card-title">Add or Change Cabin Location</div>
                            <p class="card-desc">Add or change the location of a cabin.</p>
                            <a href="<%= ctx %>/faculty" class="card-btn">Add/Change Location <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- Confirm Auditorium -->
                        <div class="card red">
                            <div class="card-icon"><i class="fa-solid fa-building-columns"></i></div>
                            <div class="card-title">Confirm Auditorium</div>
                            <p class="card-desc">Confirm and manage auditorium bookings.</p>
                            <a href="<%= ctx %>/admin_auditorium" class="card-btn">Confirm Auditorium <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- Class Free Time Insertion -->
                        <div class="card skyblue">
                            <div class="card-icon"><i class="fa-regular fa-clock"></i></div>
                            <div class="card-title">Change Professor Details</div>
                            <p class="card-desc">View and update professor.</p>
                            <a href="<%= ctx %>/admin/a_pages/change_professor_details.jsp" class="card-btn">Change Details <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                        <!-- Change Student Detail -->
                        <div class="card yellow">
                            <div class="card-icon"><i class="fa-solid fa-id-card"></i></div>
                            <div class="card-title">Change Student Details</div>
                            <p class="card-desc">View and update student details.</p>
                            <a href="<%= ctx %>/admin/a_pages/change_student_details.jsp" class="card-btn">Change Details <i
                                    class="fa-solid fa-arrow-right"></i></a>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        
    </body>

    </html>