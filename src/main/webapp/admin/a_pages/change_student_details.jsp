<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String activePage = "change_student";   // must match the name your sidebar.jsp checks
    String ctx = request.getContextPath();

    // Change this to your real servlet endpoint
    String lookupUrl = ctx + "/change_student_details";

    String enrollNo  =  (String) request.getAttribute("enrollNo");
    boolean notFound = "true".equals(request.getAttribute("notFound"));

    boolean dltmsg  = "true".equals(request.getAttribute("dltmsg"));
    boolean update  = "true".equals(request.getAttribute("update"));
%>
<% if (dltmsg) { %>
    <script>
        alert("Student record deleted successfully!");
    </script>
<% } %>
<% if (update) { %>
    <script>
        alert("Student record updated successfully!");
    </script>
<% } %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Change Student Details | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Shared component styles -->
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <!-- Page-specific styles -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/change_student_details.css">

    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">

                <div class="idf-head">
                    <div>
                        <h1 class="welcome-title">Change Student Details</h1>
                        <p class="welcome-subtitle">Enter an Enrollment No. to view and update that student's details.</p>
                    </div>
                </div>
                <hr class="divider">

                <div class="idf-card">
                    <i class="fa-solid fa-user-graduate idf-icon"></i>

                    <form class="idf-form" action="<%= lookupUrl %>" method="post">
                        <label for="enrollNo">Enrollment No.</label>
                        <input type="text" id="enrollNo" name="enrollNo"
                               value="<%= enrollNo != null ? enrollNo : "" %>"
                               placeholder="e.g. 22CE101" autocomplete="off" required>

                        <button type="submit" class="idf-btn">
                            Find Student <i class="fa-solid fa-arrow-right"></i>
                        </button>
                    </form>

                    <% if (notFound) { %>
                        <p class="idf-error">
                            <i class="fa-solid fa-circle-exclamation"></i>
                            No student found with that Enrollment No. Please check and try again.
                        </p>
                    <% } %>
                </div>

            </div>
        </div>
    </div>

</body>
</html>
